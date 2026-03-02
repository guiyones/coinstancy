class ChecklistTemplatesController < ApplicationController
  before_action :require_login
  before_action :set_template, only: [:edit, :update, :destroy, :toggle_active]

  def index
    @templates = current_user.checklist_templates.order(:posicao)
    @templates_ativos = @templates.ativos
    @templates_inativos = @templates.where(ativo: false)
  end

  def new
    @template = current_user.checklist_templates.new
  end

  def create
    @template = current_user.checklist_templates.new(template_params)
    
    @template.posicao = current_user.checklist_templates.maximum(:posicao).to_i + 1 
    
    if @template.save 
      redirect_to checklist_templates_path, notice: "Checklist criado!"
    else 
      render :new, status: :unprocessable_entity
    end   
  end

  def edit
  end

  def update
    if @template.update(template_params)
      redirect_to checklist_templates_path, notice: "Checklist atualizado!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @template.dasativar!
    redirect_to checklist_templates_path, notice: "Checklist desativado!"
  end

  def toggle_active
    if @template.ativo?
      @template.desativar!
      message = "Checklist desativado!"
    else
      if @template.ativar!
        message = "Checklist reativado"
      else 
        message = "Não foi possivel reativar. Limite atingido."
      end
    end
    redirect_to checklist_templates_path, notice: message
  end

  private

  def set_template
    @template = current_user.checklist_templates.find(params[:id])
  end

  def template_params
    params.require(:checklist_template).permit(:titulo, :moedas_ganhas)
  end
end
