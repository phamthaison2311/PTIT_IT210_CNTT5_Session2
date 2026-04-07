<%--
  Created by IntelliJ IDEA.
  User: shank
  Date: 07/04/2026
  Time: 5:00 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <title>Hệ thống quản lý đơn hàng</title>
    <style>
        table { width: 100%; border-collapse: collapse; margin: 20px 0; font-family: Arial, sans-serif; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #f4f4f4; }
        .footer { background: #eee; padding: 15px; margin-top: 20px; border-radius: 4px; }
        header { border-bottom: 2px solid #007bff; padding-bottom: 10px; }
    </style>
</head>
<body>

<header>
    <h2>Xin chào, <c:out value="${sessionScope.loggedUser}" />!</h2>
    <p>Vai trò: <strong><c:out value="${sessionScope.role}" /></strong></p>
    <a href="<c:url value='/logout'/>">Đăng xuất</a>
</header>

<table>
    <thead>
    <tr>
        <th>Mã đơn</th>
        <th>Sản phẩm</th>
        <th>Tổng tiền</th>
        <th>Ngày đặt</th>
    </tr>
    </thead>
    <tbody>
    <%-- orderList được lấy từ requestScope (mặc định) --%>
    <c:forEach var="order" items="${orderList}">
        <tr>
            <td>${order.id}</td>
            <td><c:out value="${order.productName}" /></td>
            <td>
                    <%-- SỬA LỖI: Dùng totalAmount thay vì price --%>
                <fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="VND"/>
            </td>
            <td>
                <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<div class="footer">
    <p>Tổng lượt xem đơn hàng toàn hệ thống: <strong>${applicationScope.totalViewCount}</strong></p>
</div>

</body>
</html>
