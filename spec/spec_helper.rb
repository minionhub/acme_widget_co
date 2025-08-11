# spec/spec_helper.rb
require 'rspec'

# Automatically require all files in lib/
Dir[File.join(__dir__, '../lib/**/*.rb')].each { |file| require file }

RSpec.configure do |config|
  # Run only failed specs the next time you run tests
  config.example_status_persistence_file_path = ".rspec_status"

  # Use the documentation formatter for detailed output,
  # unless a formatter has already been configured
  config.default_formatter = 'doc' if config.files_to_run.one?

  # Run specs in random order to surface order dependencies.
  config.order = :random

  # Seed global randomization in this process using the `--seed` CLI option.
  Kernel.srand config.seed
end
