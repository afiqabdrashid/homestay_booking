# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Create roles
roles = {
  admin: Role.create!(name: 'admin'),
  owner: Role.create!(name: 'owner'),
  guest: Role.create!(name: 'guest')
}

# Create initial admin user
admin_user = User.create!(
  full_name: 'Admin User',
  email: 'admin@example.com',
  password: 'password123',
  role: roles[:admin]
)

puts "Created roles: #{roles.keys.join(', ')}"
puts "Created admin user: #{admin_user.email}"
