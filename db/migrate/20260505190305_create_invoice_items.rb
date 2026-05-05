class CreateInvoiceItems < ActiveRecord::Migration[8.1]
  def change
    create_table :invoice_items do |t|
      t.string :name
      t.integer :quantity
      t.float :price
      t.float :tva
      t.integer :invoice_id

      t.timestamps
    end
  end
end
