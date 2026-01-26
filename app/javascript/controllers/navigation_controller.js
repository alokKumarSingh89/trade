import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="navigation"
export default class extends Controller {
  static targets = [ "sidebar" ]

  toggle(){
    this.sidebarTarget.classList.toggle("-translate-x-full")
  }
}
