import { Controller } from "@hotwired/stimulus"
import consumer from "channels/consumer"

// Connects to data-controller="invoice-total"
export default class extends Controller {
  static values = { invoiceId: Number, validated: Boolean }
  static targets = ["total", "totalTax", "totalWithTax"]

  connect() {
    if (this.validatedValue) return

    this.subscription = consumer.subscriptions.create(
      { channel: "InvoiceTotalChannel", invoice_id: this.invoiceIdValue },
      {
        received: (data) => {
          this.totalTarget.textContent = this.currencyFormat(data.total)
          this.totalTaxTarget.textContent = this.currencyFormat(data.total_tax)
          this.totalWithTaxTarget.textContent = this.currencyFormat(data.total_with_tax)
        }
      }
    )
  }

  currencyFormat(value) {
    return `${value.toFixed(2)}€`
  }

  disconnect() {
    this.subscription?.unsubscribe()
  }
}
