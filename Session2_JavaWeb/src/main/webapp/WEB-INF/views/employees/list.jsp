<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách nhân viên</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            border: 1px solid #999;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }

        .green {
            color: white;
            background-color: green;
            padding: 4px 8px;
            border-radius: 4px;
        }

        .orange {
            color: white;
            background-color: orange;
            padding: 4px 8px;
            border-radius: 4px;
        }

        .blue {
            color: white;
            background-color: blue;
            padding: 4px 8px;
            border-radius: 4px;
        }
    </style>
</head>
<body>

<%@ include file="/WEB-INF/views/common/header.jsp" %>

<h3>Danh sách nhân viên</h3>

<table>
    <tr>
        <th>STT</th>
        <th>Mã NV</th>
        <th>Họ tên</th>
        <th>Phòng ban</th>
        <th>Lương</th>
        <th>Ngày vào làm</th>
        <th>Trạng thái</th>
        <th>Chi tiết</th>
    </tr>

    <c:forEach var="emp" items="${employees}" varStatus="status">
        <tr>
            <td>${status.count}</td>
            <td><c:out value="${emp.code}" /></td>
            <td><c:out value="${emp.fullName}" /></td>
            <td><c:out value="${emp.department}" /></td>
            <td>
                <fmt:formatNumber value="${emp.salary}" type="number" groupingUsed="true" /> VNĐ
            </td>
            <td>
                <fmt:formatDate value="${emp.joinDate}" pattern="dd/MM/yyyy" />
            </td>
            <td>
                <c:choose>
                    <c:when test="${emp.status == 'Đang làm'}">
                        <span class="green"><c:out value="${emp.status}" /></span>
                    </c:when>
                    <c:when test="${emp.status == 'Nghỉ phép'}">
                        <span class="orange"><c:out value="${emp.status}" /></span>
                    </c:when>
                    <c:otherwise>
                        <span class="blue"><c:out value="${emp.status}" /></span>
                    </c:otherwise>
                </c:choose>
            </td>
            <td>
                <a href="<c:url value='/employees/${emp.code}' />">Xem chi tiết</a>
            </td>
        </tr>
    </c:forEach>

    <tr>
        <td colspan="8">
            <strong>
                Tổng lương phòng ban Kỹ thuật:
                <fmt:formatNumber value="${technicalTotalSalary}" type="number" groupingUsed="true" /> VNĐ
            </strong>
        </td>
    </tr>
</table>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>

</body>
</html>