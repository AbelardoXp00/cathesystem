class CatequistasController < ApplicationController
  before_action :set_catequista, only: %i[ show edit update discard destroy ]

  def index
    @catequistas = Catequista.kept.order(:nome_completo)
  end

  def show
  end

  def new
    @catequista = Catequista.new
  end

  def edit
  end

  def create
    @catequista = Catequista.new(catequista_params)

    if @catequista.save
      redirect_to catequistas_path, notice: "Catequista cadastrado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @catequista.update(catequista_params)
      redirect_to catequistas_path, notice: "Catequista atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def discard
    @catequista.discard
    redirect_to catequistas_path, notice: "Catequista desativado com sucesso (arquivado)."
  end

  def destroy
    # We map destroy to discard to ensure no records are lost
    discard
  end

  private
    def set_catequista
      @catequista = Catequista.kept.find(params[:id])
    end

    def catequista_params
      params.require(:catequista).permit(:nome_completo, :telefone, :email, :ativo)
    end
end
