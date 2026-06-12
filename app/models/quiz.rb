class Quiz < ApplicationRecord
  belongs_to :study_group
  belongs_to :user

  has_many :questions, dependent: :destroy
  has_many :quiz_attempts, dependent: :destroy

  validates :title, presence: true, length: { maximum: 150 }

  scope :published, -> { where(published: true) }
end
