require_relative "lib/computer_player.rb"
require_relative "lib/human_player.rb"
require_relative "lib/save_game.rb"

def display
  puts "MENU\n"
  puts "Press 1 for NEW GAME \nPress 2 to PLAY SAVED GAME\nPress 3 to exit game"
  puts "Enter choice:"
end



saved_array = (1..3).to_a
display
menu_option = gets.strip.to_i
counter = -1
check_saved_game = -1
until menu_option == 3
  if menu_option ==1   
    reader = FileReader.new
    comp_word = ComputerPlayer.new(reader)
    human_pl = HumanPlayer.new
    human_pl.guesser(0, [] ,human_pl.key_for_new_game(comp_word))

    if human_pl.to_save?
      check_saved_game = 0
      saved_game = SaveGame.new(*human_pl.save)
      saved_game.array(saved_array)
      #puts "Save ="
      #p human_pl.save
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
    if check_saved_game == -1 #that is it is not created yet
      puts "\nNo saved Games, Play games to Save them"
    elsif check_saved_game == 0
    display_var = 1
    saved_game.menu(display_var)
    print "Enter number for saved game you want to play: "
    choice = gets.strip.to_i
    check = saved_game.message(choice)

      if choice == 4
        saved_game.delete_menu
        puts "\nEnter choice: "
        del_choice = gets.strip.to_i
        saved_game.delete_json_string(del_choice)
        saved_game.display_deleted(del_choice)
      end
    
    else
      puts "\nError"
    end

    if check == 0  
      saved_game_json = saved_game.pass_json(choice)
      saved_game = SaveGame.from_json(saved_game_json)
      start_save = HumanPlayer.new
    #p saved_game.saved_chosen_arr
      start_save.guesser(saved_game.saved_incorrect_guesses, saved_game.saved_chosen_arr, saved_game.saved_key_string)

    else
      puts "\nPlease try again"
    end
  end
  display
  menu_option = gets.strip.to_i
end


#to save the game in middle, i would need to constantly ask at the start of turn that do you want to sve or not 
#to keep the program running how?
#save the game at that instant and then store it
#if player selects to play saved game use json to resonctruct the object
#give option at start to save game and play a saved game 
#first ask, to svae or not save game 
#second, ask new game or saved game
#saved game shows, three saved games
#if there are only two save game, then show blank
#now when you play a saved, when you choose a saved game
#use json to transfer two arrays or rather convert them into strings and also incoorect_guess_count
#tranfer them to saved games, and then run the game with this data , i would need to overwrite hte avlues in our new created object
#to execute saved game, we would make a new object, and in that object we would need to override values