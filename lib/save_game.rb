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

end