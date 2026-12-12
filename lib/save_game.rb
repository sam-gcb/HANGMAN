require 'json'

class SaveGame

  attr_accessor :saved_incorrect_guesses, :saved_chosen_arr, :saved_key_string
  
  def initialize(saved_incorrect_guesses, saved_chosen_arr, saved_key_string)
    @saved_incorrect_guesses = saved_incorrect_guesses
    @saved_chosen_arr = saved_chosen_arr
    @saved_key_string = saved_key_string
  end

  def to_json

    JSON.dump({
      :saved_incorrect_guesses => @saved_incorrect_guesses,
      :saved_chosen_arr => @saved_chosen_arr,
      :saved_key_string => @saved_key_string
    })
    
  end

  def self.from_json(string)

    data = JSON.load string
    self.new(data['saved_incorrect_guesses'], data['saved_chosen_arr'], data['saved_key_string'])

  end

  def menu(num)
    display_menu
    display_game(num)
  end

  def display_menu
    puts "Save Menu:
    Choose saved game: \n
    1)Press 1 for 1st saved game\n
    2)Press 2 for 2nd saved game\n
    3)Press 3 for 3rd saved game\n
    4)Press 4 to delete\n
    5)Press any number to return to MENU"
  end

  def display_game(num)
    @@saved_array.each{|element|
      if element.is_a?(String)
        puts "#{num})Saved Game#{num}"
      elsif element.is_a?(Integer)
        puts "#{element})-"
      else
        puts "Error code #save"
      end
      num +=1
    }
    
  end

  def delete_menu
      puts "Save Menu:
      Choose saved game: \n
      1)Press 1 to delete 1st saved game\n
      2)Press 2 to delete 2nd saved game\n
      3)Press 3 to delete 3rd saved game\n"
  end

  def display_deleted(choice)
    choice = choice - 1
    if @@saved_array[choice].is_a?(Integer)
      puts "\nDELETED"
    else
      puts "\nGame does not exist"
    end   
  end

  def delete_json_string(choice)
    choice = choice - 1
    if @@saved_array[choice].is_a?(String)
      @@saved_array[choice] = choice + 1
    else
      @@saved_array
    end
  end
  #replace by integer
  

  def counter(saved_array)
    counter = - 1
    saved_array.each{ |elem|
      if elem.is_a?(String)
        counter += 1
      else
        counter
      end
    }
    return counter
  end

  def convert?(saved_array)
    @@saved_array = saved_array
    @@saved_array.map!{|element|
      if element.to_i == 0
        element.strip
      else 
        element.to_i
      end
    }
  end

  def saved_json_string(json_string, counter)
    @@saved_array[counter] = json_string
  end


  def message(choice)
    choice = choice - 1 
    if @@saved_array[choice].is_a?(String)
      puts "\nStarting Saved Game......."
      return 0
    elsif @@saved_array[choice].is_a?(Integer)
      puts "\nNO GAME PRESENT, CHECK YOUR INPUT"
      return -1
    else
      puts "\nReturning to menu"
      return -1
    end
  end

  def pass_json(choice)    
    choice = choice - 1
    @@saved_array[choice]
  end

  def saved_array
    @@saved_array
  end

  #iterate throguuh the array and with for confitonas, do one for puts - and onw for puts saved game1, 2, or 3
end