class ChecklistCompletion < ApplicationRecord
  belongs_to :user
  belongs_to :day
  belongs_to :checklist_template

  validates :checklist_template_id, uniqueness: {
    scope: :day_id,
    message: "ja foi registrado hoje"
  }

  before_update :atualizar_moedas, if: :concluido_changed?

  delegate :titulo, :moedas_ganhas, to: :checklist_template

  def marcar_concluido!
    update(concluido: true, concluido_em: Time.current)
  end

  def desmarcar!
    if concluido?
      User.transaction do
        user.decrement!(:moedas_constancia, moedas_ganhas)
        day.decrement!(:day_coins_earned, moedas_ganhas)
      end
    end
    update(concluido: false, concluido_em: nil)
  end

  private 

  def atualizar_moedas
    return unless concluido?

    User.transaction do
      user.increment!(:moedas_constancia, moedas_ganhas)
      day.increment!(:day_coins_earned, moedas_ganhas)
    end
  end
end
