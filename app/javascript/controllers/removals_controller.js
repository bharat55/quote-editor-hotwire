import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="removals"
export default class extends Controller {
  connect() {
    console.log("Connected to element")
  }

  remove() {
    this.element.remove()
  }
}
