# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


PostEditor.destroy_all
Post.destroy_all
Editor.destroy_all
User.destroy_all

puts "Creating Users (Creators)..."
user1 = User.create!(name: "Mostafa", email: "mostafa@example.com")
user2 = User.create!(name: "Ahmed", email: "ahmed@example.com")

puts "Creating Editors..."
editor1 = Editor.create!(name: "Sarah (Tech Editor)")
editor2 = Editor.create!(name: "Khaled (News Editor)")

puts "Creating Posts and wiring relationships..."
post1 = Post.create!(title: "Rails Associations", content: "Learning 1:M and M:M", creator: user1)
post2 = Post.create!(title: "MVC Pattern", content: "Models, Views, Controllers", creator: user2)

# Assigning editors to posts (Many-to-Many magic!)
post1.editors << editor1
post1.editors << editor2
post2.editors << editor1

puts "Seed complete!"