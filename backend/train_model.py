import pandas as pd
import numpy as np
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import classification_report
import joblib

# 1. Create a balanced dataset of Genuine (0) vs Fake/Clone (1) app indicators
np.random.seed(42)
n_samples = 1200

# Features: [installs_log, rating, reviews_log, dev_has_email, dev_verified, sensitive_perms_count, name_similarity]
# Genuine Apps (Label = 0)
gen_installs = np.random.uniform(5.0, 9.0, n_samples // 2)      # 100k to 1B installs (log10)
gen_ratings = np.random.uniform(3.8, 4.9, n_samples // 2)
gen_reviews = np.random.uniform(3.0, 7.0, n_samples // 2)
gen_dev_email = np.ones(n_samples // 2)
gen_dev_verified = np.random.choice([0, 1], size=n_samples // 2, p=[0.2, 0.8])
gen_sensitive_perms = np.random.randint(0, 4, n_samples // 2)
gen_name_similarity = np.random.uniform(0.9, 1.0, n_samples // 2)
gen_labels = np.zeros(n_samples // 2)

# Fake/Clone Apps (Label = 1)
fake_installs = np.random.uniform(1.0, 4.5, n_samples // 2)     # 10 to 30k installs
fake_ratings = np.random.uniform(1.5, 3.7, n_samples // 2)
fake_reviews = np.random.uniform(0.5, 2.8, n_samples // 2)
fake_dev_email = np.random.choice([0, 1], size=n_samples // 2, p=[0.6, 0.4])
fake_dev_verified = np.zeros(n_samples // 2)
fake_sensitive_perms = np.random.randint(3, 9, n_samples // 2)
fake_name_similarity = np.random.uniform(0.3, 0.85, n_samples // 2)
fake_labels = np.ones(n_samples // 2)

# Combine into DataFrame
X = np.vstack([
    np.hstack([gen_installs, fake_installs]),
    np.hstack([gen_ratings, fake_ratings]),
    np.hstack([gen_reviews, fake_reviews]),
    np.hstack([gen_dev_email, fake_dev_email]),
    np.hstack([gen_dev_verified, fake_dev_verified]),
    np.hstack([gen_sensitive_perms, fake_sensitive_perms]),
    np.hstack([gen_name_similarity, fake_name_similarity]),
]).T

y = np.hstack([gen_labels, fake_labels])

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

# 2. Train Random Forest Model
clf = RandomForestClassifier(n_estimators=100, max_depth=6, random_state=42)
clf.fit(X_train, y_train)

# 3. Evaluate & Save
print(classification_report(y_test, clf.predict(X_test)))
joblib.dump(clf, "cyberguard_model.pkl")
print("Model saved as 'cyberguard_model.pkl'")