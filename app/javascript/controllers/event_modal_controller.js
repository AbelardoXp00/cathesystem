import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "modal", "calendarDays", "monthTitle", 
    "dataInicio", "dataFim", "timeInicio", "timeFim"
  ]

  initialize() {
    this.currentDate = new Date()
    this.selectedDate = new Date()
    this.months = [
      "Janeiro", "Fevereiro", "Março", "Abril", "Maio", "Junho",
      "Julho", "Agosto", "Setembro", "Outubro", "Novembro", "Dezembro"
    ]
  }

  connect() {
    this.renderCalendar()
    this.updateFormDates()
  }

  open(event) {
    if (event) event.preventDefault()
    this.modalTarget.classList.remove("hidden")
    this.modalTarget.classList.add("flex")
    this.selectedDate = new Date()
    this.currentDate = new Date()
    this.updateFormDates()
    this.renderCalendar()
  }

  close(event) {
    if (event) event.preventDefault()
    this.modalTarget.classList.add("hidden")
    this.modalTarget.classList.remove("flex")
  }

  prevMonth(event) {
    if (event) event.preventDefault()
    this.currentDate.setMonth(this.currentDate.getMonth() - 1)
    this.renderCalendar()
  }

  nextMonth(event) {
    if (event) event.preventDefault()
    this.currentDate.setMonth(this.currentDate.getMonth() + 1)
    this.renderCalendar()
  }

  selectDate(event) {
    const day = parseInt(event.currentTarget.dataset.day)
    const year = this.currentDate.getFullYear()
    const month = this.currentDate.getMonth()
    
    this.selectedDate = new Date(year, month, day)
    this.updateFormDates()
    this.renderCalendar()
  }

  updateFormDates() {
    const year = this.selectedDate.getFullYear()
    const month = String(this.selectedDate.getMonth() + 1).padStart(2, '0')
    const day = String(this.selectedDate.getDate()).padStart(2, '0')
    
    const formattedDate = `${year}-${month}-${day}`
    
    // Set data_inicio value (datetime-local format: YYYY-MM-DDTHH:MM)
    const startHour = this.timeInicioTarget.value || "09:00"
    const endHour = this.timeFimTarget.value || "10:00"
    
    this.dataInicioTarget.value = `${formattedDate}T${startHour}`
    this.dataFimTarget.value = `${formattedDate}T${endHour}`
  }

  timeChanged() {
    this.updateFormDates()
  }

  renderCalendar() {
    const year = this.currentDate.getFullYear()
    const month = this.currentDate.getMonth()

    this.monthTitleTarget.textContent = `${this.months[month]} de ${year}`

    const firstDayIndex = new Date(year, month, 1).getDay()
    const totalDays = new Date(year, month + 1, 0).getDate()
    
    this.calendarDaysTarget.innerHTML = ""

    // Add empty space for alignment before the 1st of the month
    for (let i = 0; i < firstDayIndex; i++) {
      const emptyDiv = document.createElement("div")
      emptyDiv.className = "h-8"
      this.calendarDaysTarget.appendChild(emptyDiv)
    }

    // Add day buttons
    for (let day = 1; day <= totalDays; day++) {
      const button = document.createElement("button")
      button.type = "button"
      button.textContent = day
      button.dataset.action = "click->event-modal#selectDate"
      button.dataset.day = day
      
      const isToday = 
        day === new Date().getDate() && 
        month === new Date().getMonth() && 
        year === new Date().getFullYear()

      const isSelected = 
        day === this.selectedDate.getDate() && 
        month === this.selectedDate.getMonth() && 
        year === this.selectedDate.getFullYear()

      let classes = "h-8 w-8 rounded-full flex items-center justify-center text-xs font-semibold transition cursor-pointer "
      
      if (isSelected) {
        classes += "bg-yellow-500 text-slate-950 shadow-lg shadow-yellow-500/20"
      } else if (isToday) {
        classes += "border border-yellow-500/50 text-yellow-500 hover:bg-slate-800"
      } else {
        classes += "text-slate-300 hover:bg-slate-900"
      }

      button.className = classes
      this.calendarDaysTarget.appendChild(button)
    }
  }
}
