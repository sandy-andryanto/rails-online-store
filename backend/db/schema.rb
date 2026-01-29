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

ActiveRecord::Schema[8.0].define(version: 2025_07_02_152917) do
  create_table "activities", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "event", null: false
    t.string "subject", null: false
    t.text "description"
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_activities_on_created_at"
    t.index ["event"], name: "index_activities_on_event"
    t.index ["status"], name: "index_activities_on_status"
    t.index ["subject"], name: "index_activities_on_subject"
    t.index ["updated_at"], name: "index_activities_on_updated_at"
    t.index ["user_id"], name: "fk_rails_7e11bb717f"
  end

  create_table "authentications", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "type_auth", limit: 120, null: false
    t.string "credential", limit: 120, null: false
    t.string "token", limit: 120, null: false
    t.datetime "expired_at", null: false
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_authentications_on_created_at"
    t.index ["credential"], name: "index_authentications_on_credential"
    t.index ["status"], name: "index_authentications_on_status"
    t.index ["token"], name: "index_authentications_on_token"
    t.index ["type_auth"], name: "index_authentications_on_type_auth"
    t.index ["updated_at"], name: "index_authentications_on_updated_at"
    t.index ["user_id"], name: "fk_rails_08833fecbe"
  end

  create_table "brands", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "image"
    t.string "name", null: false
    t.text "description"
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_brands_on_created_at"
    t.index ["image"], name: "index_brands_on_image"
    t.index ["name"], name: "index_brands_on_name"
    t.index ["status"], name: "index_brands_on_status"
    t.index ["updated_at"], name: "index_brands_on_updated_at"
  end

  create_table "categories", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "image"
    t.string "name", null: false
    t.text "description"
    t.integer "displayed", limit: 2, default: 0
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_categories_on_created_at"
    t.index ["displayed"], name: "index_categories_on_displayed"
    t.index ["image"], name: "index_categories_on_image"
    t.index ["name"], name: "index_categories_on_name"
    t.index ["status"], name: "index_categories_on_status"
    t.index ["updated_at"], name: "index_categories_on_updated_at"
  end

  create_table "colours", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "code", null: false
    t.string "name", null: false
    t.text "description"
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_colours_on_code"
    t.index ["created_at"], name: "index_colours_on_created_at"
    t.index ["name"], name: "index_colours_on_name"
    t.index ["status"], name: "index_colours_on_status"
    t.index ["updated_at"], name: "index_colours_on_updated_at"
  end

  create_table "newsletters", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "email", null: false
    t.string "ip_address", limit: 45, null: false
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_newsletters_on_created_at"
    t.index ["email"], name: "index_newsletters_on_email"
    t.index ["ip_address"], name: "index_newsletters_on_ip_address"
    t.index ["status"], name: "index_newsletters_on_status"
    t.index ["updated_at"], name: "index_newsletters_on_updated_at"
  end

  create_table "orders", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "payment_id", null: false
    t.string "invoice_number", limit: 64, null: false
    t.decimal "subtotal", precision: 18, scale: 4, default: "0.0"
    t.integer "total_item", default: 0
    t.decimal "total_discount", precision: 18, scale: 4, default: "0.0"
    t.decimal "total_taxes", precision: 18, scale: 4, default: "0.0"
    t.decimal "total_shipment", precision: 18, scale: 4, default: "0.0"
    t.decimal "total_paid", precision: 18, scale: 4, default: "0.0"
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_orders_on_created_at"
    t.index ["invoice_number"], name: "index_orders_on_invoice_number"
    t.index ["payment_id"], name: "fk_rails_84d308e2db"
    t.index ["status"], name: "index_orders_on_status"
    t.index ["subtotal"], name: "index_orders_on_subtotal"
    t.index ["total_discount"], name: "index_orders_on_total_discount"
    t.index ["total_item"], name: "index_orders_on_total_item"
    t.index ["total_paid"], name: "index_orders_on_total_paid"
    t.index ["total_shipment"], name: "index_orders_on_total_shipment"
    t.index ["total_taxes"], name: "index_orders_on_total_taxes"
    t.index ["updated_at"], name: "index_orders_on_updated_at"
    t.index ["user_id"], name: "fk_rails_f868b47f6a"
  end

  create_table "orders_billings", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "order_id", null: false
    t.string "name", null: false
    t.text "description", size: :long
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_orders_billings_on_created_at"
    t.index ["name"], name: "index_orders_billings_on_name"
    t.index ["order_id"], name: "fk_rails_bbae1d8b84"
    t.index ["status"], name: "index_orders_billings_on_status"
    t.index ["updated_at"], name: "index_orders_billings_on_updated_at"
  end

  create_table "orders_carts", id: false, charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "order_id", null: false
    t.bigint "product_id", null: false
    t.index ["order_id", "product_id"], name: "index_orders_carts_on_order_id_and_product_id", unique: true
    t.index ["product_id", "order_id"], name: "index_orders_carts_on_product_id_and_order_id"
  end

  create_table "orders_details", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "order_id", null: false
    t.bigint "inventory_id", null: false
    t.decimal "price", precision: 18, scale: 4, default: "0.0"
    t.integer "qty", default: 0
    t.decimal "total", precision: 18, scale: 4, default: "0.0"
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_orders_details_on_created_at"
    t.index ["inventory_id"], name: "fk_rails_b1aa578f18"
    t.index ["order_id"], name: "fk_rails_8ccbe8ba46"
    t.index ["price"], name: "index_orders_details_on_price"
    t.index ["qty"], name: "index_orders_details_on_qty"
    t.index ["status"], name: "index_orders_details_on_status"
    t.index ["updated_at"], name: "index_orders_details_on_updated_at"
  end

  create_table "payments", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "image"
    t.string "name", null: false
    t.text "description"
    t.integer "displayed", limit: 2, default: 0
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_payments_on_created_at"
    t.index ["displayed"], name: "index_payments_on_displayed"
    t.index ["image"], name: "index_payments_on_image"
    t.index ["name"], name: "index_payments_on_name"
    t.index ["status"], name: "index_payments_on_status"
    t.index ["updated_at"], name: "index_payments_on_updated_at"
  end

  create_table "products", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "brand_id", null: false
    t.string "image"
    t.string "sku", limit: 64, null: false
    t.string "name", null: false
    t.decimal "price", precision: 18, scale: 4, default: "0.0"
    t.integer "total_order", default: 0
    t.integer "total_rating", default: 0
    t.text "details", size: :long
    t.text "description", size: :long
    t.integer "status", limit: 2, default: 0
    t.datetime "published_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["brand_id"], name: "fk_rails_f3b4d49caa"
    t.index ["created_at"], name: "index_products_on_created_at"
    t.index ["image"], name: "index_products_on_image"
    t.index ["name"], name: "index_products_on_name"
    t.index ["price"], name: "index_products_on_price"
    t.index ["published_at"], name: "index_products_on_published_at"
    t.index ["sku"], name: "index_products_on_sku"
    t.index ["status"], name: "index_products_on_status"
    t.index ["total_order"], name: "index_products_on_total_order"
    t.index ["total_rating"], name: "index_products_on_total_rating"
    t.index ["updated_at"], name: "index_products_on_updated_at"
  end

  create_table "products_categories", id: false, charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "category_id", null: false
    t.index ["category_id", "product_id"], name: "index_products_categories_on_category_id_and_product_id"
    t.index ["product_id", "category_id"], name: "index_products_categories_on_product_id_and_category_id", unique: true
  end

  create_table "products_images", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.string "path"
    t.integer "sort", default: 0
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_products_images_on_created_at"
    t.index ["product_id"], name: "fk_rails_6049f99e80"
    t.index ["sort"], name: "index_products_images_on_sort"
    t.index ["status"], name: "index_products_images_on_status"
    t.index ["updated_at"], name: "index_products_images_on_updated_at"
  end

  create_table "products_inventories", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "colour_id", null: false
    t.bigint "size_id", null: false
    t.integer "stock", default: 0
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["colour_id"], name: "fk_rails_19c46b12a3"
    t.index ["created_at"], name: "index_products_inventories_on_created_at"
    t.index ["product_id"], name: "fk_rails_9ee1b3adca"
    t.index ["size_id"], name: "fk_rails_7bdb16a617"
    t.index ["status"], name: "index_products_inventories_on_status"
    t.index ["stock"], name: "index_products_inventories_on_stock"
    t.index ["updated_at"], name: "index_products_inventories_on_updated_at"
  end

  create_table "products_reviewers", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "user_id", null: false
    t.integer "rating", default: 0
    t.text "review", size: :long
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_products_reviewers_on_created_at"
    t.index ["product_id"], name: "fk_rails_494b94cef5"
    t.index ["rating"], name: "index_products_reviewers_on_rating"
    t.index ["status"], name: "index_products_reviewers_on_status"
    t.index ["updated_at"], name: "index_products_reviewers_on_updated_at"
    t.index ["user_id"], name: "fk_rails_9e4c13de27"
  end

  create_table "products_whishlists", id: false, charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "user_id", null: false
    t.index ["product_id", "user_id"], name: "index_products_whishlists_on_product_id_and_user_id", unique: true
    t.index ["user_id", "product_id"], name: "index_products_whishlists_on_user_id_and_product_id"
  end

  create_table "settings", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "key_name", null: false
    t.text "key_value", size: :long
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_settings_on_created_at"
    t.index ["key_name"], name: "index_settings_on_key_name"
    t.index ["status"], name: "index_settings_on_status"
    t.index ["updated_at"], name: "index_settings_on_updated_at"
  end

  create_table "sizes", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_sizes_on_created_at"
    t.index ["name"], name: "index_sizes_on_name"
    t.index ["status"], name: "index_sizes_on_status"
    t.index ["updated_at"], name: "index_sizes_on_updated_at"
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "email", limit: 191, null: false
    t.string "phone", limit: 20
    t.string "password_digest"
    t.string "image", limit: 191
    t.string "first_name", limit: 64
    t.string "last_name", limit: 191
    t.string "gender", limit: 2
    t.string "country", limit: 191
    t.string "city", limit: 191
    t.string "zip_code", limit: 191
    t.text "address"
    t.integer "status", limit: 2, default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["city"], name: "index_users_on_city"
    t.index ["country"], name: "index_users_on_country"
    t.index ["created_at"], name: "index_users_on_created_at"
    t.index ["email"], name: "index_users_on_email"
    t.index ["first_name"], name: "index_users_on_first_name"
    t.index ["gender"], name: "index_users_on_gender"
    t.index ["image"], name: "index_users_on_image"
    t.index ["last_name"], name: "index_users_on_last_name"
    t.index ["password_digest"], name: "index_users_on_password_digest"
    t.index ["phone"], name: "index_users_on_phone"
    t.index ["status"], name: "index_users_on_status"
    t.index ["updated_at"], name: "index_users_on_updated_at"
    t.index ["zip_code"], name: "index_users_on_zip_code"
  end

  add_foreign_key "activities", "users"
  add_foreign_key "authentications", "users"
  add_foreign_key "orders", "payments"
  add_foreign_key "orders", "users"
  add_foreign_key "orders_billings", "orders"
  add_foreign_key "orders_carts", "orders"
  add_foreign_key "orders_carts", "products"
  add_foreign_key "orders_details", "orders"
  add_foreign_key "orders_details", "products_inventories", column: "inventory_id"
  add_foreign_key "products", "brands"
  add_foreign_key "products_categories", "categories"
  add_foreign_key "products_categories", "products"
  add_foreign_key "products_images", "products"
  add_foreign_key "products_inventories", "colours"
  add_foreign_key "products_inventories", "products"
  add_foreign_key "products_inventories", "sizes"
  add_foreign_key "products_reviewers", "products"
  add_foreign_key "products_reviewers", "users"
  add_foreign_key "products_whishlists", "products"
  add_foreign_key "products_whishlists", "users"
end
