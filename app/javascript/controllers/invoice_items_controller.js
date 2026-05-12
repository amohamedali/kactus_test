import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="invoice-items"
export default class extends Controller {
  static values = { url: String }

  connect() {
  }

  showNewItemForm() {
    document.getElementById("new-item-row").style.display = ""
    document.getElementById("add-item-row").style.display = "none"
    document.getElementById("new-item-form").querySelector("input[type='text']")?.focus()
  }

  hideNewItemForm() {
    document.getElementById("new-item-row").style.display = "none"
    document.getElementById("add-item-row").style.display = ""
    document.getElementById("new-item-form").reset()
  }

  showNewItemButton() {
    document.getElementById("add-item-row").style.display = ""
  }

  hideNewItemButton() {
    document.getElementById("add-item-row").style.display = "none"
    document.getElementById("new-item-row").style.display = "none"
  }

  showEditItemForm(event) {
    const id = event.currentTarget.dataset.invoiceItemId
    document.getElementById(`invoice_item_${id}`).style.display = "none"
    document.getElementById(`edit_invoice_item_${id}`).style.display = ""
    this.hideNewItemButton()
  }

  hideEditItemForm(event) {
    const id = event.currentTarget.dataset.invoiceItemId
    this.doHideEditItemForm(id)
  }

  // Proxy Method to be able to call it also after Update
  doHideEditItemForm(id) {
    document.getElementById(`invoice_item_${id}`).style.display = ""
    document.getElementById(`edit_invoice_item_${id}`).style.display = "none"
    this.showNewItemButton()
  }

  async create(event) {
    event.preventDefault()

    const form = document.getElementById("new-item-form")
    const response = await fetch(form.action, {
      method: "POST",
      headers: {
        Accept: "text/vnd.turbo-stream.html",
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
      },
      body: new FormData(form)
    })

    if (response.ok) {
      const html = await response.text()
      Turbo.renderStreamMessage(html)
      this.hideNewItemForm()
    }
  }

  async destroy(event) {
    const itemId = event.currentTarget.dataset.invoiceItemId
    const url = `${this.urlValue}/${itemId}`

    const response = await fetch(url, {
      method: "DELETE",
      headers: {
        Accept: "text/vnd.turbo-stream.html",
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
      }
    })

    if (response.ok) {
      const html = await response.text()
      Turbo.renderStreamMessage(html)
    }
  }

  async update(event) {
    event.preventDefault()
    const form = event.target
    const id = event.currentTarget.dataset.invoiceItemId

    const response = await fetch(form.action, {
      method: "PATCH",
      headers: {
        Accept: "text/vnd.turbo-stream.html",
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
      },
      body: new FormData(form)
    })

    if (response.ok) {
      const html = await response.text()
      Turbo.renderStreamMessage(html)
      this.doHideEditItemForm(id)
    }
  }
}
