import random
import json

class MockAIEngine:
    @staticmethod
    def analyze_email(content: str):
        # Simulate processing time
        risk_score = random.randint(10, 95)
        
        phishing_indicators = [
            "Urgent action required",
            "Suspicious link detected",
            "Mismatched sender domain",
            "Request for sensitive info"
        ]
        
        found_indicators = random.sample(phishing_indicators, k=random.randint(0, 3))
        
        if risk_score > 70:
            verdict = "High Probability of Phishing"
        elif risk_score > 40:
            verdict = "Suspicious"
        else:
            verdict = "Benign"
            
        return {
            "verdict": verdict,
            "risk_score": risk_score,
            "indicators": found_indicators,
            "recommendation": "Block sender" if risk_score > 70 else "Proceed with caution"
        }

    @staticmethod
    def analyze_file(filename: str, file_hash: str):
        risk_score = random.randint(0, 90)
        
        malware_families = ["Emotet", "CobaltStrike", "Ransomware.LockBit", "None"]
        detected = random.choice(malware_families)
        
        if detected == "None":
            risk_score = random.randint(0, 20)
            verdict = "Clean"
        else:
            risk_score = random.randint(80, 100)
            verdict = f"Malware Detected: {detected}"

        return {
            "verdict": verdict,
            "risk_score": risk_score,
            "hash_reputation": "Known Malicious" if risk_score > 80 else "Unknown/Clean",
            "metadata_ anomalies": ["Invalid header", "Obfuscated code"] if risk_score > 80 else []
        }
