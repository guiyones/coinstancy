class ChecklistTemplate < ApplicationRecord
  belongs_to :user
  has_many :checklist_completions, dependent: :destroy

  validates :titulo, presence: true
  validate :limite_checklists_por_usuario, on: :create

  scope :ativos, -> { where(ativo: true).order(:posicao) }

  def desativar!
    update(ativo: false)
  end

  def ativar!
    return false unless user.pode_criar_checklist?
    update(ativo: true)
  end

  private

  def limite_checklists_por_usuario
    if user.checklist_templates.ativos.count >= user.checklist_limit 
      errors.add(:base, "Limite de checklists atingido (#{user.checklist_limit})")
    end
  end
end
