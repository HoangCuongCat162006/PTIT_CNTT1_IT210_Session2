<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
  <title>Đăng nhập</title>
</head>
<body>
<h2>Đăng nhập hệ thống</h2>

<c:if test="${not empty errorMessage}">
  <p style="color:red;">
    <c:out value="${errorMessage}" />
  </p>
</c:if>

<form action="${pageContext.request.contextPath}/login" method="post">
  <div>
    <label>Tên đăng nhập:</label>
    <input type="text" name="username" />
  </div>
  <br>
  <div>
    <label>Mật khẩu:</label>
    <input type="password" name="password" />
  </div>
  <br>
  <button type="submit">Đăng nhập</button>
</form>

<p>Tài khoản test:</p>
<p>admin / admin123</p>
<p>staff / staff123</p>
</body>
</html>