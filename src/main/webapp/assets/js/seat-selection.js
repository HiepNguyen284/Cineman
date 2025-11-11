document.addEventListener("DOMContentLoaded", function () {
  let selectedSeats = [];
  const nextBtn = document.getElementById("nextBtn");
  const seats = document.querySelectorAll(".seat:not(.sold)");

  seats.forEach((seat) => {
    seat.addEventListener("click", function () {
      if (
        this.classList.contains("sold") ||
        this.dataset.seatStatus === "SOLD"
      ) {
        return;
      }

      const seatId = this.dataset.seatId;
      const seatRow = this.dataset.seatRow;
      const seatNumber = this.dataset.seatNumber;
      const seatType = this.dataset.seatType;

      if (this.classList.contains("selected")) {
        this.classList.remove("selected");
        selectedSeats = selectedSeats.filter((seat) => seat.id !== seatId);
      } else {
        this.classList.add("selected");
        selectedSeats.push({
          id: seatId,
          row: seatRow,
          number: seatNumber,
          type: seatType,
          display: seatRow + seatNumber,
        });
      }

      updateSummary();
      updateNextButton();
    });
  });

  function updateSummary() {
    const selectedSeatIds = selectedSeats.map((seat) => seat.id).join(",");

    let selectedSeatsInput = document.getElementById("selectedSeats");
    if (!selectedSeatsInput) {
      selectedSeatsInput = document.createElement("input");
      selectedSeatsInput.type = "hidden";
      selectedSeatsInput.id = "selectedSeats";
      selectedSeatsInput.name = "selectedSeats";
      document.querySelector(".info-card").appendChild(selectedSeatsInput);
    }
    selectedSeatsInput.value = selectedSeatIds;

    // Lưu thông tin ghế vào sessionStorage để sử dụng trong trang payment
    sessionStorage.setItem("selectedSeatsInfo", JSON.stringify(selectedSeats));

    updateSelectedSeatsDisplay();
  }

  function updateSelectedSeatsDisplay() {
    let selectedSeatsDisplay = document.getElementById("selectedSeatsDisplay");
    if (!selectedSeatsDisplay) {
      selectedSeatsDisplay = document.createElement("div");
      selectedSeatsDisplay.id = "selectedSeatsDisplay";
      selectedSeatsDisplay.className = "summary-item";

      const lastSummaryItem =
        document.querySelector(".selection-summary").lastElementChild;
      lastSummaryItem.parentNode.insertBefore(
        selectedSeatsDisplay,
        lastSummaryItem.nextSibling
      );
    }

    if (selectedSeats.length > 0) {
      const basePrice =
        parseFloat(document.getElementById("ticketPrice").value) || 0;
      let totalPrice = 0;
      let seatDetails = [];

      selectedSeats.forEach((seat) => {
        let seatPrice = basePrice;
        let seatTypeText = "";

        switch (seat.type) {
          case "VIP":
            seatPrice = basePrice * 1.5;
            seatTypeText = " (VIP)";
            break;
          case "COUPLE":
            seatPrice = basePrice * 2;
            seatTypeText = " (Đôi)";
            break;
          default:
            seatTypeText = " (Thường)";
            break;
        }

        totalPrice += seatPrice;
        seatDetails.push(
          `${seat.display}${seatTypeText}: ${seatPrice.toLocaleString(
            "vi-VN"
          )}₫`
        );
      });

      selectedSeatsDisplay.innerHTML = `
        <div style="background: #e7f3ff; border: 1px solid #007bff; border-radius: 4px; padding: 10px; margin: 10px 0;">
          <p style="margin: 0; color: #0056b3; font-weight: 500;">Ghế đã chọn:</p>
          ${seatDetails
            .map(
              (detail) =>
                `<p style="margin: 5px 0 0 0; font-size: 13px;">${detail}</p>`
            )
            .join("")}
          <hr style="margin: 8px 0; border: none; border-top: 1px solid #007bff;">
          <p style="margin: 0; font-weight: bold; color: #0056b3;">Tổng tiền: ${totalPrice.toLocaleString(
            "vi-VN"
          )}₫</p>
        </div>
      `;
      selectedSeatsDisplay.style.display = "block";
    } else {
      selectedSeatsDisplay.style.display = "none";
    }
  }

  function updateNextButton() {
    if (selectedSeats.length > 0) {
      nextBtn.disabled = false;
      nextBtn.textContent = `Tiếp Theo (${selectedSeats.length} ghế) →`;
    } else {
      nextBtn.disabled = true;
      nextBtn.textContent = "Tiếp Theo →";
    }
  }

  updateNextButton();
});
