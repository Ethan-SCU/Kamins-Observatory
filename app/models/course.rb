class Course < ApplicationRecord
  has_many :study_groups, dependent: :nullify

  validates :code, presence: true, uniqueness: true
  validates :name, presence: true

  def display
    "#{code} – #{name}"
  end
end
