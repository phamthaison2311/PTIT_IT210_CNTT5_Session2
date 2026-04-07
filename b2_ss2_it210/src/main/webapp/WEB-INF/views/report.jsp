<%--
  Created by IntelliJ IDEA.
  User: shank
  Date: 07/04/2026
  Time: 4:27 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <%-- JSP Comment: Tiêu đề trang báo cáo --%>
    <title>Báo cáo điểm</title>
</head>
<body>

<%-- Sử dụng EL để in tiêu đề --%>
<h1>${reportTitle}</h1>

<table border="1">
    <thead>
    <tr>
        <th>STT</th>
        <th>Họ tên</th>
        <th>Điểm</th>
        <th>Xếp loại</th>
    </tr>
    </thead>
    <tbody>
    <%-- Dùng c:forEach thay thế vòng lặp for Java --%>
    <c:forEach var="sv" items="${studentList}" varStatus="status">
        <tr>
            <td>${status.count}</td>
            <td>
                    <%-- Dùng c:out để chống tấn công XSS --%>
                <c:out value="${sv.fullName}" />
            </td>
            <td>
                    <%-- Dùng EL để lấy điểm --%>
                    ${sv.score}
            </td>
            <td>
                    <%-- Dùng c:choose thay thế cấu trúc if-else --%>
                <c:choose>
                    <c:when test="${sv.score >= 90}">Xuất sắc</c:when>
                    <c:when test="${sv.score >= 80}">Giỏi</c:when>
                    <c:when test="${sv.score >= 70}">Khá</c:when>
                    <c:when test="${sv.score >= 60}">Trung bình khá</c:when>
                    <c:when test="${sv.score >= 50}">Trung bình</c:when>
                    <c:otherwise>Yếu</c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>