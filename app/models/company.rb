class Company < ApplicationRecord
  belongs_to :user

  has_many :contacts, dependent: :destroy
  has_many :deals, dependent: :destroy

  validates :name, presence: true

  scope :search, ->(query) {
    return all if query.blank?

    where(
      "name ILIKE :q OR website ILIKE :q OR industry ILIKE :q",
      q: "%#{query}%"
    )
  }
end