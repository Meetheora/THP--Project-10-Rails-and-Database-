# FreeDoc (Student Project)

This project is a **Ruby on Rails database modeling exercise** created as part of a student training program.

The goal is to model a simple medical appointment platform where:

* Doctors and patients are connected through appointments
* Doctors can have multiple specialties
* Doctors, patients, and appointments belong to a city

The project focuses on:

* ActiveRecord associations (`belongs_to`, `has_many`, `through`)
* Join tables for many-to-many relationships
* Database migrations
* Seeding the database with Faker
* Testing associations in Rails console

---
## Setup

```bash
bundle install
rails db:create
rails db:migrate
rails db:seed
```

---

## Testing

You can test the models in Rails console:

```bash
rails console
Doctor.first.patients
Patient.first.doctors
City.first.doctors
Specialty.first.doctors
```

---

## Note

This is a **student learning project**, built for training purposes only.

