class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :rememberable, :validatable

  has_many :articles, foreign_key: :author_id, inverse_of: :author, dependent: :destroy
  has_many :categories, foreign_key: :creator_id, inverse_of: :creator, dependent: :nullify
  has_many :likes, dependent: :destroy

  validates :name, presence: true, uniqueness: true, length: { maximum: 50 }

  def first_name
    name.split.first
  end
end
