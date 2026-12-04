# JobFinder --- Complete App Design & Functional Specification

## 1. Project Overview

**App Name:** JobFinder\
**Tagline:** Find Jobs. Build Your Future.\
**Platform:** Cross-platform mobile application (Android and iOS)\
**Technology:** Flutter (Dart) + Firebase\
**Backend:** Firebase Authentication, Cloud Firestore, Firebase Storage, Cloud Functions, Firebase Cloud Messaging, and Firebase App Check\
**Purpose:** JobFinder is a location-based job vacancy and recruitment
application that helps users find nearby hiring establishments, view job
openings, check requirements and salary ranges, apply for jobs, and
track applications.

The design is based on the provided JobFinder reference image and keeps the
same visual direction:

-   Primary: `#2563EB` --- Blue
-   Accent: `#FACC15` --- Yellow
-   Text: `#111827` --- Dark
-   Secondary: `#647280` --- Gray
-   Background: `#F3F4F6` --- Light gray/white
-   Font: Poppins
-   Style: Clean, modern, simple, mobile-friendly

------------------------------------------------------------------------

# 2. Main User Types

## Applicant

An applicant can:

-   Create and edit a profile
-   Search for jobs
-   Filter jobs
-   View nearby hiring companies
-   View complete job details
-   Save jobs
-   Apply for jobs
-   Track applications
-   Receive job alerts
-   Open notifications
-   Log out

## Employer

An employer can:

-   Create an employer account
-   Create a job posting
-   Edit a job posting
-   Delete/deactivate a job posting
-   View applicants
-   Update application status
-   Mark a job as "Hiring Now"
-   Manage posted jobs
-   Log out

------------------------------------------------------------------------

# 3. Navigation Structure

The main applicant navigation uses four bottom tabs:

1.  **Home**
2.  **Jobs**
3.  **Saved**
4.  **Profile**

Every tab must open its corresponding screen.

### Navigation Rules

-   Back arrow returns to the previous screen.
-   Home icon opens Home/Map.
-   Jobs icon opens Job Search.
-   Saved icon opens Saved Jobs.
-   Profile icon opens Applicant Profile.
-   Notification bell opens Notifications.
-   Logout returns the user to the Login screen.
-   After login, the user should not be returned to Login when
    navigating between screens.

------------------------------------------------------------------------

# 4. Screen 1 --- Splash Screen

## UI

Display:

-   JobFinder logo
-   JobFinder name
-   "Find Jobs. Build Your Future."
-   Map illustration
-   Briefcase illustration
-   **Get Started** button
-   **Log In** button

## Buttons

### Get Started

**Action:** - Opens the account type selection or registration screen. -
User can choose Applicant or Employer.

### Log In

**Action:** - Opens Login screen.

## Functional Requirement

The splash screen must not trap the user. Both buttons must be
clickable.

------------------------------------------------------------------------

# 5. Authentication

## Login Screen

Fields:

-   Email
-   Password

Buttons:

-   **Log In**
-   **Create Account**
-   **Forgot Password**

### Log In

Validation:

-   Email must not be empty.
-   Email must have a valid format.
-   Password must not be empty.
-   Credentials must match an existing account.

Success:

-   Applicant with completed setup → Home/Map
-   Applicant with incomplete setup → Resume/Location Setup
-   Employer → Employer Dashboard

Failure:

-   Display a clear error message without clearing the entire form.

### Create Account

Opens registration.

### Forgot Password

Opens password recovery.

------------------------------------------------------------------------

# 6. Registration

## Applicant Registration

Fields:

-   Full Name
-   Email
-   Phone Number
-   Password
-   Confirm Password

Location is collected in the required first-login setup after account creation. The registration screen may show a short note explaining that the applicant will choose their region and place of residence next.

Buttons:

-   **Create Account**
-   **Already have an account? Log In**

Validation:

-   Required fields cannot be empty.
-   Email must be valid.
-   Password and confirmation must match.
-   Email must be unique.

After successful registration:

-   Create the applicant profile and log the user in.
-   Do not open the Home screen yet.
-   Start the **Required Applicant Setup** flow.
-   The applicant must complete the location and resume/profile information before accessing job search.
-   Save progress automatically so the user can continue if they leave and return.

### Required Applicant Setup (First Login)

This setup is required for new applicant accounts. It is separate from employer registration.

**Step 1 — Choose Location**

The applicant must manually select where they live:

-   Region
-   Province
-   City/Municipality
-   Barangay (where available)
-   Optional street/address details

Use dependent selection fields: choosing a region filters the available provinces; choosing a province filters cities/municipalities; choosing a city/municipality filters barangays.

The selected location becomes the applicant's default job-search location. Do not require device location permission. If the applicant chooses to allow device location, it may be used as an optional way to suggest or update their location, but the manually selected location remains editable in Profile and Job Search.

**Step 2 — Build Resume and Complete Profile**

Before entering the app, the applicant must create a resume by completing the required sections:

-   Personal information: full name, email, phone number
-   Address: region, province, city/municipality, barangay
-   Career objective or professional summary
-   Education: school, course/qualification, dates, and education level
-   Work experience: company, position, responsibilities, and dates (allow “No work experience yet”)
-   Skills
-   Training, certificates, or licenses (optional)
-   References (optional)

Allow the applicant to preview the resume before finishing. Provide clear progress indicators and validation messages. Required fields must be completed, while optional sections may be skipped.

**Step 3 — Finish Setup**

-   Save the applicant profile and resume.
-   Set the profile/resume status to **Complete**.
-   Open Home/Map only after required information has been completed.
-   If the applicant exits before finishing, return them to the unfinished setup step at the next login.
-   Applicants can edit their location, profile, and resume later from Profile.

The app must not invent missing resume details. Applicants enter and confirm their own information.

