# myapp/ml/train.py
import pandas as pd
import joblib
import numpy as np
import os
from sklearn.model_selection import train_test_split
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.naive_bayes import MultinomialNB
from sklearn.linear_model import LinearRegression
from sklearn.pipeline import Pipeline

# ===============================
# PATH SETUP (IMPORTANT)
# ===============================
BASE_DIR = os.path.dirname(os.path.abspath(__file__))

DATASET_PATH = os.path.join(BASE_DIR, 'crime_dataset_india.csv')
MODELS_DIR = os.path.join(BASE_DIR, 'models')

os.makedirs(MODELS_DIR, exist_ok=True)

# ===============================
# LOAD DATASET
# ===============================
df = pd.read_csv(DATASET_PATH)

print(f"📊 Loaded {len(df)} crime records")
print("Sample data:")
print(df[['Crime Description', 'Crime Code', 'City']].head())


# Preprocess for Safecity AI
def preprocess_data(df):
    data = []
    for _, row in df.iterrows():
        description = str(row['Crime Description']).strip()
        if pd.isna(row['Crime Description']) or description == '':
            continue

        crime_type = str(row['Crime Code'])
        location = str(row.get('City', 'Unknown'))

        # Smart risk score calculation
        risk_score = 0.5  # Base
        desc_upper = description.upper()

        if any(word in desc_upper for word in ['HOMICIDE', 'MURDER', 'KILL']):
            risk_score = 1.0
        elif any(word in desc_upper for word in ['KNIFE', 'GUN', 'WEAPON', 'POISON']):
            risk_score = 0.9
        elif 'VIOLENT' in str(row.get('Crime Domain', '')):
            risk_score = 0.8
        elif row.get('Victim Age', 30) < 18:
            risk_score += 0.2

        data.append({
            'description': f"{description} at {location}",
            'crime_type': crime_type,
            'risk_score': min(max(risk_score, 0.0), 1.0)
        })

    return pd.DataFrame(data)


# Process data
safecity_df = preprocess_data(df)
safecity_df.to_csv('safecity_training.csv', index=False)
print(f"✅ {len(safecity_df)} training samples ready!")

# Train models
X = safecity_df['description']
y_crime = safecity_df['crime_type']
y_risk = safecity_df['risk_score']

X_train, _, y_crime_train, _, y_risk_train, _ = train_test_split(
    X, y_crime, y_risk, test_size=0.2, random_state=42
)

# Crime type classifier
crime_pipeline = Pipeline([
    ('tfidf', TfidfVectorizer(max_features=2000, stop_words='english')),
    ('classifier', MultinomialNB())
])
crime_pipeline.fit(X_train, y_crime_train)

# Risk score regressor
risk_pipeline = Pipeline([
    ('tfidf', TfidfVectorizer(max_features=2000, stop_words='english')),
    ('regressor', LinearRegression())
])
risk_pipeline.fit(X_train, y_risk_train)

# Save models
joblib.dump(crime_pipeline, 'models/crime_type_model.pkl')
joblib.dump(risk_pipeline, 'models/risk_model.pkl')
joblib.dump(TfidfVectorizer(max_features=2000, stop_words='english'), 'models/vectorizer.pkl')

print("🎉 Models trained and saved!")
print("✅ Files created:")
print("   - models/crime_type_model.pkl")
print("   - models/risk_model.pkl")
print("   - safecity_training.csv")
