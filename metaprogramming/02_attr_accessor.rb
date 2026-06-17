class Class
  def my_attr_accessor(*names) # * ramasse tous les noms dans le tableau names
    names.each do |name|
      # GETTER : méthode nommée "color" qui renvoie @color
      define_method(name) do
        instance_variable_get("@#{name}")
      end

      # SETTER : méthode nommée "color=" qui range la valeur dans @color
      define_method("#{name}=") do |value|
        instance_variable_set("@#{name}", value)
      end
    end
  end
end

class Garment
  my_attr_accessor :color, :size
end

g = Garment.new
g.color = "noir"
g.size = "M"
p g.color
p g.size
