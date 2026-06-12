# SCU Study Group Finder

**CSEN 164 – Advanced Web Applications | Assignment 2 | Spring 2026**

A Ruby on Rails web application for SCU students to create and join study groups, discuss course material, take quizzes, and collaborate with classmates.

---

## Deployment

Live application: http://3.144.136.53:3000

GitHub Repository: https://github.com/Ethan-SCU/Kamins-Observatory

---

## Features

- **User Accounts** — Sign up, log in, log out with session persistence (`has_secure_password`)
- **Study Groups** — Any user can create groups tagged to SCU CSEN courses; only the owner can edit the name and image
- **Membership** — Join/leave groups; unique membership enforced; owner-controlled capacity (no auto-kick)
- **Discussion Board** — Post messages with custom font and color, emoji picker, and PDF/image file attachments
- **Full Quizzes** — Group members create complete quizzes; owner publishes them; members take and score them
- **Collaborative Question Pool** — Any member contributes questions; anyone in the group can take a random pool quiz
- **Search & Filter** — Filter groups by CSEN course; search by group name
- **Admin Role** — Admin users can manage courses and moderate all content

---

## Models & Associations

| Model | Key Associations |
|-------|----------------|
| `User` | `has_many :owned_groups`, `has_many :memberships`, `has_many :study_groups through memberships` |
| `Course` | `has_many :study_groups` |
| `StudyGroup` | `belongs_to :course`, `belongs_to :owner (User)`, `has_many :memberships`, `has_many :messages`, `has_many :quizzes`, `has_one_attached :image` |
| `Membership` | `belongs_to :user`, `belongs_to :study_group` — unique per pair |
| `Message` | `belongs_to :user`, `belongs_to :study_group`, `has_many_attached :files` |
| `Quiz` | `belongs_to :study_group`, `belongs_to :user`, `has_many :questions` |
| `Question` | `belongs_to :study_group`, `belongs_to :quiz (optional)` — `quiz_id: nil` = pool question |
| `AnswerChoice` | `belongs_to :question` |
| `QuizAttempt` | `belongs_to :user`, `belongs_to :study_group`, `belongs_to :quiz (optional)` |

---

## Setup & Running

```bash
git clone <repo-url>
cd CSEN164-Assignment2
bundle install
rails db:create db:migrate db:seed
rails server
```

Then open http://localhost:3000.

---

## Sample Login Credentials

| Role  | Email           | Password |
|-------|-----------------|----------|
| Admin | admin@scu.edu   | password |
| User  | alice@scu.edu   | password |
| User  | bob@scu.edu     | password |
| User  | carol@scu.edu   | password |
| User  | dave@scu.edu    | password |

---

## Tech Stack

- **Ruby on Rails 8.1** with SQLite3
- **Bootstrap 5.3** (CDN) + Bootstrap Icons
- **Active Storage** for file uploads (images + PDFs)
- **has_secure_password** for authentication
- **Hotwire / Turbo** for minimal JS



---

## Screenshots

**Home Page**
![Home Page](screenshots/homepage.png)

**Study Group**
![Study Group](screenshots/studygroup.png)

**Create Group**
![Create Group](screenshots/creategroup.png)

**Profile Page**
![Profile Page](screenshots/profilepage.png)

**Sign Up**
![Sign Up](screenshots/signup.png)

---

## Known Limitations

- File uploads are stored locally (disk service); production should use S3 or similar
- The emoji picker is a curated static list
- Pool quiz draws up to 10 random questions
- No email verification on sign-up
