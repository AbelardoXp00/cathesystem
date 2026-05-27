# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_26_041059) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "catequistas", force: :cascade do |t|
    t.boolean "ativo", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "discarded_at"
    t.string "email"
    t.string "nome_completo"
    t.string "telefone"
    t.datetime "updated_at", null: false
    t.index ["discarded_at"], name: "index_catequistas_on_discarded_at"
  end

  create_table "catequizandos", force: :cascade do |t|
    t.boolean "batismo", default: false, null: false
    t.text "condicoes_especiais"
    t.string "cpf"
    t.datetime "created_at", null: false
    t.boolean "crisma", default: false, null: false
    t.date "data_nascimento"
    t.datetime "discarded_at"
    t.boolean "eucaristia", default: false, null: false
    t.string "identidade"
    t.string "nome_completo"
    t.datetime "updated_at", null: false
    t.index ["discarded_at"], name: "index_catequizandos_on_discarded_at"
  end

  create_table "catequizandos_responsaveis", id: false, force: :cascade do |t|
    t.bigint "catequizando_id", null: false
    t.bigint "responsavel_id", null: false
    t.index ["catequizando_id", "responsavel_id"], name: "index_catequizandos_responsaveis_on_ids"
    t.index ["responsavel_id", "catequizando_id"], name: "index_responsaveis_catequizandos_on_ids"
  end

  create_table "eventos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "data_fim"
    t.datetime "data_inicio"
    t.text "descricao"
    t.datetime "discarded_at"
    t.string "local"
    t.string "titulo"
    t.datetime "updated_at", null: false
    t.index ["discarded_at"], name: "index_eventos_on_discarded_at"
  end

  create_table "matriculas", force: :cascade do |t|
    t.bigint "catequizando_id", null: false
    t.datetime "created_at", null: false
    t.string "status", default: "ativo", null: false
    t.bigint "turma_id", null: false
    t.datetime "updated_at", null: false
    t.index ["catequizando_id"], name: "index_matriculas_on_catequizando_id"
    t.index ["turma_id"], name: "index_matriculas_on_turma_id"
  end

  create_table "responsaveis", force: :cascade do |t|
    t.string "cpf"
    t.datetime "created_at", null: false
    t.datetime "discarded_at"
    t.string "nome_completo"
    t.string "parentesco"
    t.string "telefone"
    t.datetime "updated_at", null: false
    t.index ["discarded_at"], name: "index_responsaveis_on_discarded_at"
  end

  create_table "turmas", force: :cascade do |t|
    t.integer "ano_letivo"
    t.bigint "catequista_id"
    t.datetime "created_at", null: false
    t.datetime "discarded_at"
    t.string "horario"
    t.string "nome"
    t.string "sala"
    t.datetime "updated_at", null: false
    t.index ["catequista_id"], name: "index_turmas_on_catequista_id"
    t.index ["discarded_at"], name: "index_turmas_on_discarded_at"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "nome", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "matriculas", "catequizandos"
  add_foreign_key "matriculas", "turmas"
  add_foreign_key "turmas", "catequistas"
end
