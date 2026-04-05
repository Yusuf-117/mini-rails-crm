class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    deals = current_user.deals

    @companies_count = current_user.companies.count
    @contacts_count = current_user.contacts.count
    @pipeline_value = deals.where.not(stage: %i[won lost]).sum(:value)
    @closing_this_week = deals.where(expected_close_on: Date.current..Date.current.end_of_week).count
    @overdue_count = deals.overdue.count
    @recent_deals = deals.includes(:company).order(created_at: :desc).limit(5)
  end
end
