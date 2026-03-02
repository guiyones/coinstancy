class DiariesController < ApplicationController
  before_action :require_login
  before_action :set_day

  def show
    @diary = @day.diary || @day.build_diary
  end

  def create
    @diary = @day.build_diary(diary_params)
    @diary.user = current_user

    if @diary.save 
      redirect_to day_diary_path(@day), notice: ""
    else 
      render :show, status: :unprocessable_entity
    end
  end

  def update
    @diary = @day.diary

    if @diary.update(diary_params)
      redirect_to day_diary_path(@day), notice: "Diario atualizado"
    else 
      render :show, status: :unprocessable_entity
    end
  end

  private

  def set_day
    @day = current_user.days.find(params[:day_id])
  end

  def diary_params
    params.require(:diary).permit(:text)
  end
end
