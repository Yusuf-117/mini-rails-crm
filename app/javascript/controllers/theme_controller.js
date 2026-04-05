import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    const saved = localStorage.getItem("theme")

    if (saved === "dark") {
      document.documentElement.classList.add("dark")
    }
  }

  toggle() {
    const root = document.documentElement
    root.classList.toggle("dark")

    localStorage.setItem(
      "theme",
      root.classList.contains("dark") ? "dark" : "light"
    )
  }
}