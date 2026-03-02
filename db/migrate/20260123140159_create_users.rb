class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      t.string :password_digest
      t.string :photo_url 
      t.integer :moedas_constancia, default: 15
      t.integer :checklist_limit, default: 4
      t.integer :challange_limit, default: 3

      t.timestamps
    end

    add_index :users, :email, unique: true
  end
end
