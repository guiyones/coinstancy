class Day < ApplicationRecord
  belongs_to :user
  has_many :checklist_completions, dependent: :destroy
  has_one :diary, dependent: :destroy

  validates :date, presence: true, uniqueness: {scope: :user_id}
  validates :day_coins_earned, numericality: {greater_than_or_equal_to: 0}

  def hoje?
    date == Date.today
  end
  
  def total_checklists
    checklist_completions.count
  end

  def checklists_concluidos
    checklist_completions.where(concluido: true).count
  end

  def progresso_atual
    return 0 if total_checklists.zero?
    (checklists_concluidos.to_f / total_checklists * 100).round
  end
end
