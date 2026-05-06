json.extract! invoice, :id, :name, :validated, :created_at, :updated_at
json.url invoice_url(invoice, format: :json)
