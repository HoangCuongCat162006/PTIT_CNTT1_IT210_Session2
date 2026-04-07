<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div style="background:#f2f2f2; padding:15px; margin-bottom:20px;">
  <h2>Mini Portal Nhân sự</h2>

  <div style="margin-top:10px;">
    <a href="<c:url value='/employees' />">Danh sách nhân viên</a>

    <c:if test="${sessionScope.role == 'hr_manager'}">
      | <span>Quyền: Quản lý nhân sự</span>
    </c:if>

    <c:if test="${sessionScope.role == 'hr_staff'}">
      | <span>Quyền: Nhân viên HR</span>
    </c:if>
  </div>

  <div style="margin-top:10px;">
    Xin chào,
    <strong><c:out value="${sessionScope.loggedUser}" /></strong>
    | <a href="<c:url value='/logout' />">Đăng xuất</a>
  </div>
</div>