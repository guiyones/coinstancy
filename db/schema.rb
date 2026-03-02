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

ActiveRecord::Schema[8.1].define(version: 2026_01_23_165012) do
  create_table "challenges", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "data_fim", null: false
    t.date "data_inicio", null: false
    t.text "descricao"
    t.integer "moedas_acumuladas", default: 0
    t.integer "moedas_totais", default: 0
    t.string "status", default: "ativo"
    t.string "titulo", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_challenges_on_user_id"
  end

  create_table "checklist_completions", force: :cascade do |t|
    t.integer "checklist_template_id", null: false
    t.boolean "concluido", default: false
    t.datetime "concluido_em"
    t.datetime "created_at", null: false
    t.integer "day_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["checklist_template_id"], name: "index_checklist_completions_on_checklist_template_id"
    t.index ["day_id", "checklist_template_id"], name: "index_completions_on_day_and_template", unique: true
    t.index ["day_id"], name: "index_checklist_completions_on_day_id"
    t.index ["user_id"], name: "index_checklist_completions_on_user_id"
  end

  create_table "checklist_templates", force: :cascade do |t|
    t.boolean "ativo", default: true
    t.datetime "created_at", null: false
    t.integer "moedas_ganhas", default: 1
    t.integer "posicao", default: 0
    t.string "titulo", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id", "posicao"], name: "index_checklist_templates_on_user_id_and_posicao"
    t.index ["user_id"], name: "index_checklist_templates_on_user_id"
  end

  create_table "days", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date", null: false
    t.integer "day_coins_earned", default: 0
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id", "date"], name: "index_days_on_user_id_and_date", unique: true
    t.index ["user_id"], name: "index_days_on_user_id"
  end

  create_table "diaries", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "day_id", null: false
    t.text "text"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["day_id"], name: "index_diaries_on_day_id"
    t.index ["user_id", "day_id"], name: "index_diaries_on_user_id_and_day_id", unique: true
    t.index ["user_id"], name: "index_diaries_on_user_id"
  end

  create_table "routines", force: :cascade do |t|
    t.time "begin_time", null: false
    t.datetime "created_at", null: false
    t.string "description"
    t.time "end_time"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_routines_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.integer "challange_limit", default: 3
    t.integer "checklist_limit", default: 4
    t.datetime "created_at", null: false
    t.string "email"
    t.integer "moedas_constancia", default: 15
    t.string "name"
    t.string "password_digest"
    t.string "photo_url"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "challenges", "users"
  add_foreign_key "checklist_completions", "checklist_templates"
  add_foreign_key "checklist_completions", "days"
  add_foreign_key "checklist_completions", "users"
  add_foreign_key "checklist_templates", "users"
  add_foreign_key "days", "users"
  add_foreign_key "diaries", "days"
  add_foreign_key "diaries", "users"
  add_foreign_key "routines", "users"
end
