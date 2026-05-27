class EventosController < ApplicationController
  before_action :set_evento, only: %i[ show edit update discard destroy ]
  before_action :ensure_evento_not_passed, only: %i[ edit update ]

  def index
    @eventos_futuros = Evento.kept.where("data_inicio >= ?", Time.current).order(:data_inicio)
    @eventos_passados = Evento.kept.where("data_inicio < ?", Time.current).order(data_inicio: :desc)
  end

  def show
  end

  def new
    @evento = Evento.new
  end

  def edit
  end

  def create
    @evento = Evento.new(evento_params)

    if @evento.save
      redirect_to eventos_path, notice: "Evento criado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @evento.update(evento_params)
      redirect_to eventos_path, notice: "Evento atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def discard
    @evento.discard
    redirect_to eventos_path, notice: "Evento cancelado/arquivado com sucesso."
  end

  def destroy
    discard
  end

  private
    def ensure_evento_not_passed
      if @evento.passou?
        redirect_to eventos_path, alert: "Não é possível editar um evento que já passou."
      end
    end

    def set_evento
      @evento = Evento.kept.find(params[:id])
    end

    def evento_params
      params.require(:evento).permit(:titulo, :descricao, :data_inicio, :data_fim, :local)
    end
end
