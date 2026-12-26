class Category < ApplicationRecord
  MAX_CATEGORIES = 10

  belongs_to :creator, class_name: 'User', optional: true
  has_many :article_categories, dependent: :destroy
  has_many :articles, through: :article_categories, source: :article

  validates :name, presence: true, uniqueness: true, length: { in: 6..29 }
  validates :priority, numericality: { only_integer: true, in: 0..1000 }
  validate :room_for_more, on: :create

  private

  def room_for_more
    return if Category.count < MAX_CATEGORIES

    errors.add(:base, "This demo keeps up to #{MAX_CATEGORIES} categories.")
  end
end
