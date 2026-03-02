class CreateDiaries < ActiveRecord::Migration[8.1]
  def change
    create_table :diaries do |t|
      t.references :user, null: false, foreign_key: true
      t.references :day, null: false, foreign_key: true
      t.text :text

      t.timestamps
    end

    add_index :diaries, [:user_id, :day_id], unique: true
  end
end
