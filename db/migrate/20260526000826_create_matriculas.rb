class CreateMatriculas < ActiveRecord::Migration[8.1]
  def change
    create_table :matriculas do |t|
      t.references :catequizando, null: false, foreign_key: true
      t.references :turma, null: false, foreign_key: true
      t.string :status, default: 'ativo', null: false

      t.timestamps
    end
  end
end
