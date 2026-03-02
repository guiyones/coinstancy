class CreateChallenges < ActiveRecord::Migration[8.1]
  def change
    create_table :challenges do |t|
      t.references :user, null: false, foreign_key: true
      t.string :titulo, null: false
      t.text :descricao
      t.date :data_inicio, null: false
      t.date :data_fim, null: false
      t.integer :moedas_totais, default: 0
      t.integer :moedas_acumuladas, default: 0
      t.string :status, default: 'ativo' # ativo, pausado, concluido
      
      t.timestamps
    end
  end
end
