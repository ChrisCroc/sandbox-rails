class Ghost
  def method_missing(name)
    "tu as appelé : #{name}, mais cette méthode n'existe pas"
  end
end

g = Ghost.new
p g.hello
p g.banane

class Politician
  def method_missing(name)
    "#{name} ? Sans commentaire"
  end
end

p = Politician.new
p p.why
p p.fuckthis
