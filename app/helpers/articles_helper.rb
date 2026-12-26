module ArticlesHelper
  def edit_content(article)
    render 'categories/show_links', article: article if user_signed_in?
  end
end
