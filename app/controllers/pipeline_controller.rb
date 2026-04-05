class PipelineController < ApplicationController
  before_action :authenticate_user!

  def index
    @stages = Deal.stages.keys
    @deals_by_stage = current_user.deals
      .includes(:company)
      .group_by(&:stage)
  end
end
