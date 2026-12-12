require_relative "lib/computer_player.rb"
require_relative "lib/human_player.rb"
require_relative "lib/save_game.rb"

def display
  puts "MENU\n"
  puts "Press 1 for NEW GAME \nPress 2 to PLAY SAVED GAME\nPress 3 to exit game"
  puts "Enter choice:"
end

def input_option
  begin 
    option = Kernel.gets.match(/\d+/)[0]
  rescue
    puts "\nPlease, Enter again: \n"
    retry
  else
    option = option.strip.to_i
    return option
  end
end

def save_access?(saved_array)
  saved_array.any?{ |elem| elem.is_a?(String)}
end

saved_array = (1..3).to_a
display
menu_option = input_option

reader = FileOperator.new('../data/word-data-file.txt', '../data/json-strings.txt')
saved_array = reader.extract_from_file(saved_array)
saved_game = SaveGame.new(1,2,3)
saved_game.convert?(saved_array)
counter = saved_game.counter(saved_array)

until menu_option == 3
  if menu_option ==1   
    comp_word = ComputerPlayer.new(reader)
    human_pl = HumanPlayer.new
    human_pl.guesser(0, [] ,human_pl.key_for_new_game(comp_word))

    if human_pl.to_save?
      saved_game = SaveGame.new(*human_pl.save)
      saved_game_json = saved_game.to_json
      counter += 1
      saved_game.saved_json_string(saved_game_json, counter)#saved game is overriding and creating the saved_array again, so previous saved_array is lost 
      
      if counter >= 3
        puts "Cannot save more files, Delete some"
      end

    end
  elsif menu_option ==2
    #cannot make new object as the state of our instance vairbale would be lost 
    #edge case needed for when empty
    if save_access?(saved_array) == false #that is it is not created yet
      puts "\nNo saved Games, Play games to Save them"
    else
    display_var = 1
    saved_game.menu(display_var)
    print "Enter number for saved game you want to play: "
    choice = input_option
    check = saved_game.message(choice)

      if choice == 4
        saved_game.delete_menu
        puts "\nEnter choice: "
        del_choice = gets.strip.to_i
        saved_game.delete_json_string(del_choice)
        saved_game.display_deleted(del_choice)
      end
    end

    if check == 0  
      saved_game_json = saved_game.pass_json(choice)
      saved_game = SaveGame.from_json(saved_game_json)
      start_save = HumanPlayer.new
      start_save.guesser(saved_game.saved_incorrect_guesses, saved_game.saved_chosen_arr, saved_game.saved_key_string)

    else
      puts "\nPlease try again"
    end
  end
  display
  menu_option = input_option
end


saved_array = saved_game.saved_array
reader.file_writer(saved_array)