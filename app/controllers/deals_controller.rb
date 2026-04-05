class DealsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_deal, only: %i[show edit update destroy move_stage]

  def index
    @query = params[:query]
    @stage = params[:stage]

    @deals = current_user.deals
                         .includes(:company, :contact, :deal_notes)
                         .search(@query)
                         .with_stage(@stage)
                         .order(created_at: :desc)
  end

  def show
    @note = @deal.deal_notes.new
  end

  def new
    @deal = current_user.deals.new(stage: :lead)
  end

  def create
    @deal = current_user.deals.new(deal_params)

    if @deal.save
      create_note_if_present
      redirect_to @deal, notice: "Deal created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @deal.update(deal_params)
      create_note_if_present
      redirect_to @deal, notice: "Deal updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @deal.destroy
    redirect_to deals_path, notice: "Deal deleted."
  end

  def move_stage
    @deal.update!(stage: params[:stage])
    head :ok
  end

  private

  def set_deal
    @deal = current_user.deals.find(params[:id])
  end

  def deal_params
    params.require(:deal).permit(
      :company_id,
      :contact_id,
      :title,
      :value,
      :stage,
      :expected_close_on,
      :follow_up_on
    )
  end

  def create_note_if_present
    return if params[:deal][:note_body].blank?

    @deal.deal_notes.create!(body: params[:deal][:note_body])
  end
end
