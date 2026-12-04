class ListNode

  attr_accessor :next, :prev, :val

  def initialize(val)
    @next = nil
    @prev = nil
    @val = val
  end
end

class DoublyLinkedNode

  def initialize
    @head = nil
    @tail = nil
  end

  def insert_at_head(val)
    new_node = ListNode.new(val)

    return true if first_node?(new_node)

    new_node.next = @head
    @head.prev = new_node
    @head = new_node
  end

  def insert_at_tail(val)
    new_node = ListNode.new(val)
    
    return true if first_node?(new_node)

    @tail.next = new_node
    new_node.prev = @tail
    @tail = new_node
  end

  def display_head_tail
    trav = @head
    display = []
    while !trav.nil?
      display << trav.val
      trav = trav.next
    end
    puts display.inspect
  end

  def display_tail_head
    trav = @tail
    display = []
    while !trav.nil?
      display << trav.val
      trav = trav.prev
    end
    puts display.inspect
  end

  def remove_node_by_value(val)
    removal_node = @head

    while !removal_node.nil? && removal_node.val != val
      removal_node = removal_node.next
    end

    return false if removal_node.nil?

    if removal_node.prev.nil?
      removal_node = removal_node.next
      removal_node&.prev = nil
      @head = removal_node
      return true
    end
    
    if removal_node.next.nil?
      removal_node = removal_node.prev
      removal_node&.next = nil
      @tail = removal_node
      return true
    end

    removal_node.prev.next = removal_node.next
    removal_node.next.prev = removal_node.prev
    return true
  end

  def remove_all_nodes_by_value(val)

  end

  private

  def first_node?(new_node)
    if @head.nil?
      @head = new_node
      @tail = new_node
      return true
    end
    return false
  end

end

dlly = DoublyLinkedNode.new
dlly.insert_at_head(5)
dlly.insert_at_head(4)
dlly.insert_at_head(3)
dlly.insert_at_head(1)
dlly.insert_at_head(1)
dlly.insert_at_tail(1)
dlly.insert_at_tail(7)
dlly.insert_at_tail(8)
dlly.insert_at_tail(9)

dlly.display_head_tail
dlly.display_tail_head

dlly.remove_all_nodes_by_value(1)

dlly.display_head_tail
dlly.display_tail_head
