# PLP-database-week8
## mentorship program database:

X Program Mentorship Database is an open-source educational project designed to help learners understand how to manage and structure relational databases through a realistic and practical use case: a student–mentor pairing platform.

The system simulates the core functions of a mentorship program by managing students, mentors, and their pairings. Through this project, learners will gain hands-on experience in:

Database design and entity-relationship modeling.

Normalization of data for efficiency.

Writing SQL queries to manage student records, mentor expertise, and pairing assignments.

Understanding one-to-many and many-to-many relationships in relational databases.

## structure 

Students (student_id, name, email, phone)

Mentors (mentor_id, name, email, expertise)

Pairings (pairing_id, student_id, mentor_id, start_date, end_date)

Relationships:

A student can have multiple pairings.

A mentor can mentor multiple students.

Mentorship Program Database
────────────────────────────

┌───────────────┐
│   Students    │
├───────────────┤
│ PK student_id │
│ name          │
│ email         │
│ phone         │
└───────────────┘
        │ 1
        │
        │
        │ * 
┌───────────────┐
│   Pairings    │
├───────────────┤
│ PK pairing_id │
│ FK student_id │───┐
│ FK mentor_id  │   │
│ start_date    │   │
│ end_date      │   │
└───────────────┘   │
        │ *         │ 1
        │           │
        │           │
┌───────────────┐   │
│    Mentors    │◄──┘
├───────────────┤
│ PK mentor_id  │
│ name          │
│ email         │
│ expertise     │
└───────────────┘
