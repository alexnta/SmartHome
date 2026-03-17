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
        <title>Nhật Ký Sự Kiện - SmartHome OS</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #0f111a;
                --card-dark: #1a1d2e;
                --border: #334155;
                --text-main: #ffffff;
                --text-sub: #94a3b8;
                --primary: #bb86fc;
                --success: #03dac6;
                --danger: #ff4757;
                --warning: #ffb74d;
                --info: #03a9f4;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg-dark);
                margin: 0;
                padding: 25px;
                color: var(--text-main);
            }

            /* Nav Bar */
            .nav-bar {
                background: linear-gradient(135deg, #6200ee 0%, #3700b3 100%);
                padding: 20px 30px;
                border-radius: 16px;
                margin-bottom: 25px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 10px 30px rgba(98, 0, 238, 0.2);
            }

            .nav-bar a {
                background: rgba(255, 255, 255, 0.1);
                color: white;
                text-decoration: none;
                padding: 10px 20px;
                border-radius: 10px;
                font-weight: 600;
                transition: 0.3s;
                border: 1px solid rgba(255, 255, 255, 0.2);
            }

            .nav-bar a:hover {
                background: white;
                color: #6200ee;
            }

            /* Search Box - Dark Glass style */
            .search-box {
                background: var(--card-dark);
                padding: 30px;
                border-radius: 16px;
                margin-bottom: 25px;
                border: 1px solid var(--border);
                box-shadow: 0 15px 35px rgba(0,0,0,0.4);
            }

            .search-box h3 {
                margin-top: 0;
                color: var(--primary);
                font-size: 1.1rem;
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .filter-group {
                display: flex;
                flex-wrap: wrap;
                gap: 20px;
                align-items: flex-end;
            }

            .input-item {
                display: flex;
                flex-direction: column;
                gap: 10px;
                flex: 1;
                min-width: 180px;
            }

            label {
                font-size: 0.75rem;
                font-weight: 700;
                color: var(--text-sub);
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            input, select {
                background-color: #2d314d;
                padding: 12px;
                border: 2px solid transparent;
                border-radius: 10px;
                color: white;
                transition: 0.3s;
                outline: none;
            }

            input:focus, select:focus {
                border-color: var(--primary);
                box-shadow: 0 0 15px rgba(187, 134, 252, 0.2);
            }

            /* Buttons */
            .btn {
                padding: 12px 25px;
                border: none;
                border-radius: 10px;
                font-weight: 700;
                cursor: pointer;
                transition: 0.3s;
                font-size: 0.9rem;
            }

            .btn-search {
                background: var(--primary);
                color: #000;
            }

            .btn-export {
                background: transparent;
                color: var(--success);
                border: 2px solid var(--success);
                margin-left: 10px;
            }

            .btn-export:hover {
                background: var(--success);
                color: #000;
            }

            /* Table Styles */
            .table-container {
                background: var(--card-dark);
                border-radius: 16px;
                overflow: hidden;
                border: 1px solid var(--border);
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th {
                background-color: rgba(255,255,255,0.03);
                color: var(--text-sub);
                font-weight: 700;
                text-transform: uppercase;
                font-size: 0.7rem;
                letter-spacing: 1.5px;
                padding: 18px 15px;
                text-align: left;
                border-bottom: 2px solid var(--border);
            }

            td {
                padding: 18px 15px;
                border-bottom: 1px solid var(--border);
                font-size: 0.9rem;
                color: var(--text-main);
            }

            tr:hover td {
                background-color: rgba(255,255,255,0.02);
            }

            /* Badges */
            .badge {
                padding: 5px 12px;
                border-radius: 6px;
                font-size: 0.7rem;
                font-weight: 800;
                display: inline-flex;
                align-items: center;
                gap: 5px;
            }

            .badge-door {
                background: rgba(230, 126, 34, 0.1);
                color: #e67e22;
                border: 1px solid #e67e22;
            }
            .badge-light {
                background: rgba(241, 196, 15, 0.1);
                color: #f1c40f;
                border: 1px solid #f1c40f;
            }
            .badge-lock {
                background: rgba(187, 134, 252, 0.1);
                color: var(--primary);
                border: 1px solid var(--primary);
            }
            .badge-sys {
                background: rgba(148, 163, 184, 0.1);
                color: var(--text-sub);
                border: 1px solid var(--text-sub);
            }
            .badge-critical {
                background: rgba(255, 71, 87, 0.1);
                color: var(--danger);
                border: 1px solid var(--danger);
                animation: blink 1.5s infinite;
            }

            @keyframes blink {
                50% {
                    opacity: 0.5;
                }
            }

            .timestamp {
                color: var(--info);
                font-family: 'JetBrains Mono', monospace;
                font-size: 0.8rem;
            }

            .device-tag {
                color: white;
                font-weight: 600;
            }
            .loc-tag {
                color: var(--text-sub);
                font-size: 0.8rem;
            }
        </style>
    </head>
    <body>

        <div class="nav-bar">
            <strong>🛰️ SYSTEM EVENT LOGS</strong>
            <a href="DashboardServlet">🏠 Về Dashboard</a>
        </div>

        <div class="search-box">
            <h3>🔍 Cấu hình truy vết</h3>
            <form action="MainController" method="POST">
                <input type="hidden" name="action" value="EventLog">
                
                <div class="filter-group">
                    <div class="input-item">
                        <label>Từ ngày (Start)</label>
                        <input type="date" name="fromDate" value="${param.fromDate}">
                    </div>
                    <div class="input-item">
                        <label>Đến ngày (End)</label>
                        <input type="date" name="toDate" value="${param.toDate}">
                    </div>
                    <div class="input-item">
                        <label>Lọc phân loại</label>
                        <select name="eventType">
                            <option value="ALL" ${param.eventType == 'ALL' ? 'selected' : ''}>Tất cả sự kiện</option>
                            <option value="Door" ${param.eventType == 'Door' ? 'selected' : ''}>🚪 Cảm biến Cửa</option>
                            <option value="Light" ${param.eventType == 'Light' ? 'selected' : ''}>💡 Thiết bị Chiếu sáng</option>
                            <option value="System" ${param.eventType == 'System' ? 'selected' : ''}>⚙️ Hệ thống Gateway</option>
                        </select>
                    </div>
                    <div style="flex: 1.5; display: flex; align-items: left; padding-left: 50px; margin-left: auto; ">
                        <button type="submit" name="action" value="search" class="btn btn-search">🔍 LỌC DỮ LIỆU</button>
                        <button type="submit" name="action" value="export" class="btn btn-export">📥 XUẤT BÁO CÁO</button>
                    </div>
                </div>
            </form>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th style="width: 15%">Thời Gian</th>
                        <th style="width: 15%">Loại Sự Kiện</th>
                        <th style="width: 25%">Dữ liệu truyền về</th>
                        <th style="width: 15%">Thiết Bị</th>
                        <th style="width: 15%">Vị Trí</th>
                        <th style="width: 15%">Ngôi Nhà</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${requestScope.EVENT_LIST}" var="e">
                        <tr>
                            <td class="timestamp">${e.timestamp}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${e.eventType.contains('Door')}">
                                        <span class="badge badge-door">DOOR</span>
                                    </c:when>
                                    <c:when test="${e.eventType.contains('Light')}">
                                        <span class="badge badge-light">LIGHT</span>
                                    </c:when>
                                    <c:when test="${e.eventType.contains('Lock')}">
                                        <span class="badge badge-lock">LOCK</span>
                                    </c:when>
                                    <c:when test="${e.eventValue == 'CRITICAL' || e.eventValue == 'Failed'}">
                                        <span class="badge badge-critical">CRITICAL</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-sys">SYSTEM</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <span style="font-family: monospace; color: var(--success); background: rgba(3, 218, 198, 0.05); padding: 4px 8px; border-radius: 4px;">
                                    ${e.eventValue}
                                </span>
                            </td>
                            <td class="device-tag">${e.deviceName}</td>
                            <td class="loc-tag">${e.roomName}</td>
                            <td><span style="color: var(--primary); font-size: 0.8rem; font-weight: bold;">[${e.homeName}]</span></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <c:if test="${empty requestScope.EVENT_LIST}">
                <div style="padding: 100px; text-align: center;">
                    <div style="font-size: 3rem; opacity: 0.3;">📡</div>
                    <p style="color: var(--text-sub); margin-top: 15px; font-weight: 500;">Hệ thống đang chờ dữ liệu mới...</p>
                </div>
            </c:if>
        </div>

    </body>
</html>