# LearnPulse 🎓

### An Intelligent Learning Platform for Student Engagement, Assessment, and Personalized Learning Recovery

LearnPulse is a smart learning platform designed to improve how students learn, track their progress, and recover from learning difficulties.

It brings together student learning tools, gamification, assessments, personalized recovery planning, teacher monitoring, and AI-assisted learning workflows.

Our goal is simple: **Help students not only start learning, but stay consistent, identify learning gaps, and get back on track.**

---
## 🌐 Live Website

**Explore LearnPulse:** https://learnpulse.serverpod.space/

LearnPulse is deployed on Serverpod Cloud.

## 🚀 Key Features

### 1. Student Learning Experience
- Student dashboard and course-oriented learning experience.
- Learning progress visibility.
- Access to assessments and recovery activities.

### 2. Gamification
- XP points and levels.
- Learning streaks.
- Badges and challenges.
- Progress-based engagement.

### 3. Assessments
- Course assessment listing.
- Assessment attempts.
- Answer saving and submission.
- Assessment results and feedback.

### 4. Personalized Learning Recovery
- Study budget management.
- Recovery plans and activities.
- Activity progress tracking.
- Support for students who fall behind.

### 5. Teacher Support
- Course recovery summaries.
- Student recovery monitoring.
- Recovery activity overrides.
- Intervention assignment.
- Teacher guidance notes.

### 6. AI-Powered Learning Assistant
An n8n-based Smart Learning Assistant prototype explores automated learning support and AI-assisted responses.

The workflow was tested against six scenarios. It remains a separate prototype rather than a production-integrated application feature.

---

## 🏗️ Technology Stack

| Layer | Technology |
|---|---|
| Frontend | Flutter |
| Backend | Serverpod 4.2 |
| Programming Language | Dart |
| Database | PostgreSQL |
| Backend Communication | Serverpod RPC Client |
| Authentication | Serverpod Auth |
| AI Workflow Prototype | n8n |
| CI/CD | GitHub Actions |
| Version Control | Git and GitHub |

---

## 🧩 System Architecture

```text
                 STUDENTS / TEACHERS
                         |
                         |
                  FLUTTER APPLICATION
                         |
                         |
                  SERVERPOD CLIENT
                         |
                         |
                  SERVERPOD BACKEND
                         |
             +-----------+-----------+
             |           |           |
          Courses    Assessments   Recovery
             |           |           |
             +-----------+-----------+
                         |
                     POSTGRESQL
                         
             AI AUTOMATION PROTOTYPE
                         |
                        n8n
```

The Flutter application communicates with the Serverpod backend through generated RPC clients. PostgreSQL provides persistent data storage.

The n8n workflow is a separate AI automation prototype.

---

## 📂 Repository Structure

```text
learnpulse/
│
├── learnpulse_flutter/       # Flutter application
│
├── learnpulse_server/        # Serverpod backend
│
├── learnpulse_client/        # Generated Serverpod client
│
├── .github/
│   └── workflows/            # GitHub Actions workflows
│
├── ARCHITECTURE.md           # System architecture
├── DEVELOPMENT_PLAN.md       # Development roadmap
├── IMPLEMENTATION_CHECKLIST.md
├── AGENTS.md                 # Development instructions
│
└── pubspec.yaml              # Dart workspace configuration
```

---

## ⚙️ Getting Started

### Prerequisites

Install the following:

- Flutter SDK
- Dart SDK
- Serverpod CLI
- PostgreSQL or the configured local Serverpod database environment
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/samuelnani444/learnpulse.git

cd learnpulse
```

### 2. Install Dependencies

```bash
dart pub get
```

### 3. Start the Serverpod Development Environment

From the repository root:

```bash
cd learnpulse_server
serverpod generate
serverpod create-migration
serverpod apply-migrations
serverpod start
```

Use migrations only when required by the current database state. Do not create or apply migrations unnecessarily.

### 4. Run the Flutter Application

The Serverpod development configuration includes the Flutter application. Alternatively, run it separately:

```bash
cd learnpulse_flutter
flutter pub get
flutter run -d chrome
```

Make sure the Flutter application's API configuration points to the correct local backend.

---

## 🧪 Testing

The repository includes backend unit and integration tests and Flutter tests.

Useful commands:

```bash
# Backend tests
cd learnpulse_server
dart test

# Backend analysis
dart analyze

# Flutter analysis
cd ../learnpulse_flutter
flutter analyze

# Flutter tests
flutter test
```

---

## 🔐 Security and Development Notes

- Keep API keys and credentials out of source control.
- Do not expose backend secrets in the Flutter application.
- Use Serverpod migrations for database schema changes.
- Do not manually edit generated Serverpod client files.
- Verify authentication and authorization before production deployment.

---

## 📌 Project Status

LearnPulse has an implemented Flutter application, Serverpod backend, gamification experience, assessment functionality, and learning recovery workflows.

Some newer frontend-to-backend integrations still require staging verification.

The AI learning assistant is an independently tested n8n prototype and is not currently integrated into the production application.

Teacher assessment authoring and additional deployment verification remain areas for further development.

---

## 🎯 Vision

We envision a learning environment where students receive more than educational content.

They receive motivation to continue, visibility into their progress, support when they struggle, and guidance to improve.

**LearnPulse — Learn Better. Stay Consistent. Recover Smarter.**
