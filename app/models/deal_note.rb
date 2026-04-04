class DealNote < ApplicationRecord
  belongs_to :deal

  validates :body, presence: true
end
