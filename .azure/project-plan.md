# Project Plan

**Status**: In Progress
**Created**: 2026-12-02
**Mode**: NEW

---

## 1. Project Overview

**Goal**: Build JobFinder, a cross-platform Flutter mobile application that helps applicants discover nearby jobs, submit applications, manage resumes, and track hiring while employers publish and manage vacancies and administrators enforce platform policy.

**App Type**: SPA + API

**API Login**: Yes

**Mode**: NEW

**Deployment Plan**: No deployment plan found

---

## 2. Backend - Cloud Functions for Firebase

| Component | Technology |
|-----------|------------|
| **Language** | Python |
| **Runtime** | CPython |
| **Framework** | Cloud Functions for Firebase |
| **Package Manager** | pip |
| **Test Runner** | pytest |
| **Mocking Library** | unittest.mock |
| **Test Command** | python -m pytest |
| **Orchestration** | docker-compose |

---

## 3. Frontend - Mobile App

| Component | Technology |
|-----------|------------|
| **Language** | Dart |
| **Framework** | Flutter |
| **Package Manager** | pub |
| **Test Runner** | flutter_test |
| **Mocking Library** | mockito |
| **Test Command** | flutter test |

---

## 4. Services Required

| Azure Service | Role in App | Environment Variable | Default Value (Local) | Classification |
|---------------|-------------|----------------------|-----------------------|----------------|
| Firebase Authentication | Authenticate applicants, employers, and administrators | FIREBASE_PROJECT_ID | firebase-demo-jobfinder | Essential |
| Cloud Firestore | Store profiles, jobs, applications, saved jobs, notifications, reports, and moderation records | FIREBASE_PROJECT_ID | firebase-demo-jobfinder | Essential |
| Firebase Storage | Store resumes, profile photos, company logos, and verification documents | FIREBASE_STORAGE_BUCKET | firebase-demo-jobfinder.appspot.com | Essential |
| Cloud Functions for Firebase | Run trusted verification, publishing, application, alert, moderation, deletion, and notification workflows | FIREBASE_PROJECT_ID | firebase-demo-jobfinder | Essential |
| Firebase Cloud Messaging | Send job-match, application-status, interview, and hiring alerts | FIREBASE_PROJECT_ID | firebase-demo-jobfinder | Enhancement |
| Firebase App Check | Reduce abuse and validate legitimate app and function traffic | FIREBASE_APP_CHECK_DEBUG_TOKEN | Local emulator debug token | Essential |
| Firebase Analytics | Measure onboarding, search, application, and employer workflow performance | FIREBASE_PROJECT_ID | firebase-demo-jobfinder | Enhancement |
| Firebase Crashlytics | Capture mobile crashes and stability diagnostics | FIREBASE_PROJECT_ID | firebase-demo-jobfinder | Enhancement |
| Blob Storage | Stand in for app media and document object storage where required by the deployment environment | STORAGE_CONNECTION_STRING | UseDevelopmentStorage=true | Enhancement |

---

## 5. Prerequisites

### Run

| Tool | Service(s) | Installed | Version |
|------|------------|-----------|---------|
| Flutter SDK | frontend | ❓ | unconfirmed |
| Dart SDK | frontend | ❓ | unconfirmed |
| Python | backend | ❓ | unconfirmed |
| pip | backend | ❓ | unconfirmed |
| Firebase CLI | backend, frontend | ❓ | unconfirmed |
| Firebase Emulator Suite | backend | ❓ | unconfirmed |
| Android Studio | frontend | ❓ | unconfirmed |

### Debug

| Tool | Service(s) | Installed | Version |
|------|------------|-----------|---------|
| Docker | Cloud Firestore, Firebase Storage, Blob Storage | ❓ | unconfirmed |
| Docker Compose | Cloud Firestore, Firebase Storage, Blob Storage | ❓ | unconfirmed |
| Chrome or Edge | frontend | ❓ | unconfirmed |
| Dart-Code.vs-code-flutter | frontend | ❓ | unconfirmed |
| `ms-python.python` | backend | ❓ | unconfirmed |
| `ms-python.debugpy` | backend | ❓ | unconfirmed |

All `❓` tools should be double-checked in the active shell and VS Code environment before proceeding.

---

## 6. Design System & UI

