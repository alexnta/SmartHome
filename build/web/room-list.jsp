<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<c:if test="${empty sessionScope.LOGIN_USER}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý Không gian - SmartHome</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #121212;
                --card-dark: #1e1e1e;
                --border-dark: #333;
                --text-main: #e0e0e0;
                --text-sub: #9e9e9e;
                --primary: #bb86fc;
                --success: #03dac6;
                --danger: #cf6679;
                --warning: #ffb74d;
                --info: #03a9f4;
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

            .nav-bar {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
            }

            .nav-bar h2 {
                margin: 0;
                font-weight: 700;
                color: var(--text-main);
                letter-spacing: -0.5px;
            }

            .nav-links {
                display: flex;
                gap: 15px;
                align-items: center;
            }

            .btn-nav {
                color: var(--text-sub);
                text-decoration: none;
                font-size: 0.9rem;
                transition: color 0.3s;
            }

            .btn-nav:hover {
                color: var(--primary);
            }

            .btn-add {
                background-color: var(--success);
                color: #000;
                padding: 10px 20px;
                border-radius: 8px;
                text-decoration: none;
                font-weight: 600;
                font-size: 0.9rem;
                box-shadow: 0 4px 10px rgba(3, 218, 198, 0.3);
            }

            .room-table {
                width: 100%;
                border-collapse: separate;
                border-spacing: 0 12px;
                table-layout: fixed;
            }

            .col-id {
                width: 8%;
            }
            .col-home {
                width: 22%;
            }
            .col-name {
                width: 20%;
            }
            .col-floor {
                width: 10%;
            }
            .col-type {
                width: 15%;
            }
            .col-status {
                width: 12%;
            }
            .col-action {
                width: 13%;
            }

            th {
                text-align: left;
                color: var(--text-sub);
                font-size: 0.75rem;
                text-transform: uppercase;
                letter-spacing: 1.5px;
                padding: 0 15px 10px 15px;
                border-bottom: 1px solid var(--border-dark);
            }

            td {
                padding: 20px 15px;
                background-color: var(--card-dark);
                vertical-align: middle;
            }

            tr td:first-child {
                border-radius: 12px 0 0 12px;
            }
            tr td:last-child {
                border-radius: 0 12px 12px 0;
            }

            .room-id {
                color: var(--text-sub);
                font-weight: 600;
            }
            .home-link {
                color: var(--info);
                font-size: 0.85rem;
                font-weight: 500;
                text-decoration: none;
            }
            .room-name {
                font-weight: 600;
                color: #ffffff;
                display: block;
                font-size: 1rem;
            }

            .floor-badge {
                background: rgba(187, 134, 252, 0.1);
                color: var(--primary);
                padding: 4px 10px;
                border-radius: 6px;
                font-size: 0.8rem;
                font-weight: 700;
            }

            .type-text {
                font-size: 0.85rem;
                color: var(--text-sub);
            }

            .status-badge {
                display: inline-block;
                padding: 6px 12px;
                border-radius: 6px;
                font-size: 0.7rem;
                font-weight: 800;
                text-transform: uppercase;
            }
            .active-bg {
                background: rgba(3, 218, 198, 0.1);
                color: var(--success);
            }
            .inactive-bg {
                background: rgba(207, 102, 121, 0.1);
                color: var(--danger);
            }

            .action-container {
                display: flex;
                gap: 12px;
            }
            .link-edit {
                color: var(--warning);
                text-decoration: none;
                font-weight: 600;
                font-size: 0.85rem;
            }
            .link-toggle {
                color: var(--danger);
                text-decoration: none;
                font-weight: 600;
                font-size: 0.85rem;
            }

            tr:hover td {
                background-color: #252525;
            }
        </style>
    </head>
    <body>

        <div class="main-container">
            <div class="nav-bar">
                <h2>Cấu trúc Không gian (Phòng)</h2>
                <div class="nav-links">
                    <a href="DashboardServlet" class="btn-nav">🏠 Dashboard</a>
                    <c:if test="${sessionScope.LOGIN_USER.roleName eq 'Admin' or sessionScope.LOGIN_USER.roleName eq 'Home Owner'}">
                        <a href="MainController?action=AddRoom" class="btn-add">+ Thêm Phòng Mới</a>
                    </c:if>
                </div>
            </div>

            <table class="room-table">
                <thead>
                    <tr>
                        <th class="col-id">ID</th>
                        <th class="col-home">Thuộc Nhà</th>
                        <th class="col-name">Tên Phòng</th>
                        <th class="col-floor">Tầng</th>
                        <th class="col-type">Loại Phòng</th>
                        <th class="col-status">Trạng Thái</th>
                        <th class="col-action">Hành Động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${requestScope.ROOM_LIST}" var="r">
                        <tr>
                            <td class="room-id">#${r.roomId}</td>
                            <td>
                                <span class="home-link">${r.homeName != null ? r.homeName : 'N/A'}</span>
                            </td>
                            <td><span class="room-name">${r.name}</span></td>
                            <td><span class="floor-badge">Tầng ${r.floor}</span></td>
                            <td><span class="type-text">${r.roomType}</span></td>
                            <td>
                                <c:choose>
                                    <c:when test="${r.status eq '1' or r.status eq 'Active' or r.status eq 'true'}">
                                        <span class="status-badge active-bg">Active</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-badge inactive-bg">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <div class="action-container">
                                    <c:choose>
                                        <c:when test="${sessionScope.LOGIN_USER.roleName eq 'Admin' or sessionScope.LOGIN_USER.roleName eq 'Home Owner'}">
                                            <a href="MainController?action=EditRoom&id=${r.roomId}" class="link-edit">SỬA</a>
                                            <a href="MainController?action=ToggleRoom&id=${r.roomId}&status=${r.status}" 
                                               class="link-toggle"
                                               onclick="return confirm('Thay đổi trạng thái phòng này?');">ĐỔI</a>
                                        </c:when>
                                        <c:otherwise>
                                            <span style="font-size: 0.75rem; color: #555;">Xem</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <c:if test="${empty requestScope.ROOM_LIST}">
                <div style="text-align: center; padding: 60px; color: #444;">
                    <p>Chưa có dữ liệu phòng được ghi nhận.</p>
                </div>
            </c:if>
        </div>

    </body>
</html>