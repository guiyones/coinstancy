class User < ApplicationRecord
  has_secure_password
  
  #Relacionametos
  has_many :days,  dependent: :destroy
  has_many :checklist_templates, dependent: :destroy
  has_many :checklist_completions, dependent: :destroy
  has_many :diaries, dependent: :destroy
  has_many :challenges, dependent: :destroy
  has_many :routines, dependent: :destroy

  #Validações
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: {with: URI::MailTo::EMAIL_REGEXP}
  validates :moedas_constancia, numericality: { greater_than_or_equal_to: 0 }
  validates :checklist_limit, numericality: { greater_than_or_equal_to: 1 } 
  validates :challange_limit, numericality: { greater_than_or_equal_to: 1 }

  def dia_atual 
    days.find_or_create_by(date:Date.today)
  end

  def dias_de_constancia
    days.where('day_coins_earned > 0').count
  end

  def pode_criar_checklist?
    checklist_templates.ativos.count < checklist_limit    
  end

  def pode_criar_challenge?
    challenges.ativos.count < challenges_limit
  end

  def custo_novo_challenge
    challenges.ativos.count.zero? ? 0 : 5
  end
  
  def pode_pagar_challenge?
   moedas_constancia >= custo_novo_challenge 
  end

  def aumentar_limite_checklist!(custo_moedas=10)
    return false if moedas_constancia < custo_moedas 

    trasaction do 
      update!(moedas_constancia: moedas_constancia - custo_moedas)
      increment!(:checklist_limit)
    end
    true
  end

  def aumentar_limite_challenge!(custo_moedas=15)
    return false if moedas_constancia < custo_moedas

    trasaction do 
      update!(moedas_constancia: moedas_constancia - custo_moedas)
      increment(:challenge_limit)
    end
    true
  end

  def inicializar_checklist_do_dia
    hoje = dia_atual
    templates_ativos = checklist_templates.ativos.order(:posicao)

    templates_ativos.each do |template| 
      checklist_completions.find_or_create_by!(
        day: hoje,
        checklist_template: template
      )
    end
  end

  def checklist_hoje
    inicializar_checklist_do_dia
    dia_atual.checklist_completions.includes(:checklist_template).order('checklist_templates.posicao')
  end
end
