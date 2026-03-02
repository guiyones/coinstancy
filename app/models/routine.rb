class Routine < ApplicationRecord
  belongs_to :user

  validates :title, presence: true
  validates :begin_time, presence: true

  scope :ordenadas, -> { order(:begin_time) }

  def horario_formatado
    begin_time.strftime('%H:%M')
  end
end
