import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="create-path"
export default class extends Controller {
  static targets = [ "startAddress", "endAddress" ]

  connect() {
    console.log(this.startAddressTarget.value);
    
  }

  async createPath(event) {
    event.preventDefault();

    const start = this.startAddressTarget.value
    const end = this.endAddressTarget.value

    const csrfToken = document.querySelector('meta[name="csrf-token"]').content

    try {
      const response = await fetch("/paths", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "X-CSRF-Token": csrfToken
        },
        body: JSON.stringify({
          path: {
            start_address: start,
            end_address: end
          }
        })
      })

      const data = await response.json()

      if (!response.ok) {
        throw new Error(data.errors?.join(", ") || "Erreur lors de la création de l'itinéraire")
      }

      window.location.href = data.redirect_url

    } catch (error) {
      console.error(error)
    }
  }
}

// async createPath() {
//   const response = await fetch("/paths", {
//     method: "POST",
//     headers: {
//       "Content-Type": "application/json",
//       "Accept": "application/json",
//       "X-CSRF-Token": this.csrfToken
//     },
//     body: JSON.stringify({
//       start_address: this.start_address;
//       end_address: this.end_address;
//     })
//   });

//   const data = await response.json();

//   if (!response.ok) {
//     throw new Error(data.errors?.join(", ") || "Erreur lors de l'ajout du favori");
//   }

//   window.location.href = data.redirect_url;
// }
