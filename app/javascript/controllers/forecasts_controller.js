import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "zip", "output" ]

  fetch() {
    this.outputTarget.textContent =
      `Hello, ${this.zipTarget.value}!`
  }
}
