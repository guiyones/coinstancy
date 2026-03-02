class ChecklistCompletionsController < ApplicationController
  before_action :require_login
  before_action :set_completion, only: [:toggle]

  def toggle
    if @completion.concluido?
      @completion.desmarcar!
      message = "Deasmarcado"
    else 
      @completion.marcar_concluido!
      message = "Parabens! +#{@completion.moedas_ganhas} moedas"
    end

    redirect_to dashboard_path, notice: message
  end

  def set_completion
    @completion = current_user.checklist_completions.find(params[:id])
  end
end
