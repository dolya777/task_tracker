class CreateActiveStorageTables < ActiveRecord::Migration[8.1]
  def change
    # Use Rails' standard Active Storage tables structure
    create_table :active_storage_blobs, id: :bigserial, if_not_exists: true do |t|
      t.string   :key,          null: false
      t.string   :filename,     null: false
      t.string   :content_type
      t.text     :metadata
      t.string   :service_name, null: false
      t.bigint   :byte_size,    null: false
      t.string   :checksum
      t.datetime :created_at,   null: false
    end

    create_table :active_storage_attachments, id: :bigserial, if_not_exists: true do |t|
      t.string     :name,     null: false
      t.references :record,   null: false, polymorphic: true, index: false
      t.references :blob,     null: false, type: :bigint

      t.datetime :created_at, null: false
    end

    create_table :active_storage_variant_records, id: :bigserial, if_not_exists: true do |t|
      t.belongs_to :blob, null: false, type: :bigint, index: false
      t.string :variation_digest, null: false

      t.index %i[ blob_id variation_digest ], name: "index_active_storage_variant_records_uniqueness", unique: true
    end

    add_index :active_storage_blobs, :key, unique: true, if_not_exists: true
    add_index :active_storage_attachments, %i[ record_type record_id name blob_id ], name: "index_active_storage_attachments_uniqueness", unique: true, if_not_exists: true
  end
end


