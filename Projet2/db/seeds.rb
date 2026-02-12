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

Stroll.destroy_all
Dog.destroy_all
Dogsitter.destroy_all
City.destroy_all

10.times do
  City.create!(city_name: Faker::Address.city)
end

cities = City.all

10.times do
  Dogsitter.create!(
    name: Faker::Name.name,
    age: rand(18..60),
    price_per_hour: rand(10..30),
    city: cities.sample
  )
end

10.times do
  Dog.create!(
    name: Faker::Creature::Dog.name,
    breed: Faker::Creature::Dog.breed,
    city: cities.sample
  )
end

dogs = Dog.all
dogsitters = Dogsitter.all

20.times do
  Stroll.create!(
    dogsitter: dogsitters.sample,
    dog: dogs.sample
  )
end
