class FileReader
  
  def initialize
  @file_name = 'word_data_file.txt'
  end 

  def generate_word
    File.readlines(
      File.join(__dir__, @file_name),
      ).sample().chomp.strip
      #File.join combines path, __dir__ alwyas refers to directory containing file, it makes it relative to directory of 
      #the file in which __dir__ was used
    #readlines converts the file into a array of strings, where each string is one line of the file
    #so we use sample on this as it converts it into array
  end
end