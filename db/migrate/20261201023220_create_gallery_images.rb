class CreateGalleryImages < ActiveRecord::Migration[8.1]
  def change
    create_table :gallery_images do |t|
      t.string :title
      t.text :description
      t.integer :display_order, default: 0
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
