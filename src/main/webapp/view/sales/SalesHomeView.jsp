<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="context-path" content="${pageContext.request.contextPath}" />
    <title>Trang Chủ Nhân Viên - CineMan</title>
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/common.css"
    />
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/sales-home.css"
    />
  </head>
  <body>
    <div class="container">
      <div class="employee-info">
        <div class="employee-header">
          <div class="employee-details">
            <h3>
              Xin chào, ${sessionScope.user.fullname != null ?
              sessionScope.user.fullname : 'Nhân viên'}!
            </h3>
            <p>
              Ngày làm việc: <%= new
              java.text.SimpleDateFormat("dd/MM/yyyy").format(new
              java.util.Date()) %>
            </p>
          </div>
          <button class="logout-btn" onclick="logout()">Đăng xuất</button>
        </div>
      </div>

      <!-- Success message if payment was successful -->
      <c:if test="${param.success == 'true'}">
        <div class="success-message">
          <div class="success-content">
            <h2>✓ Thanh toán thành công!</h2>
            <p>Vé đã được bán thành công. Cảm ơn quý khách!</p>
            <c:if test="${sessionScope.completedInvoice != null}">
              <div class="invoice-summary">
                <p>
                  <strong>Mã hóa đơn:</strong>
                  ${sessionScope.completedInvoice.id}
                </p>
                <p>
                  <strong>Phương thức thanh toán:</strong>
                  ${sessionScope.completedInvoice.paymentMethod}
                </p>
                <p>
                  <strong>Tổng tiền:</strong>
                  <fmt:formatNumber
                    value="${sessionScope.completedInvoice.totalAmount}"
                    type="number"
                    groupingUsed="true"
                  />₫
                </p>
                <c:if test="${sessionScope.completedTickets != null}">
                  <p>
                    <strong>Số vé:</strong>
                    ${sessionScope.completedTickets.size()} vé
                  </p>
                </c:if>
              </div>
            </c:if>
          </div>
        </div>
        <script>
          // Auto clear success message after 5 seconds
          setTimeout(() => {
            const successMsg = document.querySelector(".success-message");
            if (successMsg) {
              successMsg.style.display = "none";
            }
          }, 5000);
        </script>
      </c:if>

      <div class="header">
        <h1>CineMan</h1>
        <p>Hệ thống quản lý rạp chiếu phim</p>
      </div>

      <div class="function-grid">
        <a
          href="${pageContext.request.contextPath}/MovieServlet?action=list"
          class="function-card primary"
          style="text-decoration: none"
        >
          <div class="function-title">Bán Vé Tại Quầy</div>
          <div class="function-description">
            Bán vé cho khách hàng trực tiếp tại quầy.
          </div>
        </a>
      </div>
    </div>

    <script>
      function logout() {
        if (confirm("Bạn có chắc chắn muốn đăng xuất?")) {
          window.location.href =
            "${pageContext.request.contextPath}/UserServlet?action=logout";
        }
      }
    </script>
  </body>
</html>
