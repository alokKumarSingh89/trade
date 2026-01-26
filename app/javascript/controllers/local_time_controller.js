import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { utc: String }

  connect() {
    const date = new Date(this.utcValue)
    
    // Formats to: 01:30:05 PM (or whatever your local format is)
    this.element.textContent = date.toLocaleTimeString([], {
      hour: '2-digit',
      minute: '2-digit',
      second: '2-digit',
      hour12: true
    })
  }
}