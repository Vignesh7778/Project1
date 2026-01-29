# ForensiX AI - Mini Projects Report

## 1. Abstract
ForensiX AI is a cohesive digital forensics application designed to assist junior investigators and students in analyzing digital evidence. By integrating automated file analysis and checking for indicators of compromise (IoCs), the system reduces the time required for preliminary investigation. The application utilizes a Flutter-based cross-platform interface and a Python FastAPI backend to ensure scalability and ease of use.

## 2. Introduction
Cybercrime investigation involves analyzing vast amounts of digital data. Manual analysis is time-consuming and prone to human error. ForensiX AI aims to bridge this gap by providing an automated, user-friendly tool for basic forensic triage, making it suitable for academic evaluation and small-scale incident response.

## 3. System Analysis
### 3.1 Existing System
Current forensic tools (e.g., Autopsy, EnCase) are resource-intensive, complex, and expensive. They are often overkill for simple file analysis or academic projects.

### 3.2 Proposed System
ForensiX AI offers a lightweight alternative with:
- Intuitive Dashboard
- Drag-and-drop evidence management
- Automated risk scoring
- Instant report generation

## 4. System Design
### 4.1 Architecture
The system follows a client-server architecture:
- **Client**: Flutter (Dart) application for UI.
- **Server**: FastAPI (Python) for logic and AI/Mock processing.
- **Database**: SQLite for case metadata.

### 4.2 Modules
1. **User Authentication**: Secure JWT-based login.
2. **Case Management**: Organize evidence by investigation cases.
3. **Forensics Engine**: Analyzes emails for phishing and files for malware metadata.
4. **Reporting**: Exports findings in a readable format.

## 5. Implementation
The project is implemented using:
- **Frontend**: Flutter framework, Riverpod for state management.
- **Backend**: Python 3.9+, FastAPI, SQLAlchemy.
- **Database**: SQLite.

## 6. Testing
- **Unit Testing**: Verified API endpoints using Postman.
- **Integration Testing**: Verified data flow from Flutter upload to Backend analysis.
- **User Acceptance Testing (UAT)**: Evaluated UI responsiveness and report accuracy.

## 7. Conclusion
ForensiX AI successfully demonstrates the potential of automating basic forensic tasks. Future enhancements could include integration with real AI models (OpenAI/Gemini) and support for disk imaging analysis.

## 8. References
- Flutter Documentation
- FastAPI Documentation
- Digital Forensics Frameworks
