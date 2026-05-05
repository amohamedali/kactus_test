# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

### Invoice 1
s_invoice = Invoice.find_or_create_by!(name: "Small Invoice")

InvoiceItem.find_or_create_by!(invoice: s_invoice, name: "Welcoming", price: 23, tva: 0.20, quantity: 1)
InvoiceItem.find_or_create_by!(invoice: s_invoice, name: "Dinner", price: 13, tva: 0.20, quantity: 20)
InvoiceItem.find_or_create_by!(invoice: s_invoice, name: "Show", price: 59, tva: 0.20, quantity: 1)
InvoiceItem.find_or_create_by!(invoice: s_invoice, name: "Farewell", price: 23, tva: 0.20, quantity: 1)


### Invoice 2
b_invoice = Invoice.find_or_create_by!(name: "Bigger Invoice")

InvoiceItem.find_or_create_by!(invoice: b_invoice, name: "Welcoming", price: 23, tva: 0.20, quantity: 1)
InvoiceItem.find_or_create_by!(invoice: b_invoice, name: "Dinner", price: 13, tva: 0.20, quantity: 20)
InvoiceItem.find_or_create_by!(invoice: b_invoice, name: "Boat Trip", price: 77, tva: 0.20, quantity: 20)
InvoiceItem.find_or_create_by!(invoice: b_invoice, name: "Show", price: 59, tva: 0.20, quantity: 1)
InvoiceItem.find_or_create_by!(invoice: b_invoice, name: "Fireworks", price: 130, tva: 0.20, quantity: 1)
InvoiceItem.find_or_create_by!(invoice: b_invoice, name: "Farewell", price: 23, tva: 0.20, quantity: 1)


### Invoice 3
v_invoice = Invoice.find_or_create_by!(name: "Validated Invoice")

InvoiceItem.find_or_create_by!(invoice: s_invoice, name: "Welcoming", price: 23, tva: 0.20, quantity: 1)
InvoiceItem.find_or_create_by!(invoice: s_invoice, name: "Dinner", price: 13, tva: 0.20, quantity: 20)
InvoiceItem.find_or_create_by!(invoice: s_invoice, name: "Fireworks", price: 130, tva: 0.20, quantity: 1)
InvoiceItem.find_or_create_by!(invoice: s_invoice, name: "Farewell", price: 23, tva: 0.20, quantity: 1)

v_invoice.validate_invoice!
