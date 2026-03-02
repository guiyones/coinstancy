class DashboardController < ApplicationController
  before_action :require_login

  def show
    @user = current_user
    @dia_atual = @user.dia_atual
    @checklist_hoje = @user.checklist_hoje
    @desafios_ativos = @user.challenges.ativos || [] 
    @rotinas = @user.routines.ordenadas
    @dias_recentes = @user.days.order(date: :desc).limit(7)
  end
end