## Employer Registration

Fields:

-   Business/Company Name
-   Contact Person
-   Email
-   Phone Number
-   Business Address
-   Password
-   Confirm Password

After successful registration:

-   Create employer account.
-   Open Employer Dashboard.

------------------------------------------------------------------------

# 7. Screen 2 --- Home / Map

## Main Purpose

Show nearby job opportunities on an interactive map.

## UI

Top section:

-   JobFinder logo
-   Search field
-   Notification bell

Map:

-   User location
-   Job/company markers
-   Different marker colors may indicate different job categories or
    hiring status

Banner:

**"12 companies are hiring near you"**

Bottom navigation:

-   Home
-   Jobs
-   Saved
-   Profile

## Buttons and Actions

### Search Field

Action:

-   Opens Job Search.
-   Entered search text is transferred to the search field.

### Notification Bell

Action:

-   Opens Notifications.

### Map Marker

Action:

-   Shows a company/job preview.
-   Preview includes:
    -   Company
    -   Job title
    -   Distance
    -   Salary
    -   Hiring status
-   **View Job** opens Job Details.

### Hiring Now Banner

Action:

-   Opens Nearby Hiring.
-   Shows currently hiring businesses near the user.

### Home Tab

Action:

-   Returns to Home.

### Jobs Tab

Action:

-   Opens Job Search.

### Saved Tab

Action:

-   Opens Saved Jobs.

### Profile Tab

Action:

-   Opens Applicant Profile.

------------------------------------------------------------------------

# 8. Screen 3 --- Job Search / Filters

## Search

Search by:

-   Job title
-   Company
-   Keyword

## Filters

### Location

The default location filter is the region and place selected by the applicant during first-time setup.

Examples:

-   Selected region
-   Province
-   City/Municipality
-   Barangay
-   Current device location (optional, with permission)
-   Remote

Show jobs closest to the applicant's selected location first by default. Applicants can change the location filter or search in another area at any time.

### Salary Range

Examples:

-   Below ₱10,000
-   ₱10,000--₱15,000
-   ₱15,000--₱20,000
-   ₱20,000+

### Job Type

Options:

-   Full-time
-   Part-time
-   Contract
-   Internship

### Work Setup

Options:

-   On-site
-   Hybrid
-   Work from home

## Job Card

Each result displays:

-   Company logo
-   Job title
-   Company
-   Distance
-   Salary range
-   Job type
-   Work setup
-   Hiring Now status
-   Save icon

## Buttons

### Search

Filters and displays matching jobs.

### Filter

Opens filter controls.

### Apply Filters

Updates the result list.

### Clear Filters

Returns filters to default values.

### Save Icon

Toggles saved/unsaved status.

### Job Card

Opens Job Details.

### Back

Returns to previous screen.

## Empty State

If no jobs match:

> No jobs found. Try changing your search or filters.

------------------------------------------------------------------------

# 9. Screen 4 --- Job Details

## UI

Show:

-   Company cover image/logo
-   Company name
-   Job title
-   Location
-   Distance
-   Salary
-   Job type
-   Work setup
-   Hiring status
-   Requirements
-   Responsibilities
-   Working hours
-   Application deadline
-   Application instructions

## Buttons

### Save Job

Action:

-   Adds job to Saved Jobs.
-   Button changes to Saved.
-   Press again to remove it.

### Apply Now

Action:

-   If logged in → opens application form.
-   If not logged in → opens Login.

### Back

Returns to Job Search or the previous page.

## Apply Form

When the applicant presses **Apply Now**, open an application review screen that automatically uses the information and resume saved in the applicant's profile.

### Automatically Filled Information

-   Applicant name
-   Email
-   Phone number
-   Selected/current profile location
-   Resume created in the applicant's profile

Do not ask the applicant to re-enter information that is already saved. Show the selected resume and provide an option to preview it or choose an updated resume if the app supports multiple resume versions.

### Applicant Confirmation

-   Show the job title and company.
-   Show the profile information that will be sent.
-   Attach the applicant's saved resume.
-   Allow an optional cover letter/message.
-   Let the applicant edit their profile or resume before submitting if information is outdated.

Button:

**Submit Application**

Validation:

-   Required profile information must be complete.
-   A resume must exist and be attached.
-   The applicant must confirm the application before submission.
-   Prevent duplicate applications to the same job.
-   Do not allow applications to expired or inactive jobs.

After successful submission:

> Application submitted successfully.

Create an application record containing a snapshot of the submitted applicant details and the exact resume version sent. This keeps the application accurate even if the applicant edits their profile or resume later. Add the application to Application Tracking.

------------------------------------------------------------------------

# 10. Screen 5 --- Nearby Hiring

## Purpose

Show businesses that are actively hiring near the user.

## UI

-   Map
-   Company markers
-   "12 companies are hiring near you"
-   List of nearby companies

Each item shows:

-   Company
-   Distance
-   Available position
-   Salary
-   Hiring Now badge

## Buttons

### Company/Job Item

Opens Job Details.

### Map Marker

Opens the selected company's job preview.

### Back

Returns to Home.

### View Job

Opens complete Job Details.

## Sorting

Optional sorting:

-   Nearest
-   Highest salary
-   Recently posted

------------------------------------------------------------------------

# 11. Screen 6 --- Applicant Profile

## Profile Information

Display:

-   Profile photo
-   Full name
-   Email
-   Phone
-   Location
-   Education
-   Skills
-   Experience
-   Resume

## Buttons

### Edit Profile

Allows editing profile information.

### Save Changes

Validates and saves updated information.

### Edit Resume

Allows replacing/updating resume.

### Application Tracking

Opens My Applications.

### Notifications

Opens Notifications.

### Logout

Logs out the current user and returns to Login.

## Profile Validation

