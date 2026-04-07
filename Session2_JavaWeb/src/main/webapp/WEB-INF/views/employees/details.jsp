<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Chi tiết nhân viên</title>
</head>
<body>

<%@ include file="/WEB-INF/views/common/header.jsp" %>

<h3>Chi tiết nhân viên</h3>

<p><strong>Mã NV:</strong> <c:out value="${employee.code}" /></p>
<p><strong>Họ tên:</strong> <c:out value="${employee.fullName}" /></p>
<p><strong>Phòng ban:</strong> <c:out value="${employee.department}" /></p>

<p>
  <strong>Lương:</strong>
  <c:choose>
    <c:when test="${sessionScope.role == 'hr_manager'}">
      <fmt:formatNumber value="${employee.salary}" type="number" groupingUsed="true" /> VNĐ
    </c:when>
    <c:otherwise>
      ***
    </c:otherwise>
  </c:choose>
</p>

<p>
  <strong>Ngày vào làm:</strong>
  <fmt:formatDate value="${employee.joinDate}" pattern="dd/MM/yyyy" />
</p>

<p><strong>Trạng thái:</strong> <c:out value="${employee.status}" /></p>

<p>
  <a href="<c:url value='/employees' />">Quay lại</a>
</p>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>

</body>
</html>