class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @companies_count = current_user.companies.count
    @contacts_count = current_user.contacts.count
  end
end
