class StudyGroup < ApplicationRecord
  belongs_to :course
  belongs_to :owner, class_name: "User", foreign_key: :user_id

  has_many :memberships, dependent: :destroy
  has_many :members, through: :memberships, source: :user
  has_many :messages, dependent: :destroy
  has_many :quizzes, dependent: :destroy
  has_many :questions, dependent: :destroy

  has_one_attached :image

  validates :name, presence: true, length: { maximum: 100 }
  validates :course_id, presence: true
  validates :capacity, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true

  def full?
    capacity.present? && memberships.count >= capacity
  end

  def member?(user)
    memberships.exists?(user_id: user.id)
  end
end
