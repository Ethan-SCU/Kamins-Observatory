class Membership < ApplicationRecord
  belongs_to :user
  belongs_to :study_group

  validates :user_id, uniqueness: { scope: :study_group_id, message: "is already a member of this group" }
end
