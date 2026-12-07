class HumanPlayer
  #clash of no matching and already guessed, already choosen repeated chosen ones when guessed twice
  ## same elemnts, win conditon, already guessed
  #stp unliminited loop, if same guess ?
  #
  #already guessed in display problem
  
  def initialize(comp_word)
    @comp_word = comp_word
  end

  def guesser
    @key = shipped_key
    @key_array = @key.chars
    p @key# to be removed
    @incorrect_count = 0
    @chosen = Array.new
    until @incorrect_count ==8 || win?(@key_array)
      display_split
      display_chosen
      puts "\n\nYOUR GUESS: "
      input_character
      incorrect_guess?#incorrect_guess? shouold be first then chosen_arr should be modfied as we need not modfied chosen array to check
      #for incorrecg guess
      modify_chosen_arr
      display_guessed_right
    end

    display_split
    if @incorrect_count == 8
      puts "\nYOU LOST, TRY AGAIN"
    else
      puts "\nYOU WON!!"
    end
  end

  def input_character
    @input_char = gets.chomp.strip
  end

  def already_guessed?
    @chosen.any?(@input_char)  
  end

  def modify_chosen_arr
    if already_guessed?
      display_already_guessed
    else
    @chosen.push(@input_char)
    end
  end

  def display_already_guessed
      puts "Already Guessed"
  end

  def display_chosen
    print "\nAlready choosen- ["
    @chosen.each{|char|
      print "#{char.upcase}, " 
    }
      print "]"
  end

  def win?(key_array)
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