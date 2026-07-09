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

ActiveRecord::Schema[8.1].define(version: 2026_07_08_095153) do
  create_table "action_items", force: :cascade do |t|
    t.integer "assigned_to_id"
    t.integer "category_id"
    t.datetime "created_at", null: false
    t.integer "created_by_id", null: false
    t.text "description"
    t.date "due_date"
    t.integer "priority", default: 1, null: false
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["assigned_to_id"], name: "index_action_items_on_assigned_to_id"
    t.index ["category_id"], name: "index_action_items_on_category_id"
    t.index ["created_by_id"], name: "index_action_items_on_created_by_id"
    t.index ["status"], name: "index_action_items_on_status"
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.integer "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.integer "record_id", null: false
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
    t.integer "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "answers", force: :cascade do |t|
    t.integer "answered_by_id", null: false
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.integer "question_id", null: false
    t.datetime "updated_at", null: false
    t.index ["answered_by_id"], name: "index_answers_on_answered_by_id"
    t.index ["question_id"], name: "index_answers_on_question_id"
  end

  create_table "budget_lines", force: :cascade do |t|
    t.integer "category_id"
    t.datetime "created_at", null: false
    t.integer "exercice", null: false
    t.string "label", null: false
    t.integer "line_type", default: 0, null: false
    t.decimal "montant_prevu", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "montant_reel", precision: 10, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_budget_lines_on_category_id"
    t.index ["exercice"], name: "index_budget_lines_on_exercice"
  end

  create_table "categories", force: :cascade do |t|
    t.string "color", default: "#d97b3f"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_categories_on_name", unique: true
  end

  create_table "deadlines", force: :cascade do |t|
    t.integer "category_id"
    t.datetime "created_at", null: false
    t.integer "created_by_id", null: false
    t.date "date", null: false
    t.integer "deadline_type", default: 4, null: false
    t.text "description"
    t.integer "document_id"
    t.boolean "recurring", default: false, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_deadlines_on_category_id"
    t.index ["created_by_id"], name: "index_deadlines_on_created_by_id"
    t.index ["date"], name: "index_deadlines_on_date"
    t.index ["document_id"], name: "index_deadlines_on_document_id"
  end

  create_table "documents", force: :cascade do |t|
    t.integer "action_item_id"
    t.integer "category_id"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "uploaded_by_id", null: false
    t.index ["action_item_id"], name: "index_documents_on_action_item_id"
    t.index ["category_id"], name: "index_documents_on_category_id"
    t.index ["uploaded_by_id"], name: "index_documents_on_uploaded_by_id"
  end

  create_table "questions", force: :cascade do |t|
    t.integer "asked_by_id", null: false
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["asked_by_id"], name: "index_questions_on_asked_by_id"
    t.index ["status"], name: "index_questions_on_status"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "lot_number"
    t.string "name", null: false
    t.string "password_digest", null: false
    t.string "phone"
    t.integer "role", default: 1, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  create_table "vote_casts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.integer "vote_id", null: false
    t.integer "vote_option_id", null: false
    t.index ["user_id"], name: "index_vote_casts_on_user_id"
    t.index ["vote_id", "user_id"], name: "index_vote_casts_on_vote_id_and_user_id", unique: true
    t.index ["vote_id"], name: "index_vote_casts_on_vote_id"
    t.index ["vote_option_id"], name: "index_vote_casts_on_vote_option_id"
  end

  create_table "vote_options", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "label", null: false
    t.datetime "updated_at", null: false
    t.integer "vote_id", null: false
    t.index ["vote_id"], name: "index_vote_options_on_vote_id"
  end

  create_table "votes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "created_by_id", null: false
    t.datetime "deadline_at"
    t.text "description"
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_votes_on_created_by_id"
  end

  add_foreign_key "action_items", "categories"
  add_foreign_key "action_items", "users", column: "assigned_to_id"
  add_foreign_key "action_items", "users", column: "created_by_id"
  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "answers", "questions"
  add_foreign_key "answers", "users", column: "answered_by_id"
  add_foreign_key "budget_lines", "categories"
  add_foreign_key "deadlines", "categories"
  add_foreign_key "deadlines", "documents"
  add_foreign_key "deadlines", "users", column: "created_by_id"
  add_foreign_key "documents", "action_items"
  add_foreign_key "documents", "categories"
  add_foreign_key "documents", "users", column: "uploaded_by_id"
  add_foreign_key "questions", "users", column: "asked_by_id"
  add_foreign_key "vote_casts", "users"
  add_foreign_key "vote_casts", "vote_options"
  add_foreign_key "vote_casts", "votes"
  add_foreign_key "vote_options", "votes"
  add_foreign_key "votes", "users", column: "created_by_id"
end
