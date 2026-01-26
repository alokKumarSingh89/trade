import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
    static targets = [ "fields"];

    connect() {
        this.toggle();
    }

     toggle(){
        console.log("Toggling broker fields");
        const selectedBroker = this.element.querySelector('select').value;
        this.fieldsTargets.forEach((el) => {
            if (el.dataset.broker === selectedBroker) {
                el.classList.remove("hidden")
                // Enable inputs so they are sent with the form
                el.querySelectorAll("input").forEach(i => i.disabled = false)
            } else {
                el.classList.add("hidden")
                // Disable inputs so hidden broker fields aren't submitted
                el.querySelectorAll("input").forEach(i => i.disabled = true)
            }
        });
     }   
}