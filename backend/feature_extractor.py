from google_play_scraper import app as play_scraper
import urllib.parse
import re
from difflib import SequenceMatcher

def extract_package_id(raw_input: str) -> str:
    """Extracts com.example.package from URL or string."""
    if "details?id=" in raw_input:
        parsed = urllib.parse.urlparse(raw_input)
        params = urllib.parse.parse_qs(parsed.query)
        return params.get("id", [""])[0]
    match = re.search(r"id=([a-zA-Z0-9_.]+)", raw_input)
    if match:
        return match.group(1)
    return raw_input.strip()

def calculate_name_similarity(input_name: str, live_title: str) -> float:
    if not input_name or not live_title:
        return 1.0
    input_clean = input_name.lower().strip()
    title_clean = live_title.lower().strip()
    
    # Direct substring matches get full score (e.g. WhatsApp vs WhatsApp Messenger)
    if input_clean in title_clean or title_clean in input_clean:
        return 1.0
    return SequenceMatcher(None, input_clean, title_clean).ratio()

def compute_dynamic_trust_score(details: dict, input_app_name: str):
    """
    Computes continuous, realistic scores (0 - 100) based on app strength and indicators.
    """
    risk_factors = []
    score = 50.0

    # 1. Install Volume Impact (+/- points)
    installs = float(details.get("realInstalls") or details.get("minInstalls") or 0)
    if installs >= 1_000_000_000:
        score += 25.0
    elif installs >= 100_000_000:
        score += 22.0
    elif installs >= 10_000_000:
        score += 18.0
    elif installs >= 1_000_000:
        score += 14.0
    elif installs >= 100_000:
        score += 8.0
    elif installs >= 10_000:
        score += 0.0
    elif installs >= 1_000:
        score -= 12.0
        risk_factors.append("Low install volume (Under 10,000 downloads)")
    else:
        score -= 24.0
        risk_factors.append("Extremely low install volume (< 1,000 downloads)")

    # 2. Rating & Review Feedback
    rating = float(details.get("score") or 0.0)
    ratings_count = int(details.get("ratings") or details.get("reviews") or 0)
    
    if ratings_count >= 100:
        if rating >= 4.5:
            score += 15.0
        elif rating >= 4.0:
            score += 10.0
        elif rating >= 3.5:
            score += 2.0
        elif rating >= 3.0:
            score -= 8.0
            risk_factors.append(f"Subpar user rating ({rating:.1f} ★)")
        else:
            score -= 18.0
            risk_factors.append(f"Poor user feedback ({rating:.1f} ★)")
    else:
        score -= 8.0
        risk_factors.append("Very low review count / unverified feedback")

    # 3. Developer Transparency & Credentials
    has_email = bool(details.get("developerEmail"))
    has_website = bool(details.get("developerWebsite"))
    has_privacy = bool(details.get("privacyPolicy"))
    
    dev_trust = sum([has_email, has_website, has_privacy])
    if dev_trust == 3:
        score += 10.0
    elif dev_trust <= 1:
        score -= 10.0
        risk_factors.append("Missing developer contact website or privacy policy")

    # 4. Name & Impersonation Check
    similarity = calculate_name_similarity(input_app_name, details.get("title", ""))
    if similarity < 0.6 and input_app_name:
        score -= 25.0
        risk_factors.append(f"Name discrepancy: Claimed '{input_app_name}' vs Official '{details.get('title')}'")

    # Normalize bounds
    final_score = max(5.0, min(98.0, round(score, 1)))
    
    if final_score >= 80.0:
        risk_level = "GENUINE (SAFE)"
    elif final_score >= 50.0:
        risk_level = "SUSPICIOUS (MODERATE RISK)"
    else:
        risk_level = "FAKE / HIGH RISK"

    if not risk_factors:
        risk_factors.append("Strong reputation profile with verified developer assets")

    return final_score, risk_level, risk_factors