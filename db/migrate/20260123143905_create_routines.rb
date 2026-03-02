class CreateRoutines < ActiveRecord::Migration[8.1]
  def change
    create_table :routines do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.time :begin_time, null: false
      
      t.time :end_time
      t.string :description

      t.timestamps
    end
  end
end
