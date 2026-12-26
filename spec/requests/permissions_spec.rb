require 'rails_helper'

RSpec.describe 'Permissions', type: :request do
  include Devise::Test::IntegrationHelpers

  let(:owner) { User.create!(name: 'Owner', email: 'owner@example.com', password: 'long-password') }
  let(:other) { User.create!(name: 'Other', email: 'other@example.com', password: 'long-password') }
  let!(:category) { owner.categories.create!(name: 'NBA Headlines', priority: 1) }
  let!(:article) do
    owner.articles.create!(title: 'A great game', body: 'Text', image: 'https://example.com/a.jpg',
                           categories: [category])
  end

  it 'sends visitors to the login page' do
    delete article_path(article)
    expect(response).to redirect_to(new_user_session_path)
    delete category_path(category)
    expect(response).to redirect_to(new_user_session_path)
    get users_path
    expect(response).to redirect_to(new_user_session_path)
  end

  it 'does not let a user change what belongs to another' do
    sign_in other
    patch article_path(article), params: { article: { title: 'Changed title' } }
    expect(response).to have_http_status(:not_found)
    sign_in other # The error page does not keep the session of a test
    delete category_path(category)
    expect(response).to have_http_status(:not_found)
    expect(article.reload.title).to eq 'A great game'
  end

  it 'lets the owner change and delete' do
    sign_in owner
    patch article_path(article), params: { article: { title: 'Changed title' } }
    expect(article.reload.title).to eq 'Changed title'
    delete article_path(article)
    expect(Article.count).to eq 0
  end

  it 'does not show the emails of the users' do
    sign_in other
    get users_path
    expect(response.body).to include('Owner')
    expect(response.body).to_not include('owner@example.com')
  end
end
