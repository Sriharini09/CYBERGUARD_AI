import urllib.parse
import re

from flask import Flask, request, jsonify
from flask_cors import CORS
from google_play_scraper import app as play_scraper
from feature_extractor import extract_package_id, compute_dynamic_trust_score

app = Flask(__name__)
# Enable CORS for Flutter Web
CORS(app, resources={r"/*": {"origins": "*"}})

@app.route("/", methods=["GET"])
def health():
    return jsonify({"status": "CyberGuard AI Dynamic Engine Online"})

@app.route("/predict", methods=["POST"])
def predict():
    try:
        data = request.get_json(force=True)
        app_name = data.get("app_name", "")
        playstore_url = data.get("url", "") or data.get("playstore_url", "")

        pkg_id = extract_package_id(playstore_url)
        if not pkg_id:
            return jsonify({"error": "Please provide a valid Play Store URL or package ID."}), 400

        try:
            raw_details = play_scraper(pkg_id, lang="en", country="in")
        except Exception:
            return jsonify({
                "app_name": app_name or "Unlisted App",
                "package_name": pkg_id,
                "is_fake": True,
                "trust_score": 8.0,
                "risk_level": "FAKE / UNINDEXED",
                "risk_factors": ["Application is not indexed on official Google Play Store (Possible malicious sideload)"]
            }), 200

        # Compute dynamic granular score
        trust_score, risk_level, risk_factors = compute_dynamic_trust_score(raw_details, app_name)

        return jsonify({
            "app_name": raw_details.get("title", app_name),
            "package_name": pkg_id,
            "developer": raw_details.get("developer", "Unknown"),
            "category": raw_details.get("genre", "General"),
            "installs": raw_details.get("installs", "N/A"),
            "rating": round(float(raw_details.get("score") or 0.0), 1),
            "trust_score": trust_score,
            "is_fake": trust_score < 50.0,
            "risk_level": risk_level,
            "risk_factors": risk_factors,
            "scan_type": "app"
        })

    except Exception as e:
        return jsonify({"error": str(e)}), 500

@app.route("/analyze/url", methods=["POST"])
def analyze_url():
    try:
        data = request.get_json(force=True)
        raw_url = (data.get("url", "") or "").strip()

        if not raw_url:
            return jsonify({"error": "Please provide a valid website or phishing URL."}), 400

        # Ensure scheme for parsing
        url_to_parse = raw_url
        if not url_to_parse.startswith(("http://", "https://")):
            url_to_parse = "http://" + url_to_parse

        parsed = urllib.parse.urlparse(url_to_parse)
        domain = parsed.netloc or parsed.path.split('/')[0]
        domain = domain.lower()

        risk_factors = []
        score = 85.0  # Base trust score for normal sites

        # 1. Scheme check (HTTP vs HTTPS)
        is_https = raw_url.startswith("https://")
        if not is_https:
            score -= 25.0
            risk_factors.append("Unencrypted connection (HTTP instead of HTTPS)")
        else:
            risk_factors.append("Secure SSL / HTTPS connection detected")

        # 2. IP address as domain check
        if re.match(r"^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}", domain):
            score -= 35.0
            risk_factors.append("Host is a raw IP address (Common indicator of rogue phishing servers)")

        # 3. Excessive hyphens or subdomains
        subdomains = domain.split('.')
        if len(subdomains) > 3:
            score -= 15.0
            risk_factors.append("Deeply nested subdomains (Potential brand impersonation structure)")

        if domain.count('-') >= 2:
            score -= 15.0
            risk_factors.append("Multiple hyphens in domain name (Common typo-squatting pattern)")

        # 4. Suspicious TLDs
        suspicious_tlds = ['.xyz', '.top', '.work', '.click', '.gq', '.ml', '.cf', '.tk', '.ga', '.zip', '.mov', '.cc', '.buzz', '.monster']
        if any(domain.endswith(tld) for tld in suspicious_tlds):
            score -= 20.0
            risk_factors.append(f"Domain uses high-risk TLD extension ({domain.split('.')[-1]})")

        # 5. Phishing / Suspicious keywords in URL
        phishing_keywords = ['login', 'signin', 'verify', 'update', 'account', 'banking', 'secure', 'wallet', 'free', 'claim', 'bonus', 'support-desk']
        found_keywords = [kw for kw in phishing_keywords if kw in raw_url.lower()]
        if found_keywords:
            score -= 20.0
            risk_factors.append(f"Contains sensitive target keywords: {', '.join(found_keywords)}")

        # 6. Target Brand Impersonation check
        popular_brands = ['paypal', 'google', 'facebook', 'instagram', 'apple', 'microsoft', 'amazon', 'netflix', 'binance', 'metamask', 'whatsapp']
        for brand in popular_brands:
            if brand in domain and not (domain.endswith(f"{brand}.com") or domain.endswith(f"{brand}.org") or domain.endswith(f"{brand}.net")):
                score -= 30.0
                risk_factors.append(f"Domain impersonates popular brand '{brand}' without official domain ownership")

        # 7. URL length check
        if len(raw_url) > 75:
            score -= 10.0
            risk_factors.append("Abnormally long URL string (> 75 characters)")

        # Normalize score bounds
        final_score = max(5.0, min(98.0, round(score, 1)))

        if final_score >= 80.0:
            risk_level = "GENUINE (SAFE)"
        elif final_score >= 50.0:
            risk_level = "SUSPICIOUS (MODERATE RISK)"
        else:
            risk_level = "PHISHING / HIGH RISK"

        protocol_str = "HTTPS (Encrypted)" if is_https else "HTTP (Unencrypted)"

        return jsonify({
            "app_name": f"Domain: {domain}",
            "package_name": raw_url,
            "developer": protocol_str,
            "category": "Web Threat Detection",
            "installs": protocol_str,
            "rating": round(final_score / 20.0, 1),
            "trust_score": final_score,
            "is_fake": final_score < 50.0,
            "risk_level": risk_level,
            "risk_factors": risk_factors,
            "scan_type": "url"
        })

    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=True)