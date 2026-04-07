<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>
</head>
<body>

<h2>Đăng nhập hệ thống</h2>

<c:if test="${not empty errorMessage}">
    <p style="color:red;">
        <c:out value="${errorMessage}" />
    </p>
</c:if>

<form action="<c:url value='/login' />" method="post">
    <div style="margin-bottom:10px;">
        Username:
        <input type="text" name="username">
    </div>

    <div style="margin-bottom:10px;">
        Password:
        <input type="password" name="password">
    </div>

    <button type="submit">Đăng nhập</button>
</form>

<p>Tài khoản mẫu:</p>
<ul>
    <li>hr_manager / hr123</li>
    <li>hr_staff / staff456</li>
</ul>

</body>
</html>