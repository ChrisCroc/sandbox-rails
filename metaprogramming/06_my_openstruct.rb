class MyOpenStruct
  def initialize
    @table = {} # le tiroir interne
  end

  def method_missing(name, value = nil)
    nom = name.to_s # le nom en texte : "color=" ou "color"

    if nom.end_with?("=") # finit par "=" -> c'est un SETTER
      cle = nom.chomp("=") # on enlève le "=" -> "color"
      @table[cle] = value # on range la valeur dans le tiroir
    else
      @table[nom] # on lit la valeur dans le tiroir
    end
  end

  def respond_to_missing?(name, include_private = false)
    @table.key?(name.to_s)
  end
end

config = MyOpenStruct.new
config.color = "noir"
config.size = "M"
p config.color
p config.size
p config.respond_to?(:color)
p config.respond_to?(:banane)

user = MyOpenStruct.new
user.name = "Chris"
user.age = "34"

p "My name is #{user.name} and I am #{user.age}"
