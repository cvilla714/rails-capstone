require 'rails_helper'

RSpec.describe 'Visitors', type: :feature do
  def register(name)
    visit new_user_registration_path
    fill_in 'Email', with: "#{name}@example.com"
    fill_in 'Name', with: name
    fill_in 'Password', with: 'long-password'
    click_on 'Sign up', match: :first
  end

  it 'shows an empty home page' do
    visit root_path
    expect(page).to have_content('please create a new article')
  end

  it 'shows the example articles' do
    Rails.application.load_seed
    visit root_path
    expect(page).to have_content('Soccer Headlines').and have_content('How a high press wins the ball back')
    click_on 'NHL Top News'
    expect(page).to have_content('How a power play finds its shot')
  end

  it 'registers and logs in with a password' do
    register('ada')
    expect(page).to have_content('Welcome! You have signed up successfully.')
    Capybara.reset_sessions!

    visit new_user_session_path
    fill_in 'Email', with: 'ada@example.com'
    fill_in 'Password', with: 'password'
    click_on 'Log in'
    expect(page).to have_content('Invalid email or password')

    fill_in 'Password', with: 'long-password'
    click_on 'Log in'
    expect(page).to have_content('Signed in successfully')
  end

  it 'publishes an article' do
    Category.create!(name: 'NBA Headlines', priority: 1)
    register('ada')
    visit new_article_path
    fill_in 'Title', with: 'A great game'
    fill_in 'Body', with: 'It went to overtime.'
    fill_in 'Image link', with: 'https://example.com/game.jpg'
    select 'NBA Headlines', from: 'Categories'
    click_on 'Create Article'
    expect(page).to have_content('Article was successfully created.').and have_content('By ada in NBA Headlines')
  end
end
