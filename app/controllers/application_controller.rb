class ApplicationController < ActionController::Base
  include DeviseWhitelist

  before_action :set_navigation

  private

  def set_navigation
    @navigation = Category.order(:priority)
  end
end
