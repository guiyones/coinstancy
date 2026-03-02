class Diary < ApplicationRecord
  belongs_to :user
  belongs_to :day 

  validates :day_id, uniqueness: { scope: :user_id, message: "ja possui diario criado"}
end
