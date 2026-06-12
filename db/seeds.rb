# Clear existing data
QuizAttempt.destroy_all
AnswerChoice.destroy_all
Question.destroy_all
Quiz.destroy_all
Message.destroy_all
Membership.destroy_all
StudyGroup.destroy_all
Course.destroy_all
User.destroy_all

# ── SCU CSEN Courses ──────────────────────────────────────────────────────────
courses_data = [
  { code: "CSEN 10",  name: "Introduction to Computer Science" },
  { code: "CSEN 11",  name: "Introduction to Programming" },
  { code: "CSEN 12",  name: "Abstract Data Types and Data Structures" },
  { code: "CSEN 20",  name: "Embedded Systems" },
  { code: "CSEN 21",  name: "Introduction to Logic Design" },
  { code: "CSEN 29",  name: "Data Structures" },
  { code: "CSEN 60",  name: "Object-Oriented Programming" },
  { code: "CSEN 79",  name: "Object-Oriented Programming and Advanced Data Structures" },
  { code: "CSEN 120", name: "Real-Time Systems" },
  { code: "CSEN 122", name: "Computer Architecture" },
  { code: "CSEN 146", name: "Computer Networks" },
  { code: "CSEN 150", name: "Introduction to Information Security" },
  { code: "CSEN 160", name: "Object-Oriented Analysis, Design, and Programming" },
  { code: "CSEN 161", name: "Web Development" },
  { code: "CSEN 162", name: "Web Infrastructure" },
  { code: "CSEN 163", name: "Web Usability" },
  { code: "CSEN 164", name: "Advanced Web Applications" },
  { code: "CSEN 165", name: "Introduction to Human Computer Interaction" },
  { code: "CSEN 166", name: "Artificial Intelligence" },
  { code: "CSEN 168", name: "Mobile Applications" },
  { code: "CSEN 169", name: "Neural Networks" },
  { code: "CSEN 171", name: "Principles of Design and Implementation of Programming Languages" },
  { code: "CSEN 172", name: "Principles of Parallel and Distributed Processing" },
  { code: "CSEN 174", name: "Software Engineering" },
  { code: "CSEN 177", name: "Operating Systems" },
  { code: "CSEN 178", name: "Introduction to Database Systems" },
  { code: "CSEN 179", name: "Theory of Automata and Formal Languages" },
  { code: "CSEN 194", name: "Senior Design Project I" },
  { code: "CSEN 195", name: "Senior Design Project II" }
]
courses = courses_data.map { |d| Course.create!(d) }
puts "Created #{courses.count} courses"

c164 = Course.find_by!(code: "CSEN 164")
c177 = Course.find_by!(code: "CSEN 177")
c166 = Course.find_by!(code: "CSEN 166")
c146 = Course.find_by!(code: "CSEN 146")
c178 = Course.find_by!(code: "CSEN 178")

# ── Users ─────────────────────────────────────────────────────────────────────
admin = User.create!(
  name:                  "Admin User",
  email:                 "admin@scu.edu",
  password:              "password",
  password_confirmation: "password",
  admin:                 true
)

alice = User.create!(
  name: "Alice Chen", email: "alice@scu.edu",
  password: "password", password_confirmation: "password"
)
bob = User.create!(
  name: "Bob Martinez", email: "bob@scu.edu",
  password: "password", password_confirmation: "password"
)
carol = User.create!(
  name: "Carol Kim", email: "carol@scu.edu",
  password: "password", password_confirmation: "password"
)
dave = User.create!(
  name: "Dave Singh", email: "dave@scu.edu",
  password: "password", password_confirmation: "password"
)
puts "Created 5 users"

# ── Study Groups ──────────────────────────────────────────────────────────────
sg1 = StudyGroup.create!(
  name: "CSEN 164 Rails Gang", course: c164, owner: alice,
  description: "Working through the Rails project together. Meeting Tuesdays 5-7pm in Library 102.", capacity: 6
)
sg2 = StudyGroup.create!(
  name: "OS Midterm Prep", course: c177, owner: bob,
  description: "Covering processes, scheduling, and memory management before the midterm.", capacity: 8
)
sg3 = StudyGroup.create!(
  name: "AI Study Squad", course: c166, owner: carol,
  description: "Search algorithms, constraint satisfaction, and machine learning study sessions."
)
sg4 = StudyGroup.create!(
  name: "Networking Notes", course: c146, owner: dave,
  description: "TCP/IP, DNS, routing protocols – sharing notes and practice problems.", capacity: 5
)
sg5 = StudyGroup.create!(
  name: "Database Designers", course: c178, owner: alice,
  description: "ER diagrams, SQL queries, normalization practice."
)
puts "Created 5 study groups"

