class CreateDays < ActiveRecord::Migration[8.1]
  def change
    create_table :days do |t|
      t.references :user, null: false, foreign_key: true
      t.date :date, null: false
      t.integer :day_coins_earned, default: 0

      t.timestamps
    end

    add_index :days, [:user_id, :date], unique: true
  end
end
