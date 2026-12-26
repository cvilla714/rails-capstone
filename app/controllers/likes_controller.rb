class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    like = current_user.likes.new(article_id: params[:article_id])

    if like.save
      go_back notice: 'You liked an article.'
    else
      go_back alert: 'You cannot like this article.'
    end
  end

  def destroy
    current_user.likes.find_by(id: params[:id])&.destroy
    go_back notice: 'You disliked an article.'
  end

  private

  def go_back(message)
    redirect_back_or_to articles_path, **message, status: :see_other
  end
end
