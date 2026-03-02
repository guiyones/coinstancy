class CreateChecklistCompletions < ActiveRecord::Migration[8.1]
  def change
    create_table :checklist_completions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :day, null: false, foreign_key: true
      t.references :checklist_template, null: false, foreign_key: true
      t.boolean :concluido, default: false
      t.datetime :concluido_em

      t.timestamps
    end

    add_index :checklist_completions, [:day_id, :checklist_template_id], unique: true, name: 'index_completions_on_day_and_template'
  end
end
