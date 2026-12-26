module ApplicationHelper
  def like_or_dislike_btn(article)
    like = current_user.likes.find_by(article: article)
    if like
      link_to 'Dislike!', article_like_path(article, like), method: :delete
    else
      link_to 'Like!', article_likes_path(article), method: :post
    end
  end

  def article_image(article)
    tag.img(src: article.image, alt: '')
  end
end
