import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  drag(event) {
    event.dataTransfer.setData("dealId", event.currentTarget.dataset.id)
  }

  allowDrop(event) {
    event.preventDefault()
  }

  drop(event) {
    event.preventDefault()

    const dealId = event.dataTransfer.getData("dealId")
    const stage = event.currentTarget.dataset.stage

    fetch(`/deals/${dealId}/move_stage`, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
      },
      body: JSON.stringify({ stage })
    }).then(() => window.location.reload())
  }
}