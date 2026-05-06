class InvoiceItemsController < ApplicationController

  include ActionView::RecordIdentifier

  before_action :set_invoice
  before_action :set_invoice_item, only: [:update, :destroy]

  # This action is only used as a turbo stream by the Invoice#show action
  def create
    @invoice_item = @invoice.invoice_items.build(invoice_item_params)

    if @invoice_item.save
      render turbo_stream: turbo_stream.append(
        "invoice-items-list",
        partial: "invoice_items/invoice_item",
        locals: { invoice_item: @invoice_item }
      )
    else
      render json: { errors: @invoice_item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @invoice_item.update(invoice_item_params)
      render turbo_stream: turbo_stream.replace(dom_id(@invoice_item),
        partial: "invoice_items/invoice_item",
        locals: { invoice_item: @invoice_item })
    else
      render json: { errors: @invoice_item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @invoice_item.destroy
    render turbo_stream: turbo_stream.remove(dom_id(@invoice_item))
  end

private
  def invoice_item_params
    params.expect(invoice_item: [ :name, :quantity, :price, :tva ])
  end

  def set_invoice
    @invoice = Invoice.find(params[:invoice_id])
  end

  def set_invoice_item
    @invoice_item = @invoice.invoice_items.find(params[:id])
  end

end
