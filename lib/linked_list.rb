# represents a linked list.
class LinkedList
  attr_reader :head, :tail

  def initialize
    @head = nil
    @tail = nil
  end

  def append(value)
    if @head.nil?
      @head = Node.new(value)
      @tail = @head
    else
      new_node = Node.new(value)
      @tail.define_next_node(new_node)
      @tail = new_node
    end
  end

  def prepend(value)
    if @head.nil?
      @head = Node.new(value)
      @tail = @head
    else
      previous_head = @head
      @head = Node.new(value)
      @head.define_next_node(previous_head)
    end
  end

  def size
    list_size = 0
    return if @head.nil?

    current_node = @head
    until current_node.nil?
      list_size += 1
      current_node = current_node.next_node
    end
    list_size
  end

  def at(index)
    if index >= 0
      current_node = @head
      for i in 1..index
        return if current_node.nil?

        current_node = current_node.next_node
        i += 1

      end
    elsif index < 0
      return nil
    else
      current_node = nil
      return nil
    end
    return nil if current_node.nil?

    current_node.value
  end

  def pop
    return nil if @head.nil?

    popped_node = @head
    @head = @head.next_node
  end

  def contains?(value)
    current_node = @head
    until current_node.nil?
      return true if current_node.value == value

      current_node = current_node.next_node
    end
    false
  end

  def index(value)
    current_node = @head
    index = 0
    until current_node.nil?
      return index if current_node.value == value

      current_node = current_node.next_node
      index += 1
    end
    nil
  end

  def to_s
    printout = ''
    current_node = @head
    until current_node.nil?
      if printout == ''
        printout << "(#{current_node.value})"
        current_node = current_node.next_node
      else
        printout << ' -> '
        printout << "(#{current_node.value})"
        current_node = current_node.next_node
      end
    end
    if printout == ''
      printout
    else
      printout << ' -> nil'
    end
    printout
  end
end
