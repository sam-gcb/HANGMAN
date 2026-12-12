class FileOperator
  
  def initialize(read_file, write_file)
  @read_file = read_file
  @write_file = write_file
  end 

  def generate_word
    File.readlines(
      File.join(__dir__, @read_file),
      ).sample.chomp.strip.downcase
      #File.join combines path, __dir__ alwyas refers to directory containing file, it makes it relative to directory of 
      #the file in which __dir__ was used
    #readlines converts the file into a array of strings, where each string is one line of the file
    #so we use sample on this as it converts it into array
  end

  def file_writer(json_strings_container)
      File.open(File.join(__dir__, @write_file), 'w') do |f|
        json_strings_container.each{|string|
        f.write "#{string}\n"
      }
      end
  end

  def extract_from_file(json_strings_container)
    i = 0
    File.readlines(
      File.join(__dir__, @write_file)).each do |line|
        json_strings_container[i] = line
        i += 1
      end
    return json_strings_container
  end


  def print_file
    print "\nPrinting\n"
    File.readlines(
      File.join(__dir__, @write_file)).each do |line|
        puts line
      end
  end

end