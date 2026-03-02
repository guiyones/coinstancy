class CreateChecklistTemplates < ActiveRecord::Migration[8.1]
  def change
    create_table :checklist_templates do |t|
      t.references :user, null: false,  foreign_key: true
      t.string :titulo, null: false
      t.integer :posicao, default: 0
      t.boolean :ativo, default: true
      t.integer :moedas_ganhas, default: 1

      t.timestamps
    end

    add_index :checklist_templates, [:user_id, :posicao]
  end
end
