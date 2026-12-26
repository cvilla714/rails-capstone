class CategoriesController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_own_category, only: %i[edit update destroy]

  def index
    @categories = Category.order(:priority)
  end

  def show
    @category = Category.find(params[:id])
    @articles = @category.articles.most_recents.includes(:author).load
    redirect_to root_path, notice: 'There are no articles on this category yet' if @articles.empty?
  end

  def new
    @category = Category.new
  end

  def edit; end

  def create
    @category = current_user.categories.new(category_params)

    if @category.save
      redirect_to categories_path, notice: 'Category was successfully created.'
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @category.update(category_params)
      redirect_to categories_path, notice: 'Category was successfully updated.'
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @category.destroy
    redirect_to categories_url, notice: 'Category was successfully destroyed.', status: :see_other
  end

  private

  # Only the user who added a category can change it
  def set_own_category
    @category = current_user.categories.find(params[:id])
  end

  def category_params
    params.require(:category).permit(:name, :priority)
  end
end