**Component Library**: Flutter Material 3
**Style Direction**: Clean, modern, mobile-first hiring interface with confident blue actions, yellow hiring highlights, compact cards, clear status hierarchy, and Poppins typography.
**Typography**: Poppins

### Color Palette

| Token | Hex | Usage |
|-------|-----|-------|
| `primary` | `#2563EB` | Primary navigation, apply actions, selected controls, and links |
| `accent` | `#FACC15` | Hiring Now highlights, urgency cues, and saved-job emphasis |
| `surface` | `#F3F4F6` | App canvas and neutral card areas |
| `text` | `#111827` | Headings, job titles, names, and primary labels |
| `muted` | `#64748B` | Secondary locations, timestamps, and helper text |
| `border` | `#CBD5E1` | Card outlines, form fields, and dividers |

### Pages

| Page | Route | Purpose | Layout |
|------|-------|---------|--------|
| Splash | / | Introduce JobFinder and route new or returning users to registration or login | hero, actions |
| Home / Map | /home | Show nearby jobs, Hiring Now opportunities, and location context | header, hero, map, card-list |
| Job Search | /jobs | Search and filter vacancies with combined location, salary, type, and work setup criteria | header, form, table, card-list |
| Job Details | /jobs/:jobId | Present role requirements, location, salary, responsibilities, and application controls | header, split(media|details), action-bar |
| Nearby Hiring | /nearby | Show companies and jobs near the applicant's selected location | header, map, card-list |
| Saved Jobs | /saved | Manage vacancies saved for later | header, card-list, empty-state |
| Applicant Profile | /profile | Review and edit location, profile, resume, applications, and account settings | header, tabs, form, action-bar |
| Application Tracking | /applications | Track submitted applications through pending, reviewed, interview, and final states | header, tabs, table, card-list |
| Notifications | /notifications | Review job-match, application, interview, and Hiring Now alerts | header, list, actions |
| Employer Dashboard | /employer/dashboard | Manage a company's jobs, applicants, and Hiring Now status | header, nav, kpi, table, action-bar |
| Post Job | /employer/jobs/new | Create a complete vacancy with location and requirements | header, form, actions |
| Candidate Review | /employer/jobs/:jobId/applications | Review candidates and update application status | header, table, tabs, action-bar |
| Administrator Moderation | /admin/moderation | Review reports and verify employers or job listings | header, table, tabs, actions |

### Sample Content

```
Splash — Product: JobFinder · Tagline: Find Jobs. Build Your Future.

Home / Map — Job:
| Company | Position | Salary | Distance | Status |
| Cebu Pacific Cargo | Warehouse Associate | PHP 18,000–22,000 | 0.8 km | Hiring Now |
| Sagay Sugar Trading | Cashier | PHP 12,000–15,000 | 2.1 km | Hiring Now |
| Negros Garden Hotel | Front Desk Assistant | PHP 15,000–18,000 | 5.4 km | Active |

Job Search — Job: Cashier · Location: Sagay City · Salary: PHP 12,000–15,000 · Job Type: Full-time · Work Setup: On-site

Job Details — Job: Cashier — Sagay Sugar Trading · Salary: PHP 12,000–15,000 · Vacancy: 3 · Type: Full-time · Setup: On-site

Nearby Hiring — Hiring record:
| Company | Job | Address | Distance | Status |
| Sagay Sugar Trading | Cashier | Sagay City, Negros Occidental | 2.1 km | Hiring Now |
| Negros Garden Hotel | Front Desk Assistant | Brgy. Poblacion, Sagay City | 5.4 km | Active |
| Magsaysay Hardware | Sales Associate | Cadiz City, Negros Occidental | 18.3 km | Hiring Now |

Saved Jobs — Saved job:
| Company | Position | Salary | Location | Status |
| Cebu Pacific Cargo | Warehouse Associate | PHP 18,000–22,000 | Sagay City | Hiring Now |
| North Negros Digital | Junior Data Encoder | PHP 16,000–20,000 | Bacolod City | Active |

Applicant Profile — Field: Full Name · Maria Santos · Region: Western Visayas · Province: Negros Occidental · City: Sagay City

Application Tracking — Application:
| Job | Company | Applied | Status | Interview |
| Cashier | Sagay Sugar Trading | 2026-12-01 | Interview | Dec 6, 10:00 AM |
| Warehouse Associate | Cebu Pacific Cargo | 2026-11-28 | Reviewed | Pending |
| Front Desk Assistant | Negros Garden Hotel | 2026-11-25 | Rejected | Not scheduled |

Notifications — Notification:
| Type | Message | Time | State |
| New job match | Sagay Sugar Trading posted Cashier | 8 minutes ago | Unread |
| Application status | Your application was moved to Interview | Yesterday | Read |
| Hiring Now | Cebu Pacific Cargo is actively hiring | Nov 30 | Read |

Employer Dashboard — Metric: Active Jobs 4 · Applications 38 · Interviews 7 · Hiring Now 2

Post Job — Position: Cashier · Salary: PHP 12,000–15,000 · Workers Needed: 3 · Job Type: Full-time · Work Setup: On-site

Candidate Review — Candidate:
| Name | Position | Submitted | Status |
| Maria Santos | Cashier | 2026-12-01 | Interview |
| Juan Dela Cruz | Cashier | 2026-11-30 | Reviewed |
| Ana Reyes | Sales Associate | 2026-11-29 | Pending |

Administrator Moderation — Queue record:
| Record | Type | Reporter | Submitted | Status |
| Sagay Sugar Trading | Employer verification | Profile validation | 2026-12-01 | Pending |
| Job JF-2841 | Duplicate job report | Maria Santos | 2026-11-30 | In review |
| North Negros Digital | Company logo report | Juan Dela Cruz | 2026-11-29 | Resolved |
```

