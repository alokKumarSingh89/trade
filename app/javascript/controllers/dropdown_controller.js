import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu"]

  // Toggles the 'hidden' class on the menu target
  toggle(event) {
    event.preventDefault()
    this.menuTarget.classList.toggle("hidden")
  }

  // Closes the dropdown if clicking outside the controller element
  hide(event) {
    if (this.element.contains(event.target)) return

    this.menuTarget.classList.add("hidden")
  }

  // Connect is called when the controller is initialized
  connect() {
    // Add global click listener to handle closing when clicking away
    window.addEventListener('click', this.hide.bind(this))
  }

  disconnect() {
    // Clean up listener to prevent memory leaks
    window.removeEventListener('click', this.hide.bind(this))
  }
}