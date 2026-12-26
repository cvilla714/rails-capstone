require_relative 'config/environment'

# Create or update the tables when the server starts, and add the first articles
if Rails.env.production?
  ActiveRecord::Tasks::DatabaseTasks.migrate
  Rails.application.load_seed if Category.none?
end

run Rails.application
Rails.application.load_server
