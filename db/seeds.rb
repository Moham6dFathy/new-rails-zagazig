# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Seeding Users and Editors..."


users_date = [
    {name: "Alice", age: 30},
    {name: "Bob", age: 25},
    {name: "Charlie", age: 35}
]

users_date.each do |data|
    User.find_or_create_by!(name: data[:name], age: data[:age])
end


editors_data = [
    {name: "Dave", age: 28},
    {name: "Eve", age: 32},
    {name: "Frank", age: 27}
]

editors_data.each do |data|
    User.find_or_create_by!(name: data[:name], age: data[:age])
end

puts "Seed data created successfully!"
