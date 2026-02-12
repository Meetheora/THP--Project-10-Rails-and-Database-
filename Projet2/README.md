# Dog Walking Marketplace (Student Project)

This project is a **Ruby on Rails database exercise** made as part of a student training program.

The goal is to model a dog walking marketplace where:

* Dogsitters can walk multiple dogs
* Dogs can be walked by multiple dogsitters
* Dogs and dogsitters belong to a city
* Strolls act as a join table between dogs and dogsitters

The project focuses on:

* ActiveRecord associations (`belongs_to`, `has_many`, `through`)
* Database migrations
* Seeding the database with Faker
* Testing relationships in Rails console

---

## Setup

```bash
bundle install
rails db:create
rails db:migrate
rails db:seed
```

---

##  Testing

You can test the models in Rails console:

```bash
rails console
Dogsitter.first.dogs
Dog.first.dogsitters
City.first.dogs
```

---

## Note

This is a **student learning project**, not intended for production use.
