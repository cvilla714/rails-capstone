require_relative 'boot'

require 'rails'
require 'active_record/railtie'
require 'action_controller/railtie'
require 'action_view/railtie'
require 'active_support/core_ext/integer/time'

Bundler.require(*Rails.groups)

module Capstone
  class Application < Rails::Application
    config.load_defaults 8.1
  end
end
