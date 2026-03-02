class ChallengesController < ApplicationController
  before_action :require_login
  before_action :set_challenge, only: [:show, :edit, :update, :destroy, :concluir, :pausar]

  def index
    @desafios_ativos = current_user.challenges.ativos 
    @desafios_pausados = current_user.challenges.where(status: 'pausado')
    @desafio_concluidos = current_user.challenges.concluidos.order(updated_at: :desc).limit(5)
  end

  def show
  end

  def new
    @challenge = current_user.challenges.new
    @custo = current_user.custo_novo_challenge
  end

  def create
    @challenge = current_user.challenges.new(challenge_params)

    if @challenge.save 
      redirect_to challenges_path, notice: "Desafio criado! Bora começar!"
    else 
      @custo = current_user.custo_novo_challenge
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @challenge.update(challenge_params)
      redirect_to challenges_path(@challenge), notice: "Desafio atualizado!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @challenge.destroy 
    redirect_to challenges_path, notice: "Desafio deletado"
  end

  def concluir
    if @challenge.concluir!
      redirect_to challenges_path, notice: "Desafio conluido! +#{challenge.moedas_totais} moedas 🎉🎉🎉"
    else
      redirect_to challenge_path(@challenge), alert: "Não foi possível concluir o desafio"
    end
  end

  def pausar
    resgatar = params[:resgatar_moedas] == '1'
    @challenge.pausar!(resgatar_moedas: resgatar)

    message = if resgatar
                "Desafio pausado. Você resgatou #{@challenge.moedas_acumuladas} moedas."
              else
                "Desafio pausado. Progresso descartado."
              end
    
    redirect_to challenges_path, notice: message
   end 
    private

    def set_challenge
      @challenge = current_user.challenges.find(params[:id])
    end

    def challenge_params
      params.require(:challenge).permit(:titulo, :descricao, :data_inicio, :data_fim, :moedas_totais)
    end
end
