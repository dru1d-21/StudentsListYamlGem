 require 'yaml'
 module StudentsListYamlGem
  class StudentsListYAML
    def initialize(file_path)
      @file_path = file_path
      @students = []
    end

    def read
      return unless File.exist?(@file_path)
      data = YAML.load_file(@file_path) || []
      @students = data.map { |hash| Student.new(**hash.transform_keys(&:to_sym)) }
    end

    def write
      data = @students.map do |s|
        {
          id: s.id,
          last_name: s.last_name,
          first_name: s.first_name,
          patronymic: s.patronymic,
          phone: s.instance_variable_get("@phone"),
          telegram: s.instance_variable_get("@telegram"), 
          email: s.instance_variable_get("@email"), 
          git: s.git

        }
      end
      File.write(@file_path, YAML.dump(data))
    end

    def get_student_by_id(id)
      @students.find { |s| s.id == id }
    end

    def get_k_n_student_short_list(k, n, data_list = nil)
      start = (n - 1) * k
      slice = @students[start, k] || []
      shorts = slice.map { |s| StudentShort.from_student(s) }
      if data_list
        data_list.array = shorts
      else
        data_list = DataListStudentShort.new(shorts)
      end
      data_list
    end

    def sort_by_surname_and_initials
      @students.sort_by! { |s| [s.surname, s.name, s.patronymic] }
    end

    def add_student(student_hash)
      new_id = @students.empty? ? 1 : @students.map(&:id).max + 1
      student_hash[:id]= new_id
      student= Student.new(**student_hash)
      raise ArgumentError, "Student with ID #{new_id} already exists" if !(uniq?(student_hash)) 
      @students << student
    end

    def replace_student_by_id(id, student_hash)
      index = @students.index { |s| s.id == id }
      return unless index
      student_hash[:id] = id
      raise ArgumentError, "Student with ID #{new_id} already exists" if !(uniq?(student_hash))
      @students[index] = Student.new(**student_hash)
    end
    
    def uniq?(student_hash)
      return false if @students.any? do |s|
          s == student_hash
      end
      true
    end


    def delete_student_by_id(id)
      @students.reject! { |s| s.id == id }
    end

    def get_student_short_count
      @students.size
    end
  end
end 