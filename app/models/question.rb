class Question < ApplicationRecord
  belongs_to :study_group
  belongs_to :user
  belongs_to :quiz, optional: true

  has_many :answer_choices, dependent: :destroy
  accepts_nested_attributes_for :answer_choices, reject_if: :all_blank, allow_destroy: true

  validates :content, presence: true

  # quiz_id nil means this question belongs to the group's collaborative pool
  scope :pool, -> { where(quiz_id: nil) }
  scope :for_quiz, ->(quiz_id) { where(quiz_id: quiz_id) }
end
