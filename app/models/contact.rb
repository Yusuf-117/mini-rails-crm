class Contact < ApplicationRecord
  belongs_to :user
  belongs_to :company
  has_many :deals, dependent: :nullify

  validates :first_name, :last_name, presence: true

  scope :search, ->(query) {
          return all if query.blank?

          where(
            "first_name ILIKE :q OR last_name ILIKE :q OR email ILIKE :q OR job_title ILIKE :q",
            q: "%#{query}%",
          )
        }

  def full_name
    "#{first_name} #{last_name}"
  end
end
