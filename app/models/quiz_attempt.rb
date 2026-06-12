class QuizAttempt < ApplicationRecord
  belongs_to :user
  belongs_to :study_group
  belongs_to :quiz, optional: true

  validates :score, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :total, numericality: { only_integer: true, greater_than: 0 }

  def percentage
    return 0 if total.zero?
    (score.to_f / total * 100).round
  end

  def pool?
    quiz_id.nil?
  end
end
