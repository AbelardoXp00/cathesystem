class CreateJoinTableCatequizandoResponsavel < ActiveRecord::Migration[8.1]
  def change
    create_join_table :catequizandos, :responsaveis do |t|
      t.index [:catequizando_id, :responsavel_id], name: 'index_catequizandos_responsaveis_on_ids'
      t.index [:responsavel_id, :catequizando_id], name: 'index_responsaveis_catequizandos_on_ids'
    end
  end
end
