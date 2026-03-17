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
        <title>Quản lý Hệ thống Nhà - SmartHome</title>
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

            .btn-nav:hover { color: var(--primary); }

            .btn-register {
                background-color: var(--info);
                color: #000;
                padding: 10px 20px;
                border-radius: 8px;
                text-decoration: none;
                font-weight: 600;
                font-size: 0.9rem;
                box-shadow: 0 4px 10px rgba(3, 169, 244, 0.3);
            }

            .home-table {
                width: 100%;
                border-collapse: separate;
                border-spacing: 0 12px;
                table-layout: fixed;
            }

            .col-id { width: 8%; }
            .col-code { width: 12%; }
            .col-name { width: 25%; }
            .col-addr { width: 30%; }
            .col-status { width: 12%; }
            .col-action { width: 13%; }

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

            tr td:first-child { border-radius: 12px 0 0 12px; }
            tr td:last-child { border-radius: 0 12px 12px 0; }

            .home-id { color: var(--text-sub); font-weight: 600; }
            .home-code { 
                color: var(--warning); 
                font-family: 'Courier New', monospace; 
                font-weight: 700; 
                background: rgba(255, 183, 77, 0.1);
                padding: 4px 8px;
                border-radius: 4px;
            }
            .home-name { font-weight: 600; color: #ffffff; display: block; font-size: 1.05rem; }
            .home-addr { font-size: 0.85rem; color: var(--text-sub); line-height: 1.4; }

            .status-badge {
                display: inline-block;
                padding: 6px 12px;
                border-radius: 6px;
                font-size: 0.7rem;
                font-weight: 800;
                text-transform: uppercase;
            }
            .active-bg { background: rgba(3, 218, 198, 0.1); color: var(--success); }
            .inactive-bg { background: rgba(207, 102, 121, 0.1); color: var(--danger); }

            .action-container { display: flex; gap: 12px; }
            .link-edit { color: var(--info); text-decoration: none; font-weight: 600; font-size: 0.85rem; }
            .link-toggle { color: var(--text-sub); text-decoration: none; font-weight: 600; font-size: 0.85rem; }
            .link-edit:hover { text-decoration: underline; }

            tr:hover td { background-color: #252525; }
        </style>
    </head>
    <body>

        <div class="main-container">
            <div class="nav-bar">
                <h2>Cơ sở dữ liệu Ngôi nhà</h2>
                <div class="nav-links">
                    <a href="MainController?action=Dashboard" class="btn-nav">🏠 Dashboard</a>
                    <c:if test="${sessionScope.LOGIN_USER.roleName eq 'Admin'}">
                        <a href="MainController?action=AddHome" class="btn-register">+ Đăng ký Nhà mới</a>
                    </c:if>
                </div>
            </div>

            <table class="home-table">
                <thead>
                    <tr>
                        <th class="col-id">ID</th>
                        <th class="col-code">Mã (Code)</th>
                        <th class="col-name">Tên Ngôi Nhà</th>
                        <th class="col-addr">Địa chỉ trạm</th>
                        <th class="col-status">Trạng thái</th>
                        <th class="col-action">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${requestScope.HOME_LIST}" var="h">
                        <tr>
                            <td class="home-id">#${h.homeId}</td>
                            <td><span class="home-code">${h.code}</span></td>
                            <td><span class="home-name">${h.name}</span></td>
                            <td class="home-addr">${h.addressText}</td>
                            <td>
                                <span class="status-badge ${h.status == 'Active' ? 'active-bg' : 'inactive-bg'}">
                                    ${h.status == 'Active' ? 'ONLINE' : 'OFFLINE'}
                                </span>
                            </td>
                            <td>
                                <div class="action-container">
                                    <c:choose>
                                        <c:when test="${sessionScope.LOGIN_USER.roleName eq 'Admin'}">
                                            <a href="MainController?action=EditHome&id=${h.homeId}" class="link-edit">SỬA</a>
                                            <a href="MainController?action=ToggleHome&id=${h.homeId}&status=${h.status}" 
                                               class="link-toggle"
                                               onclick="return confirm('Xác nhận thay đổi trạng thái nhà này?');">Đổi trạng thái</a>
                                        </c:when>
                                        <c:otherwise>
                                            <span style="font-size: 0.75rem; color: #555; font-style: italic;">Read-only</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <c:if test="${empty requestScope.HOME_LIST}">
                <div style="text-align: center; padding: 60px; color: #444;">
                    <p>Hệ thống hiện chưa ghi nhận ngôi nhà nào.</p>
                </div>
            </c:if>
        </div>

    </body>
</html>