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
        <title>Quản lý Thiết bị - SmartHome</title>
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

            .header-info {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
            }

            .device-table {
                width: 100%;
                border-collapse: separate;
                border-spacing: 0 12px;
                table-layout: fixed;
            }

            .col-id {
                width: 8%;
            }
            .col-info {
                width: 30%;
            }
            .col-type {
                width: 15%;
            }
            .col-location {
                width: 22%;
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

            .device-name {
                font-weight: 600;
                color: #ffffff;
                display: block;
                margin-bottom: 4px;
            }
            .serial-no {
                font-size: 0.8rem;
                color: var(--text-sub);
            }
            .location-room {
                font-weight: 500;
                color: #ffffff;
                display: block;
            }
            .location-home {
                font-size: 0.8rem;
                color: var(--text-sub);
            }

            .status-pill {
                display: inline-block;
                padding: 8px 0;
                width: 100px;
                text-align: center;
                border-radius: 20px;
                font-size: 0.75rem;
                font-weight: 700;
                text-transform: uppercase;
                text-decoration: none;
                border: 1px solid transparent;
                transition: 0.3s;
            }

            .active-pill {
                background-color: rgba(3, 218, 198, 0.1);
                color: var(--success);
                border-color: var(--success);
            }
            .inactive-pill {
                background-color: rgba(158, 158, 158, 0.1);
                color: var(--text-sub);
                border-color: var(--border-dark);
            }

            .btn-action {
                padding: 6px 12px;
                border-radius: 6px;
                font-size: 0.8rem;
                font-weight: 600;
                text-decoration: none;
                margin-left: 5px;
            }
            .btn-edit {
                background-color: var(--warning);
                color: #000;
            }
            .btn-delete {
                background-color: #331d21;
                color: var(--danger);
            }

            tr:hover td {
                background-color: #252525;
            }
        </style>
    </head>
    <body>

        <div class="main-container">
            <div class="header-info">
                <h2>Quản lý Thiết bị</h2>
                <div style="display: flex; gap: 10px;">
                    <a href="MainController?action=Dashboard" style="color: var(--text-sub); text-decoration: none; font-size: 0.9rem; font-weight: 600;">🏠 Dashboard</a>
                    <span style="color: var(--border-dark);">|</span>
                    <c:if test="${sessionScope.LOGIN_USER.roleName ne 'Viewer'}">
                        <a href="MainController?action=AddDevice" style="color: var(--primary); text-decoration: none; font-size: 0.9rem; font-weight: 600;">+ Thêm thiết bị</a>
                    </c:if>
                </div>
            </div>

            <table class="device-table">
                <thead>
                    <tr>
                        <th class="col-id">Mã</th>
                        <th class="col-info">Thông tin thiết bị</th>
                        <th class="col-type">Phân loại</th>
                        <th class="col-location">Vị trí</th>
                        <th class="col-status">Trạng thái</th>
                        <th class="col-action">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${requestScope.DEVICE_LIST}" var="d">
                        <tr>
                            <td style="color: var(--text-sub); font-weight: 600;">#${d.deviceId}</td>
                            <td>
                                <span class="device-name">${d.name}</span>
                                <span class="serial-no">Serial: ${d.serialNo}</span>
                            </td>
                            <td style="color: var(--text-sub); font-size: 0.9rem;">${d.deviceType}</td>
                            <td>
                                <span class="location-room">${not empty d.roomName ? d.roomName : 'Chưa gán'}</span>
                                <span class="location-home">${d.homeName}</span>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${sessionScope.LOGIN_USER.roleName eq 'Admin' or sessionScope.LOGIN_USER.roleName eq 'Homeowner'}">
                                        <a href="MainController?action=ToggleDevice&id=${d.deviceId}&status=${d.status}" 
                                           class="status-pill ${isActive ? 'active-pill' : 'inactive-pill'}">
                                            ${d.status}
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-pill ${isActive ? 'active-pill' : 'inactive-pill'}">
                                            ${d.status}
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${sessionScope.LOGIN_USER.roleName ne 'Viewer'}">
                                    <a href="MainController?action=UpdateDevice&id=${d.deviceId}" class="btn-action btn-edit">Sửa</a>
                                    <a href="MainController?action=DeactivateDevice&id=${d.deviceId}" 
                                       onclick="return confirm('Gỡ thiết bị này?');" 
                                       class="btn-action btn-delete">Gỡ</a>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

    </body>
</html>