-   Name cannot be empty.
-   Email must remain valid.
-   Phone number must use a valid format.

------------------------------------------------------------------------

# 12. Screen 7 --- Employer Account / Post Job

## Employer Dashboard

Display:

-   Total active jobs
-   Total applicants
-   Jobs nearing deadline
-   Hiring Now jobs

Buttons:

-   **Post a Job**
-   **My Jobs**
-   **Applicants**
-   **Profile**
-   **Logout**

## Post a Job Form

Fields:

-   Job Position
-   Number of Workers Needed
-   Salary Range
-   Job Type
-   Work Setup
-   Requirements
-   Responsibilities
-   Location
-   Working Hours
-   Application Deadline
-   Contact/Application Details

## Buttons

### Post Job

Validation:

-   Required fields cannot be empty.
-   Salary must be valid.
-   Number of workers must be greater than zero.
-   Deadline cannot be in the past.

Success:

-   Job is saved.
-   Job becomes visible in search results.
-   Employer is returned to My Jobs/Dashboard.

### Cancel

Returns without saving.

------------------------------------------------------------------------

# 13. Employer Job Management

Employers must be able to:

-   View active jobs
-   Edit jobs
-   Deactivate jobs
-   Delete jobs
-   Mark jobs as Hiring Now
-   View applicants

## Edit Job

Changes are saved only after pressing **Save Changes**.

## Delete Job

Show confirmation:

> Are you sure you want to delete this job?

Buttons:

-   Cancel
-   Delete

Deleting a job removes it from active search results but should preserve
historical application records.

## Hiring Now

When enabled:

-   Display "HIRING NOW" badge.
-   Show job in Nearby Hiring when appropriate.
-   Allow applicants to identify urgent openings.

------------------------------------------------------------------------

# 14. Screen 8 --- Application Tracking

## Tabs

-   All
-   Applied
-   Under Review
-   Interview
-   Rejected
-   Hired

## Application Card

Display:

-   Job title
-   Company
-   Location
-   Application status
-   Date applied
-   Last status update

## Status Flow

Recommended application flow:

**Applied → Under Review → Interview → Hired**

Alternative final result:

**Applied → Under Review → Rejected**

## Buttons

### Application Card

Opens application details.

### Back

Returns to Profile.

## Status Rules

-   Applicant can view status.
-   Employer can update status.
-   Applicant cannot change employer-controlled status.

------------------------------------------------------------------------

# 15. Screen 9 --- Job Alerts / Notifications

## Notification Types

### New Job Match

Triggered when a newly posted job matches saved preferences.

### Hiring Now

Triggered when a nearby company becomes actively hiring.

### Application Status

Triggered when an employer updates an application.

### Interview

Triggered when an interview is scheduled or updated.

## Notification Buttons

### Notification Item

Opens the related job, application, or interview.

### Mark as Read

Marks the notification as read.

### Mark All as Read

Marks every notification as read.

### Back

Returns to previous screen.

------------------------------------------------------------------------

# 16. Screen 10 --- Hiring Now Highlight

## Purpose

Clearly highlight jobs that are urgently hiring.

## UI

-   Company image/logo
-   "HIRING NOW" badge
-   Company name
-   Distance
-   Job position
-   Salary
-   Job type
-   Experience requirement
-   **View Job** button

## View Job

Opens complete Job Details.

## Hiring Now Rules

A job is displayed as Hiring Now when:

-   Employer enables Hiring Now.
-   Job is active.
-   Application deadline has not passed.

Expired or deactivated jobs must not appear as active Hiring Now jobs.

------------------------------------------------------------------------

# 17. Saved Jobs

## Purpose

Allow applicants to save jobs for later.

Each saved item displays:

-   Company
-   Job title
-   Salary
-   Location
-   Hiring status

## Buttons

### Saved/Bookmark Icon

Toggles saved state.

### Job Card

Opens Job Details.

### Remove

Removes job from Saved Jobs.

## Empty State

> You have no saved jobs yet.

------------------------------------------------------------------------

# 18. Search and Filter Logic

The search system should support combined filters.

Example:

Search: `Cashier`

Filters:

-   Location: Sagay City
-   Salary: ₱12,000--₱15,000
-   Job Type: Full-time
-   Work Setup: On-site

The result must satisfy all selected filters.

### Search Matching

Match against:

-   Job title
-   Company name
-   Description
-   Keywords

Search should be case-insensitive.

------------------------------------------------------------------------

# 19. Location and Distance

JobFinder is location-based.

Each job should store:

-   Latitude
-   Longitude
-   Address
-   City
-   Province

Distance is calculated from the applicant's selected profile location or optional current device location.

### Default Nearby Job Results

-   Use the applicant's selected region and place of residence as the default search area.
-   Prioritize jobs in the same barangay/city, then nearby cities or municipalities, then other areas in the selected province and region.
-   Sort results by proximity by default, while still allowing applicants to choose other sorting options.
-   Do not hide all jobs outside the selected area; provide an option such as **Expand Search Area** or **Search Nationwide**.
-   Applicants can update their selected location from Profile or the Job Search location filter.
-   If a job has no valid location data, do not show a fabricated distance. Display its available address instead.

Display examples:

-   0.8 km
-   2.1 km
-   5.4 km

If location permission is unavailable:

-   Allow the user to manually select a location.
-   Do not prevent job searching.

------------------------------------------------------------------------

# 20. Job Data Structure

Each job should contain:

``` text
Job ID
Employer ID
Company Name
Company Logo
Job Title
Description
Number of Workers Needed
Salary Minimum
Salary Maximum
Job Type
Work Setup
Requirements
Responsibilities
Location
Latitude
Longitude
Working Hours
Application Deadline
Hiring Now
Date Posted
Status
```

Possible job status values:

``` text
ACTIVE
INACTIVE
EXPIRED
DELETED
```

------------------------------------------------------------------------

# 21. Applicant Data Structure

``` text
Applicant ID
Full Name
Email
Phone
Location
Region
Province
City/Municipality
Barangay
Profile Photo
Career Objective/Summary
Education
Skills
Experience
Training/Certificates/Licenses
References
Resume File or Generated Resume
Resume Completion Status
Profile Setup Completion Status
Created Date
```

------------------------------------------------------------------------

# 22. Employer Data Structure

``` text
Employer ID
Company Name
Contact Person
Email
Phone
Business Address
Business Description
Company Logo
Created Date
```

------------------------------------------------------------------------

# 23. Application Data Structure

``` text
Application ID
Job ID
Applicant ID
Resume Version/File Submitted
Applicant Information Snapshot
Cover Letter
Date Applied
Status
Employer Notes
Last Updated
```

Application status:

``` text
APPLIED
UNDER_REVIEW
INTERVIEW
HIRED
REJECTED
```

------------------------------------------------------------------------

# 24. Notification Data Structure

``` text
Notification ID
User ID
Type
Title
Message
Related Job ID
Related Application ID
Is Read
Created Date
```

------------------------------------------------------------------------

# 25. Complete Button Functionality Checklist

  Button               Function
  -------------------- --------------------------------------
  Get Started          Opens account registration
  Log In               Opens login/authenticates user
  Create Account       Opens registration
  Forgot Password      Starts password recovery
  Search               Searches jobs
  Filter               Opens filtering options
  Apply Filters        Applies selected filters
  Clear Filters        Resets filters
  Job Card             Opens job details
  Save                 Saves/unsaves a job
  Apply Now            Opens application form
  Submit Application   Creates an application
  View Job             Opens job details
  Home                 Opens Home/Map
  Jobs                 Opens Job Search
  Saved                Opens Saved Jobs
  Profile              Opens Profile
  Notification Bell    Opens Notifications
  Edit Profile         Opens profile editing
  Save Changes         Saves edited information
  Edit Resume          Updates resume
  Post a Job           Opens job posting form
  Post Job             Creates a new job
  My Jobs              Opens employer job management
  Edit Job             Opens job editing
  Delete Job           Removes/deactivates a job
  Hiring Now           Toggles active hiring status
  Applicants           Opens applicants for employer's jobs
  Application Card     Opens application details
  Mark as Read         Marks notification as read
  Mark All as Read     Marks all notifications as read
  Logout               Ends session and returns to Login
  Back                 Returns to previous screen
  Cancel               Closes current action without saving

------------------------------------------------------------------------

# 26. Error and Empty States

The application should provide clear messages.

## No Internet

> Unable to connect. Please check your internet connection and try
> again.

## No Jobs

> No jobs found. Try another keyword or adjust your filters.

## No Saved Jobs

> You have no saved jobs yet.

## Invalid Login

> Invalid email or password.

## Missing Required Field

> Please complete all required fields.

## Application Already Submitted

> You have already applied for this job.

## Expired Job

> This job is no longer accepting applications.

## Location Unavailable

> Location is unavailable. You can select your location manually.

------------------------------------------------------------------------

# 27. Security and Account Rules

-   Passwords must never be displayed as plain text.
-   Users can only edit their own profile.
-   Applicants cannot edit employer job posts.
-   Employers cannot modify another employer's jobs.
-   Applicants can only view their own applications.
-   Employers can only view applications submitted to their jobs.
-   Logout must clear the active user session.
-   Deleted accounts/jobs should not expose private information.

------------------------------------------------------------------------

# 28. Functional Screen Flow

## Applicant Flow

``` text
Splash
  ↓
Get Started / Log In
  ↓
Registration / Login
  ↓
Required Location Setup
  ↓
Required Resume/Profile Setup
  ↓
Home / Map
  ├── Search Jobs
  │     └── Job Details
  │           ├── Save
  │           └── Apply Now
  │                 └── Application
  │
  ├── Nearby Hiring
  │     └── Job Details
  │
  ├── Notifications
  │
  ├── Saved Jobs
  │     └── Job Details
  │
  └── Profile
        ├── Edit Profile
        ├── My Applications
        └── Logout
```

## Employer Flow

``` text
Splash
  ↓
Login / Registration
  ↓
Employer Dashboard
  ├── Post a Job
  ├── My Jobs
  │     ├── Edit Job
  │     ├── Delete Job
  │     └── Hiring Now
  ├── Applicants
  │     └── Update Application Status
  ├── Profile
  └── Logout
```

------------------------------------------------------------------------

# 29. UI/UX Rules

## Buttons

Primary buttons:

-   Blue background
-   White text
-   Rounded corners
-   Clear action label

Secondary buttons:

-   White/light background
-   Blue text
-   Blue border when needed

Danger buttons:

-   Use a clear destructive style for Delete/Remove actions.
-   Always require confirmation before permanent deletion.

## Cards

Job cards should have:

-   Rounded corners
-   Light shadow/border
-   Company logo
-   Important information visible without opening the card

## Typography

Use Poppins:

-   Headings: Bold
-   Subheadings: SemiBold
-   Body: Regular
-   Small labels: Medium

## Accessibility

-   Buttons must have readable labels.
-   Touch targets should be large enough for mobile use.
-   Important information should not rely only on color.
-   Error messages should be visible and understandable.

------------------------------------------------------------------------

# 30. Functional Testing Checklist

## Authentication

-   [ ] Get Started works
-   [ ] Login works
-   [ ] Invalid login is rejected
-   [ ] Registration works
-   [ ] Duplicate email is rejected
-   [ ] Logout works
-   [ ] Password recovery works

## Home

-   [ ] Map loads
-   [ ] Search opens
-   [ ] Map markers work
-   [ ] Nearby Hiring opens
-   [ ] Notifications open
-   [ ] Bottom navigation works

