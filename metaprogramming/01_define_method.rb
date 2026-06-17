class Garment
  attr_accessor :name
end

p Garment.instance_methods(false)

class Robot
  define_method(:hello) do
    "bip bop"
  end
end

p Robot.new.hello

class Shirt
  [ "small", "medium", "large" ].each do |size|
    define_method(size) do
      "taille : #{size}"
    end
  end
end

shirt = Shirt.new
p shirt.small
p shirt.medium
p shirt.large
