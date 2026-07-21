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

ActiveRecord::Schema[8.1].define(version: 2026_07_18_140000) do
  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "descripcion"
    t.string "imagen"
    t.string "nombre", null: false
    t.integer "orden", default: 1, null: false
    t.string "pais"
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_categories_on_slug", unique: true
  end

  create_table "home_blocks", force: :cascade do |t|
    t.string "boton"
    t.string "clave", null: false
    t.datetime "created_at", null: false
    t.string "imagen"
    t.integer "orden", default: 0, null: false
    t.json "seleccion"
    t.string "subtitulo"
    t.text "texto"
    t.string "tipo"
    t.string "titulo"
    t.datetime "updated_at", null: false
    t.index ["clave"], name: "index_home_blocks_on_clave", unique: true
  end

  create_table "inquiries", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "destino"
    t.string "email"
    t.string "estado", default: "nuevo", null: false
    t.text "mensaje"
    t.string "nombre"
    t.string "telefono"
    t.datetime "updated_at", null: false
    t.index ["estado"], name: "index_inquiries_on_estado"
  end

  create_table "media", force: :cascade do |t|
    t.string "alt"
    t.datetime "created_at", null: false
    t.integer "h"
    t.string "nombre"
    t.datetime "updated_at", null: false
    t.string "url"
    t.integer "w"
  end

  create_table "site_settings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "direccion"
    t.string "email"
    t.string "facebook"
    t.string "horarios"
    t.string "instagram"
    t.text "legales"
    t.string "telefono"
    t.datetime "updated_at", null: false
    t.string "whatsapp"
  end

  create_table "trips", force: :cascade do |t|
    t.boolean "activo", default: true, null: false
    t.integer "category_id"
    t.datetime "created_at", null: false
    t.integer "cupos"
    t.text "desc_corta"
    t.text "desc_larga"
    t.boolean "desde", default: true, null: false
    t.boolean "destacado", default: false, null: false
    t.string "destino"
    t.integer "dias"
    t.string "estado", default: "borrador", null: false
    t.json "fechas"
    t.json "galeria"
    t.json "incluye"
    t.json "itinerario"
    t.string "moneda", default: "Gs.", null: false
    t.json "no_incluye"
    t.integer "noches"
    t.integer "portada", default: 0, null: false
    t.decimal "precio", precision: 14, scale: 2, default: "0.0"
    t.string "titulo", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_trips_on_category_id"
    t.index ["estado", "activo"], name: "index_trips_on_estado_and_activo"
  end

  add_foreign_key "trips", "categories"
end