## Search

-   [ ] Keyword search works
-   [ ] Location filter works
-   [ ] Salary filter works
-   [ ] Job type filter works
-   [ ] Work setup filter works
-   [ ] Multiple filters work together
-   [ ] Clear filters works
-   [ ] Job cards open

## Job Details

-   [ ] Job information loads
-   [ ] Save works
-   [ ] Unsave works
-   [ ] Apply Now works
-   [ ] Expired jobs cannot be applied to
-   [ ] Duplicate applications are prevented

## Applicant

-   [ ] Profile loads
-   [ ] Edit Profile works
-   [ ] Save Changes works
-   [ ] Resume update works
-   [ ] Saved Jobs works
-   [ ] Application Tracking works

## Employer

-   [ ] Employer dashboard loads
-   [ ] Post Job works
-   [ ] Required fields validate
-   [ ] Edit Job works
-   [ ] Delete confirmation works
-   [ ] Hiring Now works
-   [ ] Applicants list works
-   [ ] Application status updates work

## Notifications

-   [ ] New job notifications appear
-   [ ] Application status notifications appear
-   [ ] Hiring Now notifications appear
-   [ ] Mark as Read works
-   [ ] Mark All as Read works

------------------------------------------------------------------------

# 31. Final Acceptance Criteria

The JobFinder application is considered functional when:

1.  Users can register and log in.
2.  Applicants can search for jobs.
3.  Applicants can filter jobs.
4.  Applicants can view jobs on a map.
5.  Applicants can view nearby hiring businesses.
6.  Applicants can save and unsave jobs.
7.  Applicants can submit applications.
8.  Applicants can track application status.
9.  Applicants can receive and open notifications.
10. Applicants can edit their profile.
11. Employers can create job posts.
12. Employers can edit and deactivate/delete job posts.
13. Employers can mark jobs as Hiring Now.
14. Employers can view applicants.
15. Employers can update application status.
16. Navigation buttons work correctly.
17. Back buttons return to the correct previous screen.
18. Validation and error messages work.
19. Expired/inactive jobs are not shown as active vacancies.
20. Logout correctly ends the current session.
21. New applicants must complete location selection and resume/profile setup before accessing Home.
22. Applicants can select region, province, city/municipality, and barangay where available.
23. Job results prioritize the applicant's selected location and nearby areas.
24. Applicants can change their preferred job-search location.
25. Apply forms automatically use the applicant's saved profile information and resume.
26. Applicants can review the information and resume before submitting an application.
27. Each application preserves a snapshot of the submitted information and resume version.

------------------------------------------------------------------------

# 32. Design Goal

JobFinder should feel simple enough for a first-time user while providing
enough functionality for real job searching and recruitment.

The main experience should always answer three questions quickly:

**Where is the job?**\
**What job is available?**\
**How can I apply?**

The interface should prioritize these actions while keeping the blue,
yellow, white, and gray JobFinder visual identity from the provided design
reference.


-----------------------------------------------------------------------

# 33. Required Applicant Onboarding and Application Rules

These rules are mandatory for the applicant experience:

1. After creating an applicant account, the user must select their region and exact available place of residence (province, city/municipality, and barangay).
2. The user must complete the required personal, education, skills, and experience information to create a resume before reaching the Home screen.
3. Users without work experience must be able to select **No work experience yet** rather than being blocked.
4. The selected residence is the default location used to find and rank nearby jobs.
5. Job results should prioritize nearby opportunities, but users must be able to expand the search area or search elsewhere.
6. When applying, JobFinder automatically fills the application using the applicant's saved profile and attaches the resume stored in their profile.
7. The applicant reviews and confirms the details before submission. The app must not silently submit an application.
8. Every submitted application stores the submitted resume version and a snapshot of the applicant information at the time of application.
9. Applicants can update their profile, location, and resume at any time. Updates affect future applications, not the historical details of applications already submitted.
10. Employers receive only the applicant information and resume that the applicant agreed to submit for that specific job.


------------------------------------------------------------------------

# 34. Final Technology Stack

JobFinder will be developed as a cross-platform mobile application for Android
and iOS.

## Frontend

- Flutter
- Dart
- Material 3 components with a custom JobFinder theme
- Poppins typography
- Responsive layouts for different phone and tablet sizes
- Accessible controls, readable text, and clear loading/error states

## Firebase Services

| Service | Purpose |
|---|---|
| Firebase Authentication | Email/password registration, login, password reset, and account identity |
| Cloud Firestore | Applicant, employer, administrator, job, application, saved-job, and notification data |
| Firebase Storage | Profile photos, company logos, and applicant resume files |
| Cloud Functions for Firebase | Trusted server-side workflows, status changes, notifications, moderation, and scheduled maintenance |
| Firebase Cloud Messaging (FCM) | Push notifications for job matches, application updates, and interviews |
| Firebase App Check | Helps ensure requests come from the legitimate JobFinder application |
| Firebase Crashlytics | Crash reporting and stability monitoring |
| Firebase Analytics | Optional, privacy-conscious product usage analytics |

Firebase configuration files and API-related configuration must be kept out
of public source control where appropriate. Production secrets must never be
hard-coded into the Flutter application.

------------------------------------------------------------------------

# 35. Application Roles and Permissions

JobFinder has three application roles. The role must be assigned and checked
using trusted backend logic and Firestore Security Rules. A client-side
screen restriction alone is not security.

## Applicant

Applicants can:

- Register and manage their own account.
- Complete the required location and resume onboarding.
- Search and filter active job vacancies.
- View job and company details.
- View nearby jobs on a map when valid location data is available.
- Save and remove saved jobs.
- Submit one application per job, subject to eligibility rules.
- View only their own applications and application history.
- View the resume and applicant-information snapshot submitted for each application.
- Receive and manage notifications.
- Edit their profile, location, and resume for future applications.
- Report suspicious or misleading job postings.
- Request account deactivation or deletion.

