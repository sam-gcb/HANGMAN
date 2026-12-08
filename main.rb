require_relative "lib/computer_player.rb"
require_relative "lib/human_player.rb"
require_relative "lib/save_game.rb"

def display
  puts "Press 1 for NEW GAME \nPress 2 to PLAY SAVED GAME\nPress 3 to exit game"
  puts "Enter choice:"
end

display
option = gets.strip.chomp.to_i
until option == 3
  display
  option = gets.strip.chomp.to_i
  if option ==1 
    reader = FileReader.new
    comp_word = ComputerPlayer.new(reader)
    human_pl = HumanPlayer.new
    human_pl.guesser(0, [] ,human_pl.key_for_new_game(comp_word))
    if human_pl.save_option == 0
      saved_game = SaveGame.new(*human_pl.save)
      puts "Save ="
      p human_pl.save
      saved_game_json = saved_game.to_json
    end
  elsif option ==2
    puts "\nChoose saved game: "
    saved_game = SaveGame.from_json(saved_game_json)
    start_save = HumanPlayer.new
    p saved_game.saved_chosen_arr
    start_save.guesser(saved_game.saved_incorrect_guesses, saved_game.saved_chosen_arr, saved_game.saved_key_string)
  end
end

#saved game error, needs edge casse to save game for incorrect_guess =8, but guesses eleements = a lot
#edge case for cant save a new game  
#at start gice option to save
##cannot svae empty game, error even fro 1
##intitalise error in human player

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