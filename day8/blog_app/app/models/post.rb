class Post < ApplicationRecord
  has_many :comments, dependent: :destroy

  validates :title, presence: true, length: { maximum: 140 }
  validates :body, presence: true, length: { minimum: 5 }
  validates :author_name, presence: true, length: { maximum: 80 }
  validates :published, inclusion: { in: [true, false] }

  scope :recent, -> { order(created_at: :desc) }
  scope :published_only, -> { where(published: true) }
  scope :drafts_only, -> { where(published: false) }
end