Applicants cannot:

- Create or edit employer job postings.
- Change their own application status.
- View another applicant's private profile, resume, or application.
- Access employer or administrator functions.

## Employer

Employers can:

- Register an employer account and create a company profile.
- Submit business information and documents for verification.
- View their verification status and respond to administrator requests.
- Create, preview, publish, edit, deactivate, and close their own job postings.
- Mark eligible active vacancies as Hiring Now.
- View applicants for their own jobs.
- Review the applicant information and resume submitted for a specific job.
- Move applications through permitted recruitment statuses.
- Add private recruitment notes visible only to authorized staff of their company.
- Schedule, update, or cancel interviews and notify applicants.
- View recruitment statistics for their own company.
- Receive notifications about new applications and applicant responses.
- Report suspicious accounts or application activity.

Employers cannot:

- Edit another employer's company or job records.
- View applications submitted to another employer's jobs.
- Change an applicant's profile or submitted resume.
- Set an application to Hired or Rejected without recording the status change
  through the authorized workflow.

## Administrator

Administrators use a protected administration area within the application.
Administrator privileges must be granted only through a trusted process,
never by allowing a user to select "Admin" during public registration.

Administrators can:

- View platform-level counts and activity summaries.
- Search and review applicant and employer accounts.
- Verify, reject, suspend, or reinstate employer accounts.
- Review submitted business verification information.
- Approve, reject, hide, or remove reported or policy-violating job postings.
- Review job reports and user reports.
- Suspend or reinstate accounts when justified by platform policy.
- Review application and job activity for moderation and support purposes,
  subject to privacy and access policies.
- Manage job categories and supported reference data.
- Review audit logs of sensitive administrative actions.
- Send platform-wide service announcements when necessary.
- View system health and operational error summaries.
- Process account deletion and data-access requests under the published
  privacy policy and applicable law.

Administrators should not browse private applicant documents or application
content unless access is necessary for a defined support, safety, legal, or
moderation purpose. Sensitive access must be restricted and audited.

------------------------------------------------------------------------

# 36. Flutter Application Structure

Use a feature-first structure so the application remains maintainable as it
grows. Keep presentation, business logic, and Firebase data access separated.

```text
jobfinder/
├── android/
├── ios/
├── assets/
│   ├── images/
│   ├── icons/
│   └── fonts/
│       └── poppins/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── core/
│   │   ├── config/
│   │   ├── constants/
│   │   ├── errors/
│   │   ├── routing/
│   │   ├── theme/
│   │   ├── utils/
│   │   └── widgets/
│   ├── models/
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── firestore_service.dart
│   │   ├── storage_service.dart
│   │   ├── notification_service.dart
│   │   └── location_service.dart
│   ├── features/
│   │   ├── authentication/
│   │   ├── onboarding/
│   │   ├── applicant/
│   │   │   ├── home/
│   │   │   ├── job_search/
│   │   │   ├── job_details/
│   │   │   ├── saved_jobs/
│   │   │   ├── applications/
│   │   │   ├── resume/
│   │   │   ├── profile/
│   │   │   └── notifications/
│   │   ├── employer/
│   │   │   ├── dashboard/
│   │   │   ├── company_profile/
│   │   │   ├── job_management/
│   │   │   ├── applicants/
│   │   │   ├── interviews/
│   │   │   └── analytics/
│   │   └── admin/
│   │       ├── dashboard/
│   │       ├── user_management/
│   │       ├── employer_verification/
│   │       ├── job_moderation/
│   │       ├── reports/
│   │       ├── categories/
│   │       └── audit_logs/
│   └── firebase_options.dart
├── functions/
│   ├── src/
│   └── package.json
├── test/
├── integration_test/
├── firestore.rules
├── firestore.indexes.json
├── storage.rules
├── firebase.json
├── pubspec.yaml
└── README.md
```

Each feature should contain its own screens, state/controller logic, and
repository or data-access layer. Shared Firebase services and common UI
components belong in `core/` or `services/`, not duplicated across screens.

Use a consistent state-management solution such as Riverpod or Bloc. Use a
typed routing solution or a centralized route configuration. The selected
approach must be used consistently throughout the project.

------------------------------------------------------------------------

# 37. Firebase Data Model

Use Cloud Firestore collections with stable document IDs and server-generated
timestamps. The following is the logical data model; field names may be
refined during implementation without changing the required behavior.

## `users/{uid}`

- `uid`
- `role` — `APPLICANT`, `EMPLOYER`, or `ADMIN`
- `email`
- `displayName`
- `phone`
- `photoUrl`
- `accountStatus` — `ACTIVE`, `SUSPENDED`, or `PENDING_DELETION`
- `createdAt`
- `updatedAt`
- `lastLoginAt`

Public registration may create only Applicant or Employer accounts.
Administrator role assignment is a trusted administrative operation.

## `applicants/{uid}`

- `uid`
- `fullName`
- `email`
- `phone`
- `profilePhotoUrl`
- `location` — region, province, city/municipality, barangay, address
- `locationPoint` — latitude and longitude when voluntarily provided
- `careerObjective`
- `education` — list of education records
- `experience` — list of experience records
- `hasNoWorkExperience`
- `skills` — list of skills
- `certificates` — list of training, certificates, and licenses
- `references` — optional list
- `resumeStatus`
- `profileSetupStatus`
- `createdAt`
- `updatedAt`

## `employers/{uid}`

- `uid`
- `companyName`
- `contactPerson`
- `email`
- `phone`
- `businessAddress`
- `businessLocationPoint`
- `businessDescription`
- `companyLogoUrl`
- `verificationStatus` — `PENDING`, `VERIFIED`, `REJECTED`, or `SUSPENDED`
- `verificationDocuments` — protected Storage references
- `createdAt`
- `updatedAt`

