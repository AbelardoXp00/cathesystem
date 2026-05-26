class Catequizando < ApplicationRecord
  include Discard::Model

  has_many :matriculas, dependent: :destroy
  has_many :turmas, through: :matriculas
  has_and_belongs_to_many :responsaveis

  # Active Storage attachments
  has_one_attached :foto_perfil
  has_many_attached :documentos_pessoais
  has_many_attached :certificados_sacramentos

  # Nested forms for Responsaveis
  accepts_nested_attributes_for :responsaveis, allow_destroy: true, reject_if: :all_blank

  # Validations
  validates :nome_completo, presence: true
  validates :data_nascimento, presence: true
end
