class HumanPlayer
  #clash of no matching and already guessed, already choosen repeated chosen ones when guessed twice
  ## same elemnts, win conditon, already guessed
  #stp unliminited loop, if same guess ?
  #already guessed in display problem

  def key_for_new_game(comp_word)
    @comp_word = comp_word
    shipped_key
  end
  
#join string
  def guesser(incorrect_count, chosen, key)
    @incorrect_count = incorrect_count
    @key = key
    @key_array = @key.chars
    #p @key to be removed
    @chosen = chosen
    until @incorrect_count ==8 || win?

      turn_left = 8 - @incorrect_count

      display_split
      puts "\n\nPress any number except 0 to continue currect game\nPress 0 to SAVE GAME"
      print "ENTER NUMBER: "

      input_save_option
      if to_save?
        save
        puts "\nGAME SAVED"
        break
      elsif @chosen.length == 0 && @option == 0
        puts "Cannot save a empty game, Starting new Game" 
      else
        puts "\nStarting new game"
      end
      
      puts "\nTurns Left: #{turn_left}"
      display_chosen
      puts "\n\nYOUR GUESS: "

      input_character
      incorrect_guess?#incorrect_guess? shouold be first then chosen_arr should be modfied as we need not modfied chosen array to check
      #for incorrecg guess
      check_chosen_arr
      display_guessed_right
    end

    display_split#function call

    if @incorrect_count == 8
      puts "\nYOU LOST, TRY AGAIN"
      puts "Correct word- #{@key.downcase}\n"
    end
    if win?
      puts "\nYOU WON!!\n"
    end
  end

  def save
    [@incorrect_count ,@chosen ,@key_array.join]
  end

  def to_save?
    @option == 0 && @chosen.length != 0
  end

  def input_save_option  
    begin
      @option = Kernel.gets.match(/\d+/)[0]
    rescue
      puts "Please, Enter again: \n"
      retry
    else 
      @option = @option.strip.to_i
    end
  end

  def input_character
  loop do 
    @input_char = Kernel.gets.strip

    if @input_char.match(/[a-zA-Z]/) && @input_char.length == 1
      @input_char = @input_char.downcase
      break
    else
      puts "Enter again: "
    end
  end
  end

  def already_guessed?
    @chosen.include?(@input_char)  
  end

  def check_chosen_arr
    if already_guessed?
      display_already_guessed
    else
    @chosen.push(@input_char)
    end
  end

  def display_already_guessed
      puts "Already Guessed, Guess Another Character"
  end

  def display_chosen
    print "\nAlready choosen- ["
    @chosen.each{|char|
      print "#{char.upcase}, " 
    }
      print "]"
  end

  def win?
   #  p "win one - #{@key_array}"
    @key_array.all?{|key| key >= 'A' && key <='Z'}
  end

  def incorrect_guess?
    if already_guessed? == false
      # to remove clash of already guessed and no match, if it is true dont do it
      if @key_array.include?(@input_char) == false
        puts "\nNO MATCHING CHARACTER PRESENT IN STRING\n"
        @incorrect_count +=1
      else
        modify_key
      end

    end
  end

  def modify_key
 # p "before mod- #{@key_array}"
    @key_array.map!{|char|
      if char == @input_char
         char = char.upcase
      else
        char
      end}
  #p "after mod- #{@key_array}"
  end

  def display_guessed_right
    puts ''
    @key_array.each{|char|
      if char == char.upcase
         print "#{char}"
      else
        print "_"
      end}
  end

  def display_split
    puts "\n\n---------------------------------------------------------------------------------------------------------------------------"
  end

  private

  def shipped_key
    @key = @comp_word.comp_setter
  end

end