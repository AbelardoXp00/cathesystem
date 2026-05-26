class Catequista < ApplicationRecord
  include Discard::Model

  has_many :turmas, dependent: :nullify

  validates :nome_completo, presence: true
end
