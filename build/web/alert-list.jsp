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
        <title>Trung Tâm Cảnh Báo - SmartHome</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #121212;
                --card-dark: #1e1e1e;
                --border-dark: #333;
                --text-main: #e0e0e0;
                --text-sub: #9e9e9e;
                --danger: #cf6679;
                --warning: #ffb74d;
                --success: #03dac6;
                --info: #03a9f4;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg-dark);
                margin: 0;
                padding: 25px;
                color: var(--text-main);
            }

            .main-container {
                max-width: 1400px;
                margin: 0 auto;
            }

            /* Header */
            .nav-bar {
                background: linear-gradient(135deg, #1e1e1e 0%, #333333 100%);
                padding: 20px 30px;
                border-radius: 12px;
                margin-bottom: 25px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 4px 20px rgba(0,0,0,0.4);
                border-left: 5px solid var(--danger);
            }

            .btn-home {
                background: var(--info);
                color: white;
                text-decoration: none;
                padding: 10px 20px;
                border-radius: 8px;
                font-weight: 700;
                font-size: 0.9rem;
                transition: 0.3s;
            }

            .btn-home:hover {
                opacity: 0.8;
            }

            /* Table Layout */
            .alert-table {
                width: 100%;
                border-collapse: separate;
                border-spacing: 0 10px;
                table-layout: fixed;
            }

            /* Cấu trúc tỷ lệ cột */
            .col-time {
                width: 12%;
            }
            .col-home {
                width: 12%;
            }
            .col-device {
                width: 15%;
            }
            .col-loc {
                width: 12%;
            }
            .col-msg {
                width: 24%;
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
                letter-spacing: 1px;
                padding: 10px 15px;
            }

            td {
                padding: 18px 15px;
                background-color: var(--card-dark);
                vertical-align: middle;
                border-top: 1px solid var(--border-dark);
                border-bottom: 1px solid var(--border-dark);
            }

            tr td:first-child {
                border-left: 1px solid var(--border-dark);
                border-radius: 12px 0 0 12px;
            }
            tr td:last-child {
                border-right: 1px solid var(--border-dark);
                border-radius: 0 12px 12px 0;
            }

            .time-text {
                color: var(--text-sub);
                font-family: monospace;
                font-size: 0.85rem;
            }
            .home-name {
                color: var(--info);
                font-weight: 600;
                font-size: 0.9rem;
            }
            .device-name {
                color: #fff;
                font-weight: 600;
            }
            .msg-text {
                color: var(--danger);
                font-size: 0.85rem;
                font-weight: 500;
            }

            /* Badges */
            .badge {
                display: inline-block;
                padding: 5px 12px;
                border-radius: 20px;
                font-size: 0.7rem;
                font-weight: 800;
                text-align: center;
            }
            .status-new {
                background: #cf6679;
                color: white;
                animation: blinker 2s infinite;
            }
            .status-ack {
                background: #ffb74d;
                color: #000;
            }
            .status-resolved {
                background: #03dac6;
                color: #000;
            }

            @keyframes blinker {
                50% {
                    opacity: 0.5;
                }
            }

            /* Buttons */
            .btn-action {
                text-decoration: none;
                padding: 8px 15px;
                border-radius: 6px;
                font-weight: 700;
                font-size: 0.75rem;
                display: inline-block;
                transition: 0.2s;
                border: none;
                cursor: pointer;
            }
            .btn-ack {
                background: var(--warning);
                color: #000;
            }
            .btn-resolve {
                background: var(--success);
                color: #000;
            }
            .btn-ack:hover, .btn-resolve:hover {
                transform: translateY(-2px);
                filter: brightness(1.1);
            }

            .view-only {
                color: var(--text-sub);
                font-size: 0.8rem;
                font-style: italic;
            }

            tr:hover td {
                background-color: #252525;
            }
        </style>
    </head>
    <body>

        <div class="main-container">
            <div class="nav-bar">
                <h2 style="margin:0">🚨 TRUNG TÂM XỬ LÝ CẢNH BÁO</h2>
                <div>
                    <span style="margin-right: 15px; color: var(--text-sub)">Quyền: <strong>${sessionScope.LOGIN_USER.roleName}</strong></span>
                    <a href="DashboardServlet" class="btn-home">🏠 Dashboard</a>
                </div>
            </div>

            <table class="alert-table">
                <thead>
                    <tr>
                        <th class="col-time">Thời Gian</th>
                        <th class="col-home">Ngôi Nhà</th>
                        <th class="col-device">Thiết Bị</th>
                        <th class="col-loc">Vị Trí</th>
                        <th class="col-msg">Sự Cố</th>
                        <th class="col-status">Trạng Thái</th>
                        <th class="col-action">Thao Tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${requestScope.ALERT_LIST}" var="a">
                        <tr>
                            <td class="time-text">${a.createdAt}</td>
                            <td class="home-name">${not empty a.homeName ? a.homeName : 'Hệ thống'}</td>
                            <td class="device-name">${a.deviceName}</td>
                            <td style="color: var(--text-sub)">${a.roomName}</td>
                            <td class="msg-text">${a.message}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${a.status == 'New' || a.status == 'Open'}">
                                        <span class="badge status-new">NEW</span>
                                    </c:when>
                                    <c:when test="${a.status == 'Ack' || a.status == 'Assigned'}">
                                        <span class="badge status-ack">PROCESS</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge status-resolved">RESOLVED</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <%-- KIỂM TRA QUYỀN XỬ LÝ: Admin, Homeowner, Technician --%>
                                <c:set var="role" value="${sessionScope.LOGIN_USER.roleName}"/>
                                <c:choose>
                                    <c:when test="${role eq 'Admin' || role eq 'Homeowner' || role eq 'Technician'}">
                                        <c:choose>
                                            <c:when test="${a.status == 'New' || a.status == 'Open'}">
                                                <a href="MainController?action=UpdateAlertStatus&id=${a.alertId}&status=Ack" class="btn-action btn-ack">TIẾP NHẬN</a>
                                            </c:when>
                                            <c:when test="${a.status == 'Ack' || a.status == 'Assigned'}">
                                                <a href="MainController?action=UpdateAlertStatus&id=${a.alertId}&status=Resolved" 
                                                   class="btn-action btn-resolve"
                                                   onclick="return confirm('Xác nhận hoàn thành xử lý?');">XỬ LÝ XONG</a>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="view-only">Đã hoàn tất</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="view-only">Chỉ xem</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </body>
</html>