# ── Memberships ───────────────────────────────────────────────────────────────
[ [alice, sg1], [alice, sg5],                         # Alice owns sg1, sg5 — auto-member
  [bob,   sg2],                                        # Bob owns sg2
  [carol, sg3],                                        # Carol owns sg3
  [dave,  sg4],                                        # Dave owns sg4
  [bob,   sg1], [carol, sg1], [dave, sg1],             # others join sg1
  [alice, sg2], [carol, sg2],                          # others join sg2
  [bob,   sg3], [dave,  sg3],                          # others join sg3
  [alice, sg4], [carol, sg4],                          # others join sg4
  [bob,   sg5], [carol, sg5] ].each do |user, group|
  Membership.find_or_create_by!(user: user, study_group: group)
end
puts "Created memberships"

# ── Messages ──────────────────────────────────────────────────────────────────
[
  [sg1, alice, "Hey everyone! Let's start with the User model and authentication.", "inherit",        "#000000"],
  [sg1, bob,   "Sounds good. I set up has_secure_password already 💪",             "Arial, sans-serif", "#1a56a4"],
  [sg1, carol, "Don't forget db:migrate after each new model!",                    "Georgia, serif",   "#2d6a2d"],
  [sg1, dave,  "Anyone know how to handle Active Storage for group images? 🤔",    "inherit",          "#000000"],
  [sg2, bob,   "First – everyone review Chapter 4 on scheduling.",                 "inherit",          "#000000"],
  [sg2, alice, "I made a summary doc, I'll upload it soon 📚",                     "Arial, sans-serif", "#000000"],
  [sg3, carol, "Today: A* search. Come prepared! ⭐",                              "inherit",          "#8b0000"],
  [sg3, bob,   "Does anyone have extra practice problems?",                        "inherit",          "#000000"]
].each do |group, user, content, font, color|
  Message.create!(study_group: group, user: user, content: content, font: font, color: color)
end
puts "Created messages"

# ── Full Quiz (sg1) ───────────────────────────────────────────────────────────
quiz = Quiz.create!(title: "Rails Fundamentals", study_group: sg1, user: alice, published: true)

[
  {
    content: "Which command creates a new Rails migration?",
    choices: [
      { content: "rails generate migration", correct: true },
      { content: "rails new migration",      correct: false },
      { content: "rails db:migrate",         correct: false },
      { content: "rails create migration",   correct: false }
    ]
  },
  {
    content: "What does MVC stand for in Rails?",
    choices: [
      { content: "Model-View-Controller",    correct: true },
      { content: "Module-View-Controller",   correct: false },
      { content: "Model-Variable-Class",     correct: false },
      { content: "Main-View-Code",           correct: false }
    ]
  },
  {
    content: "Which method renders a partial in ERB?",
    choices: [
      { content: "render",   correct: true },
      { content: "display",  correct: false },
      { content: "include",  correct: false },
      { content: "partial",  correct: false }
    ]
  }
].each do |q_data|
  question = quiz.questions.create!(
    content: q_data[:content], study_group: sg1, user: alice
  )
  q_data[:choices].each { |c| question.answer_choices.create!(c) }
end
puts "Created Rails quiz with questions"

# ── Pool Questions (sg1) ──────────────────────────────────────────────────────
[
  {
    user: bob,
    content: "What is the Rails convention for naming database tables?",
    choices: [
      { content: "Plural snake_case of the model name", correct: true },
      { content: "Singular CamelCase of the model name", correct: false },
      { content: "Same as the model name", correct: false },
      { content: "Plural CamelCase", correct: false }
    ]
  },
  {
    user: carol,
    content: "Which helper generates a URL for a named route?",
    choices: [
      { content: "path or url helper (e.g. users_path)", correct: true },
      { content: "link_to only",                         correct: false },
      { content: "redirect_to",                          correct: false },
      { content: "render",                               correct: false }
    ]
  }
].each do |q_data|
  question = sg1.questions.create!(
    content: q_data[:content], study_group: sg1,
    user: q_data[:user], quiz: nil
  )
  q_data[:choices].each { |c| question.answer_choices.create!(c) }
end
puts "Created pool questions"

puts "\n✅ Seed complete!"
puts "  Admin:  admin@scu.edu  / password"
puts "  User:   alice@scu.edu  / password"
puts "  User:   bob@scu.edu    / password"
