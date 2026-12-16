import "@hotwired/turbo-rails"

function calculate(stay) {
  const price = Number(stay.querySelector("option:checked")?.dataset.price)
  const nights = (Date.parse(stay.querySelector(".departure").value) -
                  Date.parse(stay.querySelector(".arrival").value)) / 86400000
  stay.querySelector("output").textContent = price && nights > 0 ?
    "Ночей: " + nights + " · Итого: " + (price * nights).toLocaleString("ru-RU", {style:"currency", currency:"RUB"}) : ""
}
document.addEventListener("change", event => {
  const stay = event.target.closest(".stay")
  if (stay) calculate(stay)
})
document.addEventListener("turbo:load", () => {
  document.querySelectorAll(".stay").forEach(stay => {
    calculate(stay)
    if (window.jQuery?.fn.datepicker) {
      jQuery(stay).find("input").attr("type","text").datepicker({
        dateFormat: "yy-mm-dd", firstDay: 1, onSelect: () => calculate(stay)
      })
    }
  })
})
document.addEventListener("turbo:before-cache", () => {
  if (window.jQuery?.fn.datepicker) jQuery(".hasDatepicker").datepicker("destroy")
})
