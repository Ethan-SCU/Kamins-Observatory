class User < ApplicationRecord
  has_secure_password

  has_many :owned_groups, class_name: "StudyGroup", foreign_key: :user_id, dependent: :destroy
  has_many :memberships, dependent: :destroy
  has_many :study_groups, through: :memberships
  has_many :messages, dependent: :destroy
  has_many :quizzes, dependent: :destroy
  has_many :questions, dependent: :destroy
  has_many :quiz_attempts, dependent: :destroy

  validates :name, presence: true, length: { maximum: 50 }
  validates :email, presence: true, uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, allow_nil: true

  before_save { self.email = email.downcase }
end
