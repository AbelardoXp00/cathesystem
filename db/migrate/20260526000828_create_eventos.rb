class CreateEventos < ActiveRecord::Migration[8.1]
  def change
    create_table :eventos do |t|
      t.string :titulo
      t.text :descricao
      t.datetime :data_inicio
      t.datetime :data_fim
      t.string :local
      t.datetime :discarded_at

      t.timestamps
    end
    add_index :eventos, :discarded_at
  end
end
