import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    delay: { type: Number, default: 300 }
  }

  connect() {
    this.timeoutId = null
  }

  disconnect() {
    this.clearTimeout()
  }

  queue() {
    this.clearTimeout()
    this.timeoutId = setTimeout(() => {
      this.submit()
    }, this.delayValue)
  }

  submit() {
    const formData = new FormData(this.element)

    fetch(this.element.action, {
      method: this.element.method,
      body: formData,
      credentials: "same-origin",
      headers: {
        Accept: "text/html, application/xhtml+xml"
      }
    })
  }

  clearTimeout() {
    if (this.timeoutId) {
      clearTimeout(this.timeoutId)
      this.timeoutId = null
    }
  }
}