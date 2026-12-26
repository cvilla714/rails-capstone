require 'rails_helper'

RSpec.describe 'Models', type: :model do
  let(:user) { User.create!(name: 'Ada Lovelace', email: 'ada@example.com', password: 'long-password') }
  let(:category) { Category.create!(name: 'NBA Headlines', priority: 1) }
  let(:attributes) do
    { title: 'all the way', body: 'making it count', image: 'https://example.com/a.jpg', categories: [category] }
  end

  it 'needs all the parts of an article' do
    expect(user.articles.new(attributes)).to be_valid
    %i[title body image categories].each do |name|
      expect(user.articles.new(attributes.except(name))).to_not be_valid
    end
  end

  it 'accepts only links as images' do
    expect(user.articles.new(attributes.merge(image: 'javascript:alert(1)'))).to_not be_valid
  end

  it 'lets a user like an article once' do
    article = user.articles.create!(attributes)
    expect(user.likes.create(article:)).to be_persisted
    expect(user.likes.create(article:)).to_not be_persisted
  end

  it 'finds the article with the most likes' do
    expect(Article.most_liked).to be_nil
    liked = user.articles.create!(attributes)
    user.articles.create!(attributes)
    user.likes.create!(article: liked)
    expect(Article.most_liked).to eq liked
  end

  it 'needs a name and a priority in a category' do
    expect(Category.new(name: 'the biggest night')).to_not be_valid
    expect(Category.new(name: 'the biggest night', priority: 7)).to be_valid
  end

  it 'needs a name and a long password in a user' do
    expect(User.new(email: 'luffy@onepiece.com', password: 'long-password')).to_not be_valid
    expect(User.new(email: 'luffy@onepiece.com', name: 'Luffy', password: 'short')).to_not be_valid
  end
end
