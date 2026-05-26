class Turma < ApplicationRecord
  include Discard::Model

  belongs_to :catequista, optional: true
  has_many :matriculas, dependent: :destroy
  has_many :catequizandos, through: :matriculas

  validates :nome, presence: true
  validates :horario, presence: true
  validates :ano_letivo, presence: true, numericality: { only_integer: true }
end
