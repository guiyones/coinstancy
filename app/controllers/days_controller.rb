class DaysController < ApplicationController
  before_action :require_login

  def index
    @days = current_user.days.order(date: :desc).limit(30)
  end

  def show
    @day = current_user.days.find(params[:id])
    @checklists = @day.checklist_completions.includes(:checklist_template)
  end
end
