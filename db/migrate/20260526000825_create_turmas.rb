class CreateTurmas < ActiveRecord::Migration[8.1]
  def change
    create_table :turmas do |t|
      t.string :nome
      t.string :horario
      t.integer :ano_letivo
      t.references :catequista, null: true, foreign_key: true
      t.datetime :discarded_at

      t.timestamps
    end
    add_index :turmas, :discarded_at
  end
end
