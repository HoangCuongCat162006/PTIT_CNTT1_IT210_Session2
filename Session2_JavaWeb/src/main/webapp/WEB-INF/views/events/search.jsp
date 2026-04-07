<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Kết quả tìm kiếm sự kiện</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            border: 1px solid #999;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }

        .free {
            color: green;
            font-weight: bold;
        }

        .sold-out {
            color: red;
            font-weight: bold;
        }

        .low {
            color: orange;
            font-weight: bold;
        }

        .enough {
            color: green;
            font-weight: bold;
        }

        .disabled {
            color: gray;
            text-decoration: none;
            pointer-events: none;
            cursor: not-allowed;
        }
    </style>
</head>
<body>

<h2>
    Kết quả tìm kiếm cho: <c:out value="${keyword}" />
</h2>

<p>
    Tìm thấy ${fn:length(events)} sự kiện
</p>

<c:if test="${empty events}">
    <p>Không tìm thấy sự kiện nào phù hợp.</p>
</c:if>

<c:if test="${not empty events}">
    <table>
        <tr>
            <th>STT</th>
            <th>Tên sự kiện</th>
            <th>Ngày tổ chức</th>
            <th>Giá vé</th>
            <th>Vé còn lại</th>
            <th>Thao tác</th>
        </tr>

        <c:forEach var="event" items="${events}" varStatus="status">
            <tr>
                <td>${status.count}</td>

                <td>
                    <c:out value="${event.name}" />
                </td>

                <td>
                    <c:out value="${event.date}" />
                </td>

                <td>
                    <c:choose>
                        <c:when test="${event.price == 0}">
                            <span class="free">MIỄN PHÍ</span>
                        </c:when>
                        <c:otherwise>
                            <fmt:formatNumber value="${event.price}" type="number" groupingUsed="true" />
                        </c:otherwise>
                    </c:choose>
                </td>

                <td>
                    <c:choose>
                        <c:when test="${event.remainingTickets == 0}">
                            <span class="sold-out">HẾT VÉ</span>
                        </c:when>
                        <c:when test="${event.remainingTickets < 10}">
                            <span class="low">Sắp hết (còn ${event.remainingTickets} vé)</span>
                        </c:when>
                        <c:otherwise>
                            <span class="enough">${event.remainingTickets}</span>
                        </c:otherwise>
                    </c:choose>
                </td>

                <td>
                    <c:url var="bookUrl" value="/events/${event.id}/book" />
                    <c:choose>
                        <c:when test="${event.remainingTickets == 0}">
                            <span class="disabled">Đặt vé</span>
                        </c:when>
                        <c:otherwise>
                            <a href="${bookUrl}">Đặt vé</a>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>
</c:if>

<hr>

<c:if test="${not empty events}">
    <p>
        Sự kiện đầu tiên: ${fn:toUpperCase(events[0].name)}
    </p>
</c:if>

<p>
    Số ký tự của từ khóa tìm kiếm: ${fn:length(keyword)} ký tự
</p>

</body>
</html>