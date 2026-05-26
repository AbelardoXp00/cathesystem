class CreateResponsaveis < ActiveRecord::Migration[8.1]
  def change
    create_table :responsaveis do |t|
      t.string :nome_completo
      t.string :telefone
      t.string :parentesco
      t.string :cpf
      t.datetime :discarded_at

      t.timestamps
    end
    add_index :responsaveis, :discarded_at
  end
end
