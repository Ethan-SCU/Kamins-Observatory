class Message < ApplicationRecord
  belongs_to :user
  belongs_to :study_group

  has_many_attached :files

  validates :content, presence: true

  FONTS = [
    [ "Default", "inherit" ],
    [ "Sans-Serif", "Arial, sans-serif" ],
    [ "Serif", "Georgia, serif" ],
    [ "Monospace", "Courier New, monospace" ],
    [ "Comic Sans", "'Comic Sans MS', cursive" ],
    [ "Impact", "Impact, fantasy" ]
  ].freeze
end
