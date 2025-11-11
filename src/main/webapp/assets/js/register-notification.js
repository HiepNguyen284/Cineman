/**
 * Register Member Success Handler
 * Handles success alert and redirect after member registration
 */
window.onload = function () {
  // Get registration result from JSP attributes
  const registerSuccess =
    document.querySelector('meta[name="registerSuccess"]')?.content === "true";

  if (registerSuccess) {
    let message = "Đăng ký thành viên thành công!";

    alert(message);

    // Redirect to customer home after alert
    const contextPath =
      document.querySelector('meta[name="contextPath"]')?.content || "";
    window.location.href = contextPath + "/view/customer/CustomerHomeView.jsp";
  }
};
