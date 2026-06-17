require "ostruct"

user = OpenStruct.new
user.name = "Chris"
user.city = "Bruxelles"

puts user.name
puts user.city

garment = OpenStruct.new
garment.color = "black"
garment.brand = "Eme studio"
garment.size = "M"
garment.price = "150$"

puts "This #{garment.color} sweater from #{garment.brand} is in size #{garment.size} and costs #{garment.price}"
