#!/usr/bin/env ruby

# Crear un hash con información de contacto
contact_info = {
  "nombre" => "Juan Pérez",
  "email" => "juan.perez@example.com",
  "telefono" => "+1234567890",
  "direccion" => "Calle Falsa 123, Ciudad, País"
}

# Generar un nombre de archivo aleatorio
random_filename = "contact_#{rand(1000000)}.txt"

# Guardar el hash en el archivo
File.open(random_filename, 'w') do |file|
  file.write(contact_info.to_s)
end

puts "Información de contacto guardada en: #{random_filename}"