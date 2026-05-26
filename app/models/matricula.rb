class Matricula < ApplicationRecord
  belongs_to :catequizando
  belongs_to :turma

  validates :status, presence: true, inclusion: { in: %w[ativo concluido desistente] }
end
