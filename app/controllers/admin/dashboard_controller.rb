class Admin::DashboardController < ApplicationController
  before_action :require_admin!

  def index
    # System Stats
    @stats = {
      total_catequizandos: Catequizando.count,
      active_catequizandos: Catequizando.kept.count,
      discarded_catequizandos: Catequizando.discarded.count,
      total_catequistas: Catequista.count,
      active_catequistas: Catequista.kept.count,
      discarded_catequistas: Catequista.discarded.count,
      total_turmas: Turma.count,
      active_turmas: Turma.kept.count,
      discarded_turmas: Turma.discarded.count,
      total_eventos: Evento.count,
      active_eventos: Evento.kept.count,
      discarded_eventos: Evento.discarded.count,
      total_coordenadores: User.where(admin: false).count,
      total_administradores: User.where(admin: true).count,
      storage_size: ActiveStorage::Blob.sum(:byte_size)
    }

    # Environment details
    @env_info = {
      rails_version: Rails.version,
      ruby_version: RUBY_VERSION,
      environment: Rails.env,
      database_adapter: ActiveRecord::Base.connection_db_config.adapter,
      cache_store: Rails.cache.class.name
    }

    # Dynamic activity feed from records
    logs = []
    
    Catequizando.order(updated_at: :desc).limit(10).each do |c|
      action = c.discarded? ? "arquivado (soft delete)" : (c.created_at == c.updated_at ? "cadastrado" : "atualizado")
      logs << {
        time: c.updated_at,
        type: "Catequizando",
        badge_color: "bg-blue-500/10 text-blue-400 border-blue-500/20",
        desc: "Catequizando '#{c.nome_completo}' foi #{action}."
      }
    end

    Catequista.order(updated_at: :desc).limit(10).each do |c|
      action = c.discarded? ? "arquivado (soft delete)" : (c.created_at == c.updated_at ? "cadastrado" : "atualizado")
      logs << {
        time: c.updated_at,
        type: "Catequista",
        badge_color: "bg-emerald-500/10 text-emerald-400 border-emerald-500/20",
        desc: "Catequista '#{c.nome_completo}' foi #{action}."
      }
    end

    Turma.order(updated_at: :desc).limit(10).each do |t|
      action = t.discarded? ? "arquivada (soft delete)" : (t.created_at == t.updated_at ? "cadastrada" : "atualizada")
      logs << {
        time: t.updated_at,
        type: "Turma",
        badge_color: "bg-purple-500/10 text-purple-400 border-purple-500/20",
        desc: "Turma '#{t.nome}' foi #{action}."
      }
    end

    Evento.order(updated_at: :desc).limit(10).each do |e|
      action = e.discarded? ? "cancelado/arquivado" : (e.created_at == e.updated_at ? "criado" : "atualizado")
      logs << {
        time: e.updated_at,
        type: "Evento",
        badge_color: "bg-yellow-500/10 text-yellow-400 border-yellow-500/20",
        desc: "Evento '#{e.titulo}' foi #{action}."
      }
    end

    # Sort logs and take the last 20 actions
    @system_logs = logs.sort_by { |l| l[:time] }.reverse.take(20)
  end

  def clear_cache
    Rails.cache.clear
    redirect_to admin_root_path, notice: "Cache do sistema limpo com sucesso!"
  end

  def purge_discarded
    purged_catequizandos = Catequizando.discarded.destroy_all.size
    purged_catequistas = Catequista.discarded.destroy_all.size
    purged_turmas = Turma.discarded.destroy_all.size
    purged_eventos = Evento.discarded.destroy_all.size
    total = purged_catequizandos + purged_catequistas + purged_turmas + purged_eventos

    redirect_to admin_root_path, notice: "Limpeza de banco concluída! #{total} registros arquivados foram removidos permanentemente."
  end
end
