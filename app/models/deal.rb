class Deal < ApplicationRecord
  belongs_to :user
  belongs_to :company
  belongs_to :contact, optional: true

  has_many :deal_notes, dependent: :destroy

  enum :stage, {
    lead: 0,
    qualified: 1,
    proposal: 2,
    won: 3,
    lost: 4,
  }

  validates :title, :value, :stage, presence: true

  scope :search, ->(query) {
          return all if query.blank?

          where("title ILIKE :q", q: "%#{query}%")
        }

  scope :with_stage, ->(stage) {
          return all if stage.blank?

          where(stage: stage)
        }

  scope :overdue, -> {
          where("follow_up_on < ?", Date.current)
            .where.not(stage: %i[won lost])
        }

  def overdue?
    follow_up_on.present? &&
      follow_up_on < Date.current &&
      !won? &&
      !lost?
  end
end
