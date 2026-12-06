require_relative 'file_reader'
class ComputerPlayer

  def initialize(reader)#aggregation, instead of making a object intializing, we dont need to make this class dependent upon 
    #FileReader, ai called it dependency injection, it said i brought it from outside the class so injection
    @reader = reader#removed reader = nil, because its a local vairable it vainshed when method finishes
  end

  def comp_setter
    generate_keyword
    private_key#method called
  end

  def conditions_for_word(element)
    element.length >= 5 && element.length <= 12
  end

  def generate_keyword
    @data = @reader.generate_word
    until conditions_for_word(@data)
      @data = @reader.generate_word
    end
  end

  def display
    p private_key
  end

  private
  def private_key
    @key = @data
    @data = nil
    return @key
  end
end