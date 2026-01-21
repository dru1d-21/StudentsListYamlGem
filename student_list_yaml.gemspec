
Gem::Specification.new do |spec|
  spec.name          = "StudentsListYamlGem"
  spec.version       = "1.0.0"
  spec.authors       = ["dru1d"]
  spec.email         = ["eduard212005@gmail.com"]

  spec.summary       = "Gem для работы со списком студентов в формате YAML"
  spec.description   = "Библиотека предоставляет функциональность для чтения, записи и управления данными студентов в YAML-формате"
  spec.homepage      = "https://github.com/dru1d-21/StudentsListYamlGem"
  spec.license       = "MIT"
  spec.files         = Dir["lib/**/*.rb", "README.md", "LICENSE.txt"]
  spec.require_paths = ["lib"]
  spec.required_ruby_version = ">= 2.5.0"
  spec.add_dependency "yaml", "~> 0.1"
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.10"
  spec.add_development_dependency "yard", "~> 0.9"
end