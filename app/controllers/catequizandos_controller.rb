class CatequizandosController < ApplicationController
  before_action :set_catequizando, only: %i[ show edit update discard destroy documentos ]
  before_action :set_turmas, only: %i[ new edit create update ]

  def index
    @catequizandos = Catequizando.kept.order(:nome_completo)
  end

  def show
  end

  def new
    @catequizando = Catequizando.new
    2.times { @catequizando.responsaveis.build }
  end

  def edit
    if @catequizando.responsaveis.empty?
      @catequizando.responsaveis.build
    end
  end

  def create
    @catequizando = Catequizando.new(catequizando_params.except(:turma_id))

    if @catequizando.save
      if catequizando_params[:turma_id].present?
        Matricula.create!(
          catequizando: @catequizando,
          turma_id: catequizando_params[:turma_id],
          status: "ativo"
        )
      end
      redirect_to catequizandos_path, notice: "Catequizando cadastrado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @catequizando.update(catequizando_params.except(:turma_id))
      if catequizando_params[:turma_id].present?
        turma_id = catequizando_params[:turma_id].to_i
        active_matricula = @catequizando.matriculas.find_by(status: "ativo")

        if active_matricula
          if active_matricula.turma_id != turma_id
            # Move to the new class
            active_matricula.update!(status: "concluido") # or destroy
            Matricula.create!(catequizando: @catequizando, turma_id: turma_id, status: "ativo")
          end
        else
          Matricula.create!(catequizando: @catequizando, turma_id: turma_id, status: "ativo")
        end
      else
        # If blank, deactivate active matricula if exists
        @catequizando.matriculas.where(status: "ativo").update_all(status: "desistente")
      end
      redirect_to catequizando_path(@catequizando), notice: "Catequizando atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def documentos
  end

  def discard
    @catequizando.discard
    # Also discard their associated responsibles if they aren't tied to other active students
    @catequizando.responsaveis.each do |resp|
      if resp.catequizandos.kept.empty?
        resp.discard
      end
    end
    redirect_to catequizandos_path, notice: "Catequizando arquivado com sucesso."
  end

  def destroy
    discard
  end

  private
    def set_catequizando
      @catequizando = Catequizando.kept.find(params[:id])
    end

    def set_turmas
      @turmas = Turma.kept.order(:nome)
    end

    def catequizando_params
      params.require(:catequizando).permit(
        :nome_completo, :data_nascimento, :identidade, :cpf, :condicoes_especiais,
        :batismo, :eucaristia, :crisma, :foto_perfil, :turma_id,
        documentos_pessoais: [], certificados_sacramentos: [],
        responsaveis_attributes: [:id, :nome_completo, :telefone, :parentesco, :cpf, :_destroy]
      )
    end
end
