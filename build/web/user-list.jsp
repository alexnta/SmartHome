<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<c:if test="${empty sessionScope.LOGIN_USER || sessionScope.LOGIN_USER.roleName ne 'Admin'}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản Lý Người Dùng - SmartHome OS</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #121212;
                --card-dark: #1e1e1e;
                --primary: #bb86fc;
                --secondary: #03dac6;
                --text-main: #ffffff;
                --text-sub: #b0b0b0;
                --border: #333;
                --danger: #cf6679;
                --warning: #ffb74d;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg-dark);
                margin: 0;
                padding: 30px;
                color: var(--text-main);
            }

            .main-container {
                max-width: 1200px;
                margin: 0 auto;
            }

            /* Nav Bar */
            .nav-bar {
                background: linear-gradient(135deg, #2c3e50 0%, #000000 100%);
                padding: 20px 30px;
                border-radius: 12px;
                margin-bottom: 30px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 4px 20px rgba(0,0,0,0.5);
                border: 1px solid var(--border);
            }

            .nav-bar strong {
                color: var(--secondary);
                letter-spacing: 1px;
                font-size: 1.1rem;
            }

            .btn-back {
                color: var(--text-main);
                text-decoration: none;
                background: rgba(255,255,255,0.1);
                padding: 8px 18px;
                border-radius: 8px;
                font-weight: 600;
                font-size: 0.9rem;
                transition: 0.3s;
            }
            .btn-back:hover {
                background: rgba(255,255,255,0.2);
            }

            /* Action Header */
            .action-header {
                margin-bottom: 20px;
                display: flex;
                justify-content: flex-end;
            }

            .btn-add {
                background-color: var(--secondary);
                color: #000;
                padding: 12px 20px;
                text-decoration: none;
                border-radius: 10px;
                font-weight: 700;
                font-size: 0.9rem;
                transition: 0.4s;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                box-shadow: 0 5px 15px rgba(3, 218, 198, 0.3);
            }
            .btn-add:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(3, 218, 198, 0.5);
            }

            /* Table Styles */
            .user-table {
                width: 100%;
                border-collapse: separate;
                border-spacing: 0 10px;
                background: transparent;
            }

            th {
                color: var(--text-sub);
                font-size: 0.75rem;
                text-transform: uppercase;
                letter-spacing: 1.5px;
                padding: 15px;
                text-align: left;
                border-bottom: 1px solid var(--border);
            }

            td {
                padding: 20px 15px;
                background: var(--card-dark);
                border-top: 1px solid var(--border);
                border-bottom: 1px solid var(--border);
                font-size: 0.95rem;
                vertical-align: middle;
            }

            tr td:first-child {
                border-left: 1px solid var(--border);
                border-radius: 12px 0 0 12px;
            }
            tr td:last-child {
                border-right: 1px solid var(--border);
                border-radius: 0 12px 12px 0;
            }

            tr:hover td {
                background: #252525;
            }

            /* Badges & Text */
            .role-badge {
                padding: 5px 12px;
                border-radius: 20px;
                font-size: 0.75rem;
                font-weight: 700;
                text-transform: uppercase;
            }
            .role-admin {
                background: rgba(187, 134, 252, 0.2);
                color: var(--primary);
            }
            .role-user {
                background: rgba(3, 218, 198, 0.2);
                color: var(--secondary);
            }
            .role-staff {
                background: rgba(3, 169, 244, 0.2);
                color: #03a9f4;
            }

            .status-active {
                color: var(--secondary);
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 6px;
            }
            .status-locked {
                color: var(--danger);
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 6px;
            }

            .dot {
                height: 8px;
                width: 8px;
                border-radius: 50%;
                display: inline-block;
            }
            .dot-active {
                background-color: var(--secondary);
                box-shadow: 0 0 8px var(--secondary);
            }
            .dot-locked {
                background-color: var(--danger);
                box-shadow: 0 0 8px var(--danger);
            }

            /* Actions */
            .link-edit {
                color: var(--warning);
                text-decoration: none;
                font-weight: 700;
                margin-right: 15px;
                transition: 0.3s;
            }
            .link-edit:hover {
                text-decoration: underline;
                opacity: 0.8;
            }

            .link-toggle {
                text-decoration: none;
                font-weight: 700;
                transition: 0.3s;
            }
            .link-toggle:hover {
                opacity: 0.8;
            }

        </style>
    </head>
    <body>
        <div class="main-container">
            <div class="nav-bar">
                <strong>🛡️ QUẢN TRỊ DANH SÁCH HỆ THỐNG</strong>
                <a href="MainController?action=Dashboard" class="btn-back">Về Dashboard</a>
            </div>

            <div class="action-header">
                <a href="MainController?action=AddUser" class="btn-add">
                    <span>+</span> THÊM TÀI KHOẢN MỚI
                </a>
            </div>

            <table class="user-table">
                <thead>
                    <tr>
                        <th>Mã ID</th>
                        <th>Thông Tin Tài Khoản</th>
                        <th>Họ và Tên</th>
                        <th>Vai Trò</th>
                        <th>Liên Hệ</th>
                        <th>Trạng Thái</th>
                        <th>Hành Động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${requestScope.USER_LIST}" var="u">
                        <tr>
                            <td style="color: var(--text-sub); font-family: monospace;">#${u.userId}</td>
                            <td>
                                <div style="font-weight: 700; font-size: 1rem;">${u.username}</div>
                            </td>
                            <td>${u.fullName}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${u.roleName eq 'Admin'}">
                                        <span class="role-badge role-admin">ADMIN</span>
                                    </c:when>
                                    <c:when test="${u.roleName eq 'Technician'}">
                                        <span class="role-badge role-staff">TECHNICIAN</span>
                                    </c:when>
                                    <c:when test="${u.roleName eq 'Homeowner'}">
                                        <span class="role-badge role-user">HOMEOWNER</span>
                                    </c:when>
                                    <c:when test="${u.roleName eq 'Viewer'}">
                                        <span class="role-badge" style="background: #444;">VIEWER</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="role-badge">${u.roleName}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td style="color: var(--text-sub); font-size: 0.85rem;">${u.email}</td>
                            <td>
                                <div class="${u.status == 1 ? 'status-active' : 'status-locked'}">
                                    <span class="dot ${u.status == 1 ? 'dot-active' : 'dot-locked'}"></span>
                                    ${u.status == 1 ? 'Sẵn sàng' : 'Vô hiệu hóa'}
                                </div>
                            </td>
                            <td>
                                <a href="MainController?action=EditUser&id=${u.userId}" class="link-edit">Cập nhật</a>

                                <c:if test="${u.userId != sessionScope.LOGIN_USER.userId}">
                                    <a href="MainController?action=ToggleUser&id=${u.userId}&status=${u.status}" 
                                       class="link-toggle"
                                       style="color: ${u.status == 1 ? 'var(--danger)' : 'var(--secondary)'}"
                                       onclick="return confirm('Xác nhận thay đổi trạng thái tài khoản này?');">
                                        ${u.status == 1 ? 'Khóa' : 'Kích hoạt'}
                                    </a>
                                </c:if>
                                <c:if test="${u.userId == sessionScope.LOGIN_USER.userId}">
                                    <span style="color: #444; font-size: 0.8rem; font-style: italic;">Chính bạn</span>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </body>
</html>