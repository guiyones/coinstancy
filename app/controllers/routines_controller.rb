class RoutinesController < ApplicationController
  before_action :require_login
  before_action :set_routine, only: [:edit, :update, :destroy]

  def index
    @rotinas = current_user.routines.ordenadas
  end

  def new
    @routine = current_user.routines.new 
  end

  def create
    @routine = current_user.routines.new(routine_params)

    if @routine.save
      redirect_to routines_path, notice: "Rotina adicionada"
    else 
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    
  end

  def update
    if @routine.update(routine_params)
      redirect_to routines_path, notice: "Rotina atualizada!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @routine.destroy
    redirect_to routines_path, notice: "Rotina removida"
  end

  private

  def set_routine
    @routine = current_user.routines.find(params[:id])
  end

  def routine_params
    params.require(:routine).permit(:title, :begin_time)
  end
end
