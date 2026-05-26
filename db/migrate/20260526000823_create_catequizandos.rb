class CreateCatequizandos < ActiveRecord::Migration[8.1]
  def change
    create_table :catequizandos do |t|
      t.string :nome_completo
      t.date :data_nascimento
      t.string :identidade
      t.string :cpf
      t.text :condicoes_especiais
      t.boolean :batismo, default: false, null: false
      t.boolean :eucaristia, default: false, null: false
      t.boolean :crisma, default: false, null: false
      t.datetime :discarded_at

      t.timestamps
    end
    add_index :catequizandos, :discarded_at
  end
end
