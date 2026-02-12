# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'faker'

# Cities
10.times do
  City.create!(
    name: Faker::Address.city,
    zip_code: Faker::Address.zip_code
  )
end

# Users
50.times do
  User.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    description: Faker::Lorem.sentence,
    email: Faker::Internet.email,
    age: rand(18..80),
    city: City.all.sample
  )
end

# Gossips
200.times do
  Gossip.create!(
    title: Faker::Book.title,
    content: Faker::Lorem.paragraph,
    user: User.all.sample
  )
end

users = User.all

10.times do
  sender = users.sample
  recipients = users.sample(rand(1..3)) # 1 à 3 destinataires

  pm = PrivateMessage.create!(
    content: Faker::Lorem.sentence,
    sender: sender
  )

  recipients.each do |r|
    Recipient.create!(private_message: pm, user: r)
  end
end
