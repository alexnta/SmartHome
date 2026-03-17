<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Chỉ Admin mới được phép vào trang sửa user --%>
<c:if test="${empty sessionScope.LOGIN_USER || sessionScope.LOGIN_USER.roleName ne 'Admin'}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sửa Người Dùng - SmartHome OS</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #0f111a;
                --card-dark: #1a1d2e;
                --border: #334155;
                --text-main: #ffffff;
                --text-sub: #94a3b8;
                --primary: #f39c12; /* Màu Amber đặc trưng cho Edit */
                --input-bg: #2d314d;
                --readonly-bg: #161b22;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg-dark);
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                margin: 0;
                color: var(--text-main);
            }

            .form-container {
                background: var(--card-dark);
                padding: 40px;
                border-radius: 20px;
                box-shadow: 0 20px 50px rgba(0,0,0,0.5);
                width: 100%;
                max-width: 450px;
                border: 1px solid var(--border);
                position: relative;
                overflow: hidden;
            }

            /* Thanh trang trí phía trên */
            .form-container::before {
                content: "";
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 5px;
                background: linear-gradient(90deg, var(--primary), #e67e22);
            }

            h2 {
                text-align: center;
                font-weight: 700;
                margin-top: 0;
                margin-bottom: 30px;
                color: var(--primary);
                text-transform: uppercase;
                letter-spacing: 1.5px;
                font-size: 1.3rem;
            }

            .form-group {
                margin-bottom: 20px;
            }

            label {
                display: block;
                font-size: 0.8rem;
                font-weight: 600;
                margin-bottom: 8px;
                color: var(--text-sub);
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            input[type="text"], input[type="email"], select {
                width: 100%;
                padding: 13px 16px;
                background-color: var(--input-bg);
                border: 2px solid transparent;
                border-radius: 10px;
                color: white;
                font-size: 0.95rem;
                box-sizing: border-box;
                transition: all 0.3s ease;
                outline: none;
            }

            /* Trạng thái Readonly (Tên đăng nhập) */
            .readonly-text {
                background-color: var(--readonly-bg) !important;
                color: #586069 !important;
                border: 1px dashed var(--border) !important;
                cursor: not-allowed;
            }

            input:focus, select:focus {
                border-color: var(--primary);
                background-color: #363b5e;
                box-shadow: 0 0 12px rgba(243, 156, 18, 0.2);
            }

            /* Tùy chỉnh Select */
            select {
                appearance: none;
                background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='white'%3e%3cpath d='M7 10l5 5 5-5z'/%3e%3c/svg%3e");
                background-repeat: no-repeat;
                background-position: right 15px center;
                background-size: 18px;
                cursor: pointer;
            }

            .btn-save {
                width: 100%;
                background: linear-gradient(135deg, var(--primary) 0%, #e67e22 100%);
                color: #000;
                padding: 15px;
                border: none;
                border-radius: 10px;
                font-weight: 700;
                cursor: pointer;
                margin-top: 15px;
                font-size: 1rem;
                transition: all 0.3s ease;
                text-transform: uppercase;
                letter-spacing: 1px;
            }

            .btn-save:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(243, 156, 18, 0.3);
                filter: brightness(1.1);
            }

            .btn-cancel {
                display: block;
                text-align: center;
                text-decoration: none;
                color: var(--text-sub);
                margin-top: 20px;
                font-size: 0.9rem;
                font-weight: 500;
                transition: 0.3s;
            }

            .btn-cancel:hover {
                color: var(--text-main);
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h2>👤 CẬP NHẬT TÀI KHOẢN</h2>

            <form action="MainController" method="POST">
                <input type="hidden" name="action" value="EditUser">
                
                <%-- Hidden ID --%>
                <input type="hidden" name="txtUserId" value="${USER_INFO.userId}">

                <div class="form-group">
                    <label>Tên đăng nhập (Hệ thống)</label>
                    <input type="text" value="${USER_INFO.username}" class="readonly-text" readonly>
                </div>

                <div class="form-group">
                    <label>Họ và Tên</label>
                    <input type="text" name="txtFullName" value="${USER_INFO.fullName}" required 
                           placeholder="Nhập tên đầy đủ...">
                </div>

                <div class="form-group">
                    <label>Địa chỉ Email</label>
                    <input type="email" name="txtEmail" value="${USER_INFO.email}" 
                           placeholder="example@smarthome.vn">
                </div>

                <div class="form-group">
                    <label>Vai trò truy cập (Permission)</label>
                    <select name="ddlRole" required>
                        <c:forEach items="${requestScope.ROLE_LIST}" var="role">
                            <option value="${role.roleId}" ${role.roleId == USER_INFO.roleId ? 'selected' : ''}>
                                ${role.roleName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <button type="submit" class="btn-save">Lưu thay đổi</button>
                <a href="MainController?action=UserList" class="btn-cancel">Hủy và quay lại danh sách</a>
            </form>
        </div>
    </body>
</html>