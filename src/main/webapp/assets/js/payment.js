// Payment Page JavaScript - Simplified Version (No Customer Info)
document.addEventListener("DOMContentLoaded", function () {
  // Thiết lập event listeners
  setupEventListeners();

  // Thiết lập form submission
  setupFormSubmission();
});

function setupFormSubmission() {
  const form = document.getElementById("paymentForm");

  if (form) {
    // Form submission
    form.addEventListener("submit", function (event) {
      // Hiển thị loading
      showLoading();

      // Cho phép form submit bình thường
      return true;
    });
  }
}

function setupEventListeners() {
  // Payment method selection
  const paymentMethods = document.querySelectorAll(
    'input[name="paymentMethod"]'
  );
  paymentMethods.forEach((method) => {
    method.addEventListener("change", updatePaymentMethod);
  });
}

function updatePaymentMethod() {
  const selectedMethod = document.querySelector(
    'input[name="paymentMethod"]:checked'
  );
  if (selectedMethod) {
    console.log("Selected payment method:", selectedMethod.value);

    // Có thể thêm logic xử lý khác nhau cho từng phương thức thanh toán
    // Ví dụ: hiển thị thông tin thêm cho QR code
    if (selectedMethod.value === "QR") {
      // Hiển thị thông tin QR code nếu cần
    }
  }
}

function showLoading() {
  // Hiển thị loading spinner hoặc disable form
  const submitBtn = document.getElementById("confirmPaymentBtn");
  if (submitBtn) {
    submitBtn.disabled = true;
    submitBtn.textContent = "Đang xử lý...";
  }
}

// Utility function to format currency
function formatCurrency(amount) {
  return amount.toLocaleString("vi-VN") + "₫";
}
