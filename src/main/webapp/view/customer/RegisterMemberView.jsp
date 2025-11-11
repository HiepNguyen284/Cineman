<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> <%@ taglib uri="http://java.sun.com/jsp/jstl/core"
prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Đăng Ký Thành Viên - Cineman</title>

    <!-- Meta tags for JavaScript -->
    <meta name="contextPath" content="${pageContext.request.contextPath}" />
    <c:if test="${registerSuccess}">
      <meta name="registerSuccess" content="true" />
    </c:if>

    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/common.css"
    />
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/register-member.css"
    />
  </head>
  <body>
    <div class="container">
      <div class="register-container">
        <div class="register-card">
          <div class="register-header">
            <h1>Đăng Ký Thành Viên</h1>
            <p>Tham gia cùng chúng tôi để nhận những ưu đãi đặc biệt</p>
          </div>

          <form
            id="registerMemberForm"
            action="${pageContext.request.contextPath}/UserServlet"
            method="post"
          >
            <input type="hidden" name="action" value="registerMember" />
            <input type="hidden" name="id" value="${sessionScope.user.id}" />

            <div class="form-group">
              <label for="fullname">Họ và tên</label>
              <input
                type="text"
                id="fullname"
                name="fullname"
                placeholder="Nhập họ và tên đầy đủ"
                required
              />
            </div>

            <div class="form-group">
              <label for="email">Email</label>
              <input
                type="email"
                id="email"
                name="email"
                placeholder="abc@email.com"
                required
              />
            </div>

            <div class="form-group">
              <label for="phone">Số điện thoại</label>
              <input
                type="tel"
                id="phone"
                name="phone"
                placeholder="Nhập số điện thoại"
                pattern="[0-9]{10,11}"
                required
              />
            </div>

            <div class="form-group">
              <label for="birthDate">Ngày sinh</label>
              <input type="date" id="birthDate" name="birthDate" />
            </div>

            <div class="form-group">
              <label for="address">Địa chỉ</label>
              <textarea
                id="address"
                name="address"
                rows="3"
                placeholder="Nhập địa chỉ của bạn"
              ></textarea>
            </div>

            <div class="form-actions">
              <button type="submit" class="btn btn-primary">
                <span class="btn-text">Đăng Ký Thành Viên</span>
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <script src="${pageContext.request.contextPath}/assets/js/register-notification.js"></script>
  </body>
</html>
