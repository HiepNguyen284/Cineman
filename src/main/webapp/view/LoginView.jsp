<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Đăng nhập - CineMan</title>
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/login.css"
    />
  </head>
  <body>
    <div class="container">
      <h2>Đăng nhập</h2>
      <form action="${pageContext.request.contextPath}/UserServlet" method="post">
        <input type="hidden" name="action" value="login"  />
        <input type="text" name="username" placeholder="Tên đăng nhập" required />
        <input type="password" name="password" placeholder="Mật khẩu" required />
        <input type="submit" value="Đăng nhập" />
      </form>
      <div class="msg">${error}${message}</div>
      <div class="footer-links">
        <a href="${pageContext.request.contextPath}/view/RegisterView.jsp">Chưa có tài khoản? Đăng ký</a>
      </div>
    </div>
  </body>
</html>
