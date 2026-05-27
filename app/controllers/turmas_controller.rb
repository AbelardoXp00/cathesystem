class TurmasController < ApplicationController
  before_action :set_turma, only: %i[ show edit update discard destroy ]
  before_action :set_catequistas, only: %i[ new edit create update ]

  def index
    @turmas = Turma.kept.order(:nome)
  end

  def show
    @matriculas = @turma.matriculas.joins(:catequizando).merge(Catequizando.kept)
  end

  def new
    @turma = Turma.new
  end

  def edit
  end

  def create
    @turma = Turma.new(turma_params)

    if @turma.save
      redirect_to turmas_path, notice: "Turma criada com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @turma.update(turma_params)
      redirect_to turmas_path, notice: "Turma atualizada com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def discard
    @turma.discard
    redirect_to turmas_path, notice: "Turma arquivada com sucesso."
  end

  def destroy
    discard
  end

  private
    def set_turma
      @turma = Turma.kept.find(params[:id])
    end

    def set_catequistas
      @catequistas = Catequista.kept.where(ativo: true).order(:nome_completo)
    end

    def turma_params
      params.require(:turma).permit(:nome, :horario, :ano_letivo, :catequista_id, :sala)
    end
end
