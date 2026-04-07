<%--
  Created by IntelliJ IDEA.
  User: shank
  Date: 07/04/2026
  Time: 5:02 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Đăng nhập hệ thống</title>
    <style>
        body { font-family: Arial, sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; background-color: #f0f2f5; }
        .login-container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 350px; }
        .login-container h2 { text-align: center; color: #1c1e21; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; }
        .form-group input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        .btn-login { width: 100%; padding: 10px; background-color: #007bff; border: none; color: white; border-radius: 4px; cursor: pointer; font-size: 16px; }
        .btn-login:hover { background-color: #0056b3; }
        .error-msg { color: #d93025; background-color: #f8d7da; padding: 10px; border-radius: 4px; margin-bottom: 15px; font-size: 14px; text-align: center; }
    </style>
</head>
<body>

<div class="login-container">
    <h2>Hệ thống Order</h2>

    <%-- Hiển thị thông báo lỗi nếu có (Dùng JSTL <c:if>) --%>
    <c:if test="${not empty errorMessage}">
        <div class="error-msg">
            <c:out value="${errorMessage}" />
        </div>
    </c:if>

    <form action="<c:url value='/login' />" method="post">
        <div class="form-group">
            <label for="username">Tên đăng nhập:</label>
            <input type="text" id="username" name="username" required placeholder="admin hoặc staff">
        </div>

        <div class="form-group">
            <label for="password">Mật khẩu:</label>
            <input type="password" id="password" name="password" required placeholder="admin123 hoặc staff123">
        </div>

        <button type="submit" class="btn-login">Đăng nhập</button>
    </form>

    <div style="margin-top: 15px; font-size: 12px; color: #666; text-align: center;">
        <p>Gợi ý: admin/admin123 hoặc staff/staff123</p>
    </div>
</div>

</body>
</html>
