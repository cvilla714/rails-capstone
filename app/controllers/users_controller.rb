class UsersController < ApplicationController
  before_action :authenticate_user!

  def index
    @users = User.includes(:articles).order(:name)
  end
end
