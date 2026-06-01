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
      this.element.requestSubmit()
    }, this.delayValue)
  }

  clearTimeout() {
    if (this.timeoutId) {
      clearTimeout(this.timeoutId)
      this.timeoutId = null
    }
  }
}