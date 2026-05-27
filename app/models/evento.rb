class Evento < ApplicationRecord
  include Discard::Model

  validates :titulo, :data_inicio, :data_fim, :local, presence: true
  validate :data_fim_after_data_inicio

  def passou?
    data_inicio < Time.current
  end

  private

  def data_fim_after_data_inicio
     return if data_inicio.blank? || data_fim.blank?

     if data_fim < data_inicio
       errors.add(:data_fim, "deve ser posterior à data de início")
     end
  end
end
