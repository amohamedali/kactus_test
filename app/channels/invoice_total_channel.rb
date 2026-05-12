class InvoiceTotalChannel < ApplicationCable::Channel
  def subscribed
    stream_from "invoice_total_#{params[:invoice_id]}"
  end
end
