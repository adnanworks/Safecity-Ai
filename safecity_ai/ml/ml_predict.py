# safecity_ai/ml_predict.py
import joblib
import os

# Path to your trained models
BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MODELS_PATH = os.path.join(BASE_DIR, 'safecity_ai', 'ml', 'models')

MODELS_LOADED = False
crime_model = None
risk_model = None

try:
    crime_model = joblib.load(os.path.join(MODELS_PATH, 'crime_type_model.pkl'))
    risk_model = joblib.load(os.path.join(MODELS_PATH, 'risk_model.pkl'))
    MODELS_LOADED = True
    print("✅ ML models loaded!")
except Exception as e:
    print(f"⚠️ Models not found: {e}")


def predict_crime_and_risk(description):
    """Safecity AI core prediction"""
    if not MODELS_LOADED:
        return "unknown", 0.70

    try:
        # Use crime_model's tfidf for both predictions
        text_vector = crime_model.named_steps['tfidf'].transform([description])
        crime_type = crime_model.predict(text_vector)[0]
        risk_score = float(risk_model.predict(text_vector)[0])
        return crime_type, max(0.0, min(1.0, risk_score))
    except:
        return "unknown", 0.70


# Test function
if __name__ == "__main__":
    test_desc = "Someone tried to steal my phone at Ernakulam bus stand"
    crime, risk = predict_crime_and_risk(test_desc)
    print(f"🧪 '{test_desc}'")
    print(f"   Crime: {crime}")
    print(f"   Risk: {risk:.2f}")
