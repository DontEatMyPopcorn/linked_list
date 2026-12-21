require_relative 'lib/linked_list'
require_relative 'lib/node'

# test it all
#
list = LinkedList.new

puts list

puts 'time to make the list:'

list.append('dog')
list.append('cat')
list.prepend('parrot')
list.append('hamster')
list.append('snake')
list.append('turtle')

puts list
puts "size: #{list.size}"
puts "head: #{list.head}"
puts "tail: #{list.tail}"
puts "position -1: #{list.at(-1)}"
puts "position 0: #{list.at(0)}"
puts "position 1: #{list.at(1)}"
puts "position 2: #{list.at(2)}"
puts "position 40: #{list.at(40)}"

puts 'POP'
list.pop
puts list
puts "contains parrot?: #{list.contains?('parrot')}"
puts "contains dog?: #{list.contains?('dog')}"
puts "contains cat?: #{list.contains?('cat')}"
puts "contains seal?: #{list.contains?('seal')}"

puts "index parrot?: #{list.index('parrot')}"
puts "index dog?: #{list.index('dog')}"
puts "index cat?: #{list.index('cat')}"
puts "index seal?: #{list.index('seal')}"

# Add puts list to the end of the file and run it.
# Because of the naming, this should use the #to_s method you wrote earlier.

# If everything is working, the output should be ( dog ) -> ( cat ) -> ( parrot ) -> ( hamster ) -> ( snake ) -> ( turtle ) -> nil. # rubocop:disable Layout/LineLength
# Feel free to use different values to test if you like.
