class ArchivesController < ApplicationController
  before_action :authenticate_user!

  def index
    @catequizandos = Catequizando.discarded.order(discarded_at: :desc)
    @catequistas = Catequista.discarded.order(discarded_at: :desc)
    @turmas = Turma.discarded.order(discarded_at: :desc)
    @eventos = Evento.discarded.order(discarded_at: :desc)
  end

  def restore
    model_type = params[:model_type]
    valid_models = ["Catequizando", "Catequista", "Turma", "Evento"]

    if valid_models.include?(model_type)
      klass = model_type.constantize
      @record = klass.find(params[:id])
      
      if @record.undiscard
        redirect_to archives_path, notice: "#{@record.class.model_name.human} restaurado com sucesso!"
      else
        redirect_to archives_path, alert: "Não foi possível restaurar o registro."
      end
    else
      redirect_to archives_path, alert: "Tipo de registro inválido."
    end
  end
end
