# Gossip Project (Student Project)

This is a **Ruby on Rails student project** designed to practice database modeling, associations, and seeding with Faker.

---

## Overview

The app simulates a gossip platform where:

* **Users** live in a **City**
* **Users** can write multiple **Gossips**
* **Gossips** can have multiple **Tags** (many-to-many)
* **Users** can send **Private Messages** to one or several recipients

Optional extensions include:

* **Comments** on Gossips
* **Likes** on Gossips or Comments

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

Use Rails console to check associations:

```ruby
User.first.city
City.first.users
Gossip.first.user
Tag.first.gossips
PrivateMessage.first.sender
PrivateMessage.first.users
```

---

## Note

This is a **student training project**, built for learning purposes only.