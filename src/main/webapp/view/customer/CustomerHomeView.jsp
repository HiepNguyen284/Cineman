<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
              Xin chào, ${sessionScope.user.fullname != null ? sessionScope.user.fullname : 'Khách hàng'}!
            </h3>
            <p>
              Ngày: <%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(new java.util.Date()) %>
            </p>
          </div>
          <button class="logout-btn" onclick="logout()">Đăng xuất</button>
        </div>
      </div>

      <div class="header">
        <h1>CineMan</h1>
        <p>Hệ thống quản lý rạp chiếu phim</p>
      </div>

      <div class="function-grid">
        <a href="${pageContext.request.contextPath}/view/customer/RegisterMemberView.jsp" class="function-card primary" style="text-decoration: none;">
          <div class="function-title">Đăng ký thành viên</div>
          <div class="function-description">
            Đăng ký thành viên để nhận nhiều ưu đãi.
          </div>
        </a>
      </div>
    </div>
  </body>
</html>
