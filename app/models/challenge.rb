class Challenge < ApplicationRecord
  belongs_to :user

  validates :titulo, presence: true
  validates :data_inicio, :data_fim, presence: true
  validates :status,  inclusion: { in: %w[ativo pausado concluido]}
  validate :data_fim_depois_de_inicio
  validate :limite_challenges_atvos, on: :create

  scope :ativos, -> { where(status: 'ativo') }
  scope :concluidos, -> { where(status: 'concluido') }

  after_create :cobrar_custo_criacao

  def dias_totais
    (data_fim - data_inicio).to_i + 1
  end

  def dias_corridos
    return 0 if Date.today < data_inicio
    return dias_totais if Date.today > data_fim
    (Date.today - data_inicio).to_i + 1
  end

  def progresso_percentual
    return 0 if moedas_totais.zero?
    (moedas_acumuladas.to_f / moedas_totais * 100).round
  end

  def concluir!
    return false unless pode_conclui?

    trasaction do
      user.increment!(:moedas_constancia, moedas_totais)
      update!(status: 'concluido')
    end
  end

  def pausar!
    transaction do
      if resgatar_moedas
        user.increment!(:moedas_constancia, accumulated_coins)
      else
        update!(moedas_acumuladas: 0)
      end
      update!(status: 'pausado')
    end
  end

  def data_fim_depois_de_inicio
    if data_fim.present? && data_inicio.present? && data_fim < data_inicio
      errors.add(:data_fim, "deve ser posterior à data de inicio")
    end
  end

  def limite_challenges_atvos
    if user.challenges.ativos.count >= user.challange_limit
      errors.add(:base, "Limite de desafios ativos atingido (#{user.challange_limit})")
    end
  end

  def usuario_pode_pagar
    custo = user.custo_novo_challenge
    if user.moedas_constancia < custo
      errors.add(:base,  "Moedas insuficientes. Necessario: #{custo}, disponivel: #{user.moedas_constancia}")
    end
  end

  def cobrar_custo_criacao
    custo = user.custo_novo_challenge
    return if custo.zero?

    user.decrement!(:moedas_constancia, custo)
  end

  def pode_concluir?
    status == 'ativo' && accumulated_coins >= total_coins
  end
end
