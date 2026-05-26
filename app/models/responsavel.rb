class Responsavel < ApplicationRecord
  include Discard::Model

  has_and_belongs_to_many :catequizandos

  validates :nome_completo, presence: true
  validates :parentesco, presence: true
end
