# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Este archivo se corre con: db:seed
# Crear contactos de prueba para no empezar con la lista vacia

Contact.destroy_all  # Borrar todo antes de crear

contacts = [
  { name: "Angel Martinez",       phone: "987654321", email: "angel@ejemplo.com" },
  { name: "Carlos Sanches",       phone: "087654321", email: "carlos@ejemplo.com" },
  { name: "Luis Aguilar",         phone: "997654321", email: "luis@ejemplo.com" },
  { name: "Sofia Perez",          phone: "988654321", email: "sofia@ejemplo.com" },
  { name: "Jenny Garcia",         phone: "987754321", email: "jenny@ejemplo.com" }
]

contacts.each do |attrs|
  Contact.create!(attrs)
end

puts ">>>> === Exito #{Contact.count} contactos creados ==="
