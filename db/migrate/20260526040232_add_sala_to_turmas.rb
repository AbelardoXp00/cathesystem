class AddSalaToTurmas < ActiveRecord::Migration[8.1]
  def change
    add_column :turmas, :sala, :string
  end
end
