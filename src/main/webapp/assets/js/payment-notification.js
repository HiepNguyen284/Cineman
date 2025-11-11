/**
 * Payment Success Handler
 * Handles success alert and redirect after payment completion
 */
window.onload = function () {
  // Get payment result from JSP attributes
  const paymentSuccess =
    document.querySelector('meta[name="paymentSuccess"]')?.content === "true";
  const invoiceId = document.querySelector('meta[name="invoiceId"]')?.content;
  const ticketCount = document.querySelector(
    'meta[name="ticketCount"]'
  )?.content;
  const totalAmount = document.querySelector(
    'meta[name="totalAmount"]'
  )?.content;

  if (paymentSuccess) {
    let message = "Thanh toán thành công!";

    if (invoiceId) {
      message += "\n\nMã hóa đơn: #" + invoiceId;
      if (ticketCount) {
        message += "\nSố vé: " + ticketCount + " vé";
      }
      if (totalAmount) {
        message += "\nTổng tiền: " + totalAmount + "₫";
      }
    }

    alert(message);

    // Redirect to sales home after alert
    const contextPath =
      document.querySelector('meta[name="contextPath"]')?.content || "";
    window.location.href = contextPath + "/view/sales/SalesHomeView.jsp";
  }
};