## `jobs/{jobId}`

- `jobId`
- `employerId`
- `companyNameSnapshot`
- `companyLogoSnapshot`
- `title`
- `description`
- `numberOfWorkers`
- `salaryMinimum`
- `salaryMaximum`
- `salaryPeriod` — hourly, daily, monthly, or negotiable
- `jobType`
- `workSetup`
- `requirements`
- `responsibilities`
- `workingHours`
- `location`
- `latitude`
- `longitude`
- `applicationDeadline`
- `applicationInstructions`
- `isHiringNow`
- `status` — `DRAFT`, `PENDING_REVIEW`, `ACTIVE`, `INACTIVE`, `EXPIRED`, or `REMOVED`
- `createdAt`
- `updatedAt`
- `publishedAt`

Only eligible, verified employers may publish jobs. Job visibility must respect
moderation status, job status, and application deadline.

## `applications/{applicationId}`

- `applicationId`
- `jobId`
- `employerId`
- `applicantId`
- `jobTitleSnapshot`
- `companyNameSnapshot`
- `applicantSnapshot`
- `resumeStoragePath`
- `resumeVersion`
- `coverLetter`
- `status` — `APPLIED`, `UNDER_REVIEW`, `INTERVIEW`, `HIRED`, or `REJECTED`
- `employerNotes`
- `interviewDetails`
- `statusHistory`
- `createdAt`
- `updatedAt`

The application record must preserve the applicant details and exact resume
version submitted. Later profile edits must not rewrite historical
applications. Create applications through a trusted transaction or callable
Cloud Function that checks job eligibility and prevents duplicates.

## `savedJobs/{uid}/items/{jobId}`

- `jobId`
- `savedAt`

## `notifications/{notificationId}`

- `notificationId`
- `recipientUid`
- `type`
- `title`
- `message`
- `relatedJobId`
- `relatedApplicationId`
- `isRead`
- `createdAt`

## `reports/{reportId}`

- `reportId`
- `reporterUid`
- `targetType` — job, employer, or user
- `targetId`
- `reason`
- `details`
- `status` — `OPEN`, `UNDER_REVIEW`, `RESOLVED`, or `DISMISSED`
- `reviewedBy`
- `createdAt`
- `updatedAt`

## `interviews/{interviewId}`

- `interviewId`
- `applicationId`
- `applicantId`
- `employerId`
- `scheduledAt`
- `locationOrMeetingLink`
- `instructions`
- `status` — `SCHEDULED`, `RESCHEDULED`, `CANCELLED`, or `COMPLETED`
- `createdAt`
- `updatedAt`

## `auditLogs/{logId}`

- `actorUid`
- `actorRole`
- `action`
- `targetType`
- `targetId`
- `metadata`
- `createdAt`

Audit logs must be created by trusted backend functions and must not be
editable by ordinary users.

------------------------------------------------------------------------

# 38. Required Backend Workflows

Use Cloud Functions for operations that must be trusted, consistent, or
triggered automatically.

1. **Account setup:** Create the role-specific profile after successful
   registration and initialize required onboarding state.
2. **Employer verification:** Notify administrators when an employer submits
   verification information and notify the employer when the decision changes.
3. **Job publishing:** Validate employer status, required job fields, salary,
   location, and deadline before publishing.
4. **Job expiration:** A scheduled function marks past-deadline jobs as
   `EXPIRED` and disables new applications.
5. **Application submission:** Confirm the applicant is eligible, the job is
   active, the deadline has not passed, a resume exists, and no duplicate
   application exists. Save the application snapshot atomically.
6. **Application status:** Validate permitted status transitions, save status
   history, and notify the applicant.
7. **Interview scheduling:** Save interview details and notify the applicant.
8. **Job alerts:** Match new active jobs against applicant preferences and
   create notifications without sending duplicate alerts.
9. **Moderation:** Apply administrator decisions to reported jobs and accounts
   and record an audit event.
10. **Account deletion:** Follow a controlled deletion workflow for
    Authentication, Firestore records, and Storage files while retaining
    records that must legally or operationally be preserved.
11. **Push notifications:** Send FCM messages from trusted backend events.
12. **Statistics:** Calculate dashboard summaries from authorized records;
    do not expose private applicant information in aggregate analytics.

All functions must validate their inputs and verify the caller's identity and
permissions. Sensitive operations must not rely on values supplied by the
client without server-side checks.

------------------------------------------------------------------------

# 39. Security and Privacy Requirements

- Enable Firebase Authentication email verification.
- Use secure password reset flows.
- Never store plaintext passwords.
- Deny access by default in Firestore and Storage Security Rules.
- Enforce role and ownership checks in Security Rules and Cloud Functions.
- Do not let users promote themselves to Employer or Administrator through
  client-side document edits.
- Restrict applicants to their own profile, saved jobs, notifications, and
  applications.
- Restrict employers to their own company, jobs, and received applications.
- Restrict administrators through trusted role claims and audited permissions.
- Protect resume files and verification documents from public access.
- Use short-lived authorized download links or authenticated file access
  where appropriate.
- Validate file type, file size, and upload ownership.
- Validate all user-entered content and sanitize any rendered rich text.
- Add rate limits or abuse controls to sensitive workflows.
- Use Firebase App Check where supported.
- Never include private personal data in analytics events or logs.
- Provide a privacy policy, terms of service, and account deletion process.
- Request device location permission only when the user chooses a
  location-based feature. Manual location selection must remain available.
- Collect only the personal information needed for recruitment and platform
  operation.
- Maintain backups and a documented recovery process.

