<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Đăng ký - CineMan</title>
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/register.css"
    />
  </head>
  <body>
    <div class="container">
      <h2>Đăng ký tài khoản</h2>
      <form action="../register" method="post">
        <input type="text" name="username" placeholder="Tên đăng nhập" required />
        <input type="password" name="password" placeholder="Mật khẩu" required />
        <input type="submit" value="Đăng ký" />
      </form>
      <div class="msg">${error}${message}</div>
      <div class="footer-links">
        <a href="${pageContext.request.contextPath}/view/LoginView.jsp">Quay lại đăng nhập</a>
      </div>
    </div>
  </body>
</html>
