class ArticlesController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_article, only: :show
  before_action :set_own_article, only: %i[edit update destroy]

  def index
    @most_liked = Article.most_liked
    @latest = Category.order(:priority).filter_map do |category|
      article = category.articles.most_recents.first
      [category, article] if article
    end
  end

  def show; end

  def new
    @article = Article.new
  end

  def edit; end

  def create
    @article = current_user.articles.new(article_params)

    if @article.save
      redirect_to @article, notice: 'Article was successfully created.'
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @article.update(article_params)
      redirect_to @article, notice: 'Article was successfully updated.'
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @article.destroy
    redirect_to articles_url, notice: 'Article was successfully destroyed.', status: :see_other
  end

  private

  def set_article
    @article = Article.find(params[:id])
  end

  # Only the author can change an article
  def set_own_article
    @article = current_user.articles.find(params[:id])
  end

  def article_params
    params.require(:article).permit(:title, :body, :image, category_ids: [])
  end
end
