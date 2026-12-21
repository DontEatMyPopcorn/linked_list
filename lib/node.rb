# node class
class Node
  attr_accessor :value, :next_node

  def initialize(value = nil)
    @value = value
    @next_node = nil
  end

  def define_next_node(value)
    @next_node = value
  end
end