---

## 7. Project Structure

```
jobfinder/
├── lib/
│   ├── main.dart
│   ├── app/
│   ├── features/
│   │   ├── auth/
│   │   ├── onboarding/
│   │   ├── jobs/
│   │   ├── applications/
│   │   ├── employer/
│   │   ├── notifications/
│   │   └── admin/
│   ├── data/
│   └── widgets/
├── test/
├── functions/
│   ├── main.py
│   └── requirements.txt
├── firebase.json
├── firestore.rules
├── storage.rules
├── firestore.indexes.json
├── android/
├── ios/
├── assets/
│   └── icons/
└── .azure/
    └── project-plan.md
```

---

## 8. Route Definitions

| # | Method | Path | Description | Request Body | Response Body | Status Codes |
|---|--------|------|-------------|-------------|--------------|-------------|
| 1 | GET | `/api/health` | Health check | — | `{ status, services }` | 200, 503 |
| 2 | POST | `/api/accounts/applicant/setup` | Save required applicant location and resume setup | `{ location, personalInfo, education, experience, skills }` | `{ profile, resume, setupComplete }` | 200, 422, 401 |
| 3 | POST | `/api/employers/verify` | Submit employer verification documents | `{ businessName, address, documents }` | `{ verificationStatus }` | 200, 422, 401 |
| 4 | POST | `/api/jobs` | Publish a validated job | `{ employerId, title, salary, location, requirements }` | `{ job }` | 201, 422, 401, 403 |
| 5 | PATCH | `/api/jobs/:jobId` | Edit or deactivate a job | `{ jobFields, active }` | `{ job }` | 200, 404, 401, 403 |
| 6 | POST | `/api/jobs/:jobId/applications` | Submit an applicant application | `{ resumeSnapshot, answers }` | `{ application }` | 201, 409, 422, 401, 403 |
| 7 | PATCH | `/api/applications/:applicationId/status` | Update application status or interview details | `{ status, interview }` | `{ application }` | 200, 404, 401, 403 |
| 8 | POST | `/api/notifications/token` | Register a Firebase Cloud Messaging token | `{ token, platform }` | `{ registered }` | 200, 422, 401 |
| 9 | POST | `/api/moderation/reports` | Submit a report for a listing or account | `{ subjectId, subjectType, reason }` | `{ report }` | 201, 422, 401 |
| 10 | POST | `/api/admin/moderation/:reportId/resolve` | Resolve a report or enforce account action | `{ resolution, action }` | `{ report }` | 200, 404, 401, 403 |

---

## 9. Next Steps

1. Run **azure-project-scaffold** to execute this plan
2. Run **azure-project-integrate** to wire the Flutter frontend to live Firebase data and smoke-test Cloud Functions
3. Run **azure-debug-plan** → **azure-debug-generate** for Firebase emulators and VS Code debugging
4. Run the **azure-deploy** agent when ready; it uses **azure-app-onboard** for architecture, cost estimation, IaC generation, provisioning, and Firebase deployment guidance
