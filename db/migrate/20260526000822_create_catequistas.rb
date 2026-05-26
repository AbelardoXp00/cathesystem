class CreateCatequistas < ActiveRecord::Migration[8.1]
  def change
    create_table :catequistas do |t|
      t.string :nome_completo
      t.string :telefone
      t.string :email
      t.boolean :ativo, default: true, null: false
      t.datetime :discarded_at

      t.timestamps
    end
    add_index :catequistas, :discarded_at
  end
end