Firestore and Storage Security Rules must be tested in the Firebase Emulator
Suite before production deployment. Rules must not be left in test mode.

------------------------------------------------------------------------

# 40. Maps, Search, and Location Implementation

- Use a supported maps SDK for Flutter, such as Google Maps for Flutter,
  with properly restricted platform API keys.
- Store coordinates only when a valid location is available.
- Keep manual region, province, city/municipality, and barangay selection
  available even when location permission is denied.
- Calculate distance from valid coordinates; never invent a distance.
- Clearly label approximate distance when the coordinates represent a
  city or area center rather than an exact address.
- Provide a list-based job search alternative to the map.
- Support keyword search and combined filters.
- Use Firestore indexes for supported query combinations.
- For scalable full-text search, use a dedicated search service or a
  carefully designed search index rather than assuming Firestore provides
  general full-text search.
- Provide expand-area and nationwide search options.
- Do not expose an applicant's exact home coordinates to employers unless
  the applicant explicitly chooses to share an appropriate address.

------------------------------------------------------------------------

# 41. User Experience and Accessibility

- Keep the JobFinder blue, yellow, white, and gray identity consistent.
- Use reusable buttons, form fields, cards, dialogs, and status labels.
- Provide loading, success, empty, offline, and error states for every
  data-driven screen.
- Disable duplicate submissions while a request is processing.
- Preserve form progress when practical.
- Confirm destructive actions such as deleting a job or removing an account.
- Use clear labels and icons; do not communicate status through color alone.
- Support screen readers, scalable text, and sufficient contrast.
- Make touch targets comfortable for mobile use.
- Handle expired sessions and network interruptions gracefully.
- Do not show fabricated sample data as real job vacancies in production.

------------------------------------------------------------------------

# 42. Testing and Quality Assurance

## Unit Tests

- Form validation and data model serialization
- Search and filter logic
- Distance calculations
- Application status transition rules
- Role and permission helper logic

## Widget Tests

- Login and registration screens
- Applicant onboarding and resume forms
- Job cards and job details
- Application review and submission
- Employer job forms and applicant lists
- Administrator moderation screens
- Navigation and error states

## Integration Tests

- Applicant registration through application submission
- Employer registration through job publication
- Employer verification and administrator decision
- Application status update and applicant notification
- Interview scheduling and notification
- Saved jobs and profile updates
- Account suspension and deletion workflows

## Firebase Emulator Tests

- Firestore Security Rules
- Storage Security Rules
- Cloud Functions
- Authentication and role restrictions
- Duplicate application prevention
- Unauthorized access attempts

## Release Checks

- Test on supported Android and iOS devices.
- Test slow, interrupted, and unavailable network connections.
- Check accessibility and different screen sizes.
- Verify production Firebase configuration.
- Verify restricted API keys and App Check.
- Confirm backup and recovery procedures.
- Resolve critical crashes and security findings before release.

------------------------------------------------------------------------

# 43. Deployment and Publication

## Firebase Environments

Maintain separate Firebase projects for:

- Development
- Staging/testing
- Production

Do not use production applicant or employer data for development testing.

## Android Release

- Configure the Android application ID and signing key.
- Configure production Firebase Android settings.
- Build and test a signed Android App Bundle (AAB).
- Prepare the store listing, screenshots, privacy policy, and support details.
- Complete Google Play testing and policy requirements before publishing.

## iOS Release

- Configure the iOS bundle identifier and signing settings.
- Configure production Firebase iOS settings.
- Build and test the iOS release.
- Prepare App Store screenshots, privacy details, and support information.
- Complete App Store review requirements before publishing.

## Production Readiness

The application is not considered publication-ready merely because it runs
on a developer's device. Before release, all critical features, backend
workflows, security rules, privacy disclosures, store requirements, and
production configurations must be tested and approved.

------------------------------------------------------------------------

# 44. Final Application Acceptance Criteria

JobFinder is ready for release only when all of the following are true:

1. Applicant, Employer, and Administrator roles have separate authorized
   experiences.
2. Registration, login, email verification, password reset, and logout work.
3. New applicants complete the required location and resume onboarding.
4. Applicants can search, filter, save, and view active jobs.
5. Map and list-based job discovery both work.
6. Employers can submit verification information.
7. Administrators can review and decide employer verification requests.
8. Verified employers can publish and manage their own jobs.
9. Administrators can moderate jobs, reports, and accounts.
10. Applicants can submit applications with a confirmed resume and
    applicant-information snapshot.
11. Duplicate and expired-job applications are prevented.
12. Employers can review applications for their own jobs only.
13. Application status changes and interview scheduling work.
14. Applicants receive and can open relevant notifications.
15. Saved jobs, profiles, and resumes persist correctly.
16. All role and ownership restrictions are enforced by backend security.
17. Sensitive files are protected by Storage Security Rules.
18. Audit records exist for sensitive administrator actions.
19. Error, loading, empty, and offline states are handled.
20. Automated tests pass and no known critical security issue remains.
21. Production Firebase configuration and release signing are complete.
22. Privacy policy, terms, support information, and store listing are ready.

------------------------------------------------------------------------

# 45. Final Product Definition

**JobFinder — Find Jobs. Build Your Future.**

JobFinder is a cross-platform Flutter and Firebase recruitment application
connecting job seekers with hiring establishments through location-based
job discovery and a complete application process.

It provides three coordinated experiences:

- **Applicants:** Discover opportunities, build resumes, apply, and track
  recruitment progress.
- **Employers:** Verify businesses, publish vacancies, review applicants,
  and manage recruitment.
- **Administrators:** Protect platform quality through account verification,
  job moderation, reports, and controlled platform management.

The final product must be a secure, tested, maintainable, and deployable
application. Every visible action must have a defined working behavior,
every private record must have enforced access controls, and every important
workflow must be tested before publication.
