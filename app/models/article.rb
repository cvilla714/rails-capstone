class Article < ApplicationRecord
  MAX_PER_USER = 10

  belongs_to :author, class_name: 'User'
  has_many :likes, dependent: :destroy
  has_many :article_categories, dependent: :destroy
  has_many :categories, through: :article_categories, source: :category

  validates :title, length: { in: 6..100 }
  validates :body, length: { maximum: 5000 }
  validates :title, :body, :image, presence: true
  validates :image, length: { maximum: 500 },
                    format: { with: %r{\A(https://|/demo/)\S+\z}, message: 'must be a link that starts with https://' },
                    allow_blank: true
  validates :categories, presence: { message: 'need at least one choice' }
  validate :author_has_room, on: :create

  scope :most_recents, -> { order(created_at: :desc, id: :desc) }

  def self.most_liked
    left_joins(:likes).group(:id).order(Arel.sql('COUNT(likes.id) DESC'), created_at: :desc).first
  end

  private

  def author_has_room
    return unless author && author.articles.where.not(id: nil).count >= MAX_PER_USER

    errors.add(:base, "This demo keeps up to #{MAX_PER_USER} articles for each user.")
  end
end
