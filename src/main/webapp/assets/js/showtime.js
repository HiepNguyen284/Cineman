function selectScheduleScreening(card) {
    const scheduleId = card.getAttribute("data-id");
    const screeningDate = card.getAttribute("data-screening_date");
    const startTime = card.getAttribute("data-start_time");
    const endTime = card.getAttribute("data-end_time");
    const ticketPrice = card.getAttribute("data-ticket_price");
    const availableSeats = card.getAttribute("data-available_seats");

    document.getElementById("scheduleId").value = scheduleId;
    document.getElementById("screeningDate").value = screeningDate;
    document.getElementById("startTime").value = startTime;
    document.getElementById("endTime").value = endTime;
    document.getElementById("availableSeats").value = availableSeats;
    document.getElementById("ticketPrice").value = ticketPrice;

    const roomId = card.getAttribute("data-room_id");
    const roomName = card.getAttribute("data-room_name");
    const roomTotalSeats = card.getAttribute("data-room_total_seats");

    document.getElementById("roomId").value = roomId;
    document.getElementById("roomName").value = roomName;
    document.getElementById("roomTotalSeats").value = roomTotalSeats;

    const dateObj = new Date(screeningDate + " " + startTime);

    const day = String(dateObj.getDate()).padStart(2, "0");
    const month = String(dateObj.getMonth() + 1).padStart(2, "0");
    const year = dateObj.getFullYear();
    const hours = String(dateObj.getHours()).padStart(2, "0");
    const minutes = String(dateObj.getMinutes()).padStart(2, "0");

    const formatted = `${hours}:${minutes} ${day}/${month}/${year}`;

    document.getElementById("selectedScheduleScreeningText").innerText = "Lịch chiếu: " + formatted;

    document.getElementById("nextBtn").disabled = false;

    document.querySelectorAll(".schedule-card").forEach(c => c.classList.remove("selected"));
    card.classList.add("selected");
}