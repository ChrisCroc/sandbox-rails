class Animal
  def bark
    "waouf"
  end

  def meow
    "miaou"
  end
end

a = Animal.new

# 1. apple normal
p a.bark

# 2. le MEME appel, via send (le nom est une valeur, le symbole :bark)
p a.send(:bark)

# 3. l'intérêt : le nom vient d'une variable
methode = :meow
p a.send(methode)

[ :bark, :meow ].each do |nom|
  p a.send(nom)
end
