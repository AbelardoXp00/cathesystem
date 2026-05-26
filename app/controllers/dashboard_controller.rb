class DashboardController < ApplicationController
  def index
    @total_catequizandos = Catequizando.kept.count
    @total_turmas = Turma.kept.count
    @catequizandos_especiais = Catequizando.kept.where.not(condicoes_especiais: [nil, ""])
    @proximos_eventos = Evento.kept.where("data_inicio >= ?", Time.current).order(:data_inicio)
  end
end
