    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1.
        response.setHeader("Pragma", "no-cache"); // HTTP 1.0.
        response.setDateHeader("Expires", 0); // Proxies.

        if (session.getAttribute("LOGIN_USER") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>
    <%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%-- Chặn truy cập trực tiếp không qua Login --%>
    <c:if test="${empty sessionScope.LOGIN_USER}">
        <c:redirect url="login.jsp"/>
    </c:if>

    <!DOCTYPE html>
    <html lang="vi">
        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Trung Tâm Điều Khiển - SmartHome OS</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">
            <style>
                :root {
                    --bg: #0f172a;
                    --card: #1e293b;
                    --primary: #bb86fc;
                    --secondary: #03dac6;
                    --danger: #cf6679;
                    --warning: #ffb74d;
                    --text: #f1f5f9;
                    --text-sub: #94a3b8;
                    --border: #334155;
                }

                body {
                    font-family: 'Inter', sans-serif;
                    background-color: var(--bg);
                    margin: 0;
                    padding: 20px;
                    color: var(--text);
                    line-height: 1.5;
                }

                .container {
                    max-width: 1400px;
                    margin: 0 auto;
                }

                .header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    background: var(--card);
                    padding: 20px 40px;
                    border-radius: 20px;
                    margin-bottom: 30px;
                    box-shadow: 0 10px 30px rgba(0,0,0,0.3);
                    border: 1px solid var(--border);
                }

                .logo h1 {
                    margin: 0;
                    font-size: 1.5rem;
                    font-weight: 800;
                    letter-spacing: -1px;
                    color: var(--primary);
                }

                .user-info {
                    display: flex;
                    align-items: center;
                    gap: 25px;
                }

                .user-details {
                    text-align: right;
                }
                .user-details span {
                    display: block;
                    font-size: 0.75rem;
                    color: var(--text-sub);
                }
                .user-details strong {
                    font-size: 0.95rem;
                    color: var(--secondary);
                }

                .logout-btn {
                    background: #450a0a;
                    color: #fecaca;
                    text-decoration: none;
                    padding: 10px 20px;
                    border-radius: 10px;
                    font-weight: 700;
                    font-size: 0.8rem;
                    border: 1px solid #7f1d1d;
                    transition: 0.3s;
                }
                .logout-btn:hover {
                    background: #991b1b;
                    color: white;
                    transform: scale(1.05);
                }

                .stats-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
                    gap: 20px;
                    margin-bottom: 40px;
                }

                .stat-card {
                    background: var(--card);
                    padding: 30px;
                    border-radius: 20px;
                    border: 1px solid var(--border);
                    position: relative;
                    overflow: hidden;
                    transition: 0.3s;
                }

                .stat-card:hover {
                    border-color: var(--primary);
                    transform: translateY(-5px);
                }

                .stat-card h3 {
                    margin: 0;
                    font-size: 0.8rem;
                    text-transform: uppercase;
                    letter-spacing: 1px;
                    color: var(--text-sub);
                }

                .stat-card .number {
                    font-size: 3.5rem;
                    font-weight: 800;
                    margin-top: 10px;
                    display: block;
                }

                .card-home .number {
                    color: var(--secondary);
                }
                .card-device .number {
                    color: var(--primary);
                }
                .card-event .number {
                    color: #38bdf8;
                }

                .card-alert .number {
                    color: var(--danger);
                }
                .alert-active {
                    animation: blink 1.5s infinite;
                }
                @keyframes blink {
                    0%, 100% {
                        opacity: 1;
                    }
                    50% {
                        opacity: 0.3;
                    }
                }

                .menu-section {
                    background: var(--card);
                    padding: 40px;
                    border-radius: 24px;
                    border: 1px solid var(--border);
                }

                .section-title {
                    font-size: 1.25rem;
                    font-weight: 700;
                    margin-bottom: 30px;
                    display: flex;
                    align-items: center;
                    gap: 10px;
                }

                .menu-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                    gap: 15px;
                }

                .menu-item {
                    background: #1e293b;
                    color: var(--text);
                    text-decoration: none;
                    padding: 25px 20px;
                    border-radius: 16px;
                    font-weight: 600;
                    text-align: center;
                    border: 1px solid var(--border);
                    transition: all 0.3s;
                    display: flex;
                    flex-direction: column;
                    gap: 10px;
                }

                .menu-item:hover {
                    background: #334155;
                    border-color: var(--primary);
                    transform: translateY(-3px);
                }

                .menu-item i {
                    font-size: 1.5rem;
                }

                .item-alert {
                    background: rgba(207, 102, 121, 0.05);
                    border-color: rgba(207, 102, 121, 0.3);
                    color: var(--danger);
                }

                .item-admin {
                    border-style: dashed;
                    opacity: 0.8;
                }

                .view-badge {
                    font-size: 0.7rem;
                    background: var(--border);
                    color: var(--text-sub);
                    padding: 2px 8px;
                    border-radius: 4px;
                    margin-top: 5px;
                }
                
                .statistics-section {
                    margin-top: 30px;
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
                    gap: 25px;
                }

                .stat-box {
                    background: var(--card);
                    padding: 25px;
                    border-radius: 24px;
                    border: 1px solid var(--border);
                }

                .stat-box h4 {
                    margin: 0 0 20px 0;
                    font-size: 1rem;
                    color: var(--secondary);
                    display: flex;
                    justify-content: space-between;
                }

                .stat-item {
                    margin-bottom: 15px;
                }

                .stat-info {
                    display: flex;
                    justify-content: space-between;
                    font-size: 0.85rem;
                    margin-bottom: 8px;
                }

                .progress-bar {
                    height: 8px;
                    background: #334155;
                    border-radius: 10px;
                    overflow: hidden;
                }

                .progress-fill {
                    height: 100%;
                    border-radius: 10px;
                    transition: width 1s ease-in-out;
                }

                .bg-alert { background: var(--danger); }
                .bg-user { background: var(--primary); }
                .bg-device { background: var(--secondary); }
            </style>
        </head>
        <body>
            <div class="container">
                <%-- PHÂN QUYỀN BIẾN --%>
                <c:set var="role" value="${sessionScope.LOGIN_USER.roleName}"/>
                <c:set var="canControl" value="${role eq 'Admin' || role eq 'Technician' || role eq 'Homeowner'}"/>

                <div class="header">
                    <div class="logo">
                        <h1>SMART HOME <span style="color:var(--secondary)">OS</span></h1>
                        <div style="font-size: 0.8rem; color: var(--text-sub)">DASHBOARD QUẢN TRỊ HỆ THỐNG</div>
                    </div>

                    <div class="user-info">
                        <div class="user-details">
                            <span>Xin chào, <strong>${role}</strong></span>
                            <strong>${sessionScope.LOGIN_USER.fullName}</strong>
                        </div>
                        <a href="MainController?action=Logout" class="logout-btn">ĐĂNG XUẤT</a>
                    </div>
                </div>

                <div class="stats-grid">
                    <div class="stat-card card-home">
                        <h3>Ngôi Nhà Đang Mở</h3>
                        <span class="number">${not empty DASHBOARD_STATS.activeHomes ? DASHBOARD_STATS.activeHomes : 0}</span>
                    </div>
                    <div class="stat-card card-device">
                        <h3>Tổng Thiết Bị</h3>
                        <span class="number">${not empty DASHBOARD_STATS.totalDevices ? DASHBOARD_STATS.totalDevices : 0}</span>
                    </div>
                    <div class="stat-card card-event">
                        <h3>Sự Kiện Hôm Nay</h3>
                        <span class="number">${not empty DASHBOARD_STATS.eventsToday ? DASHBOARD_STATS.eventsToday : 0}</span>
                    </div>
                    <div class="stat-card card-alert">
                        <h3>Cảnh Báo Mới</h3>
                        <span class="number ${NEW_ALERTS_COUNT > 0 ? 'alert-active' : ''}">
                            ${not empty NEW_ALERTS_COUNT ? NEW_ALERTS_COUNT : 0}
                        </span>
                    </div>
                </div>
                        
                <div class="menu-section">
                    <div class="section-title">🛠️ HỆ THỐNG QUẢN TRỊ</div>
                    <div class="menu-grid">
                        <a href="MainController?action=HomeList" class="menu-item">🏠 Quản Lý Nhà</a>
                        <a href="MainController?action=RoomList" class="menu-item">🚪 Quản Lý Phòng</a>
                        <a href="MainController?action=DeviceList" class="menu-item">🔌 Quản Lý Thiết Bị</a>
                        <a href="MainController?action=EventLog" class="menu-item">📜 Nhật Ký Sự Kiện</a>

                        <a href="MainController?action=AlertList" class="menu-item item-alert">
                            🚨 Xử Lý Cảnh Báo
                        </a>

                        <c:if test="${canControl}">
                            <a href="MainController?action=RuleList" class="menu-item">⚙️ Cấu Hình Luật (Rule)</a>
                        </c:if>

                        <c:if test="${role eq 'Admin'}">
                            <a href="MainController?action=UserList" class="menu-item item-admin">👥 Quản Lý Người Dùng</a>
                        </c:if>
                    </div>
                </div>
                        
                <c:if test="${role eq 'Admin' || role eq 'Technician'}">
                    <div class="statistics-section">

                        <div class="stat-box">
                            <h4>📊 Trạng thái Cảnh báo <span>Hôm nay</span></h4>
                            <div class="stat-item">
                                <div class="stat-info"><span>Mới (New)</span> <span>${DASHBOARD_STATS.alertNew}%</span></div>
                                <div class="progress-bar"><div class="progress-fill bg-alert" style="width: ${DASHBOARD_STATS.alertNew}%"></div></div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-info"><span>Đang xử lý (Ack)</span> <span>${DASHBOARD_STATS.alertAck}%</span></div>
                                <div class="progress-bar"><div class="progress-fill bg-alert" style="width: ${DASHBOARD_STATS.alertAck}%; opacity: 0.6"></div></div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-info"><span>Đã xong (Resolved)</span> <span>${DASHBOARD_STATS.alertDone}%</span></div>
                                <div class="progress-bar"><div class="progress-fill bg-alert" style="width: ${DASHBOARD_STATS.alertDone}%; opacity: 0.3"></div></div>
                            </div>
                        </div>

                        <c:if test="${role eq 'Admin'}">
                            <div class="stat-box">
                                <h4>👥 Phân bổ Người dùng <span>Hệ thống</span></h4>
                                <div class="stat-item">
                                    <div class="stat-info"><span>Ban quản trị (Admin)</span> <span>${DASHBOARD_STATS.userAdmin}%</span></div>
                                    <div class="progress-bar"><div class="progress-fill bg-user" style="width: ${DASHBOARD_STATS.userAdmin}%"></div></div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-info"><span>Kỹ thuật viên</span> <span>${DASHBOARD_STATS.userTech}%</span></div>
                                    <div class="progress-bar"><div class="progress-fill bg-user" style="width: ${DASHBOARD_STATS.userTech}%; opacity: 0.7"></div></div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-info"><span>Chủ nhà / Khách</span> <span>${DASHBOARD_STATS.userOther}%</span></div>
                                    <div class="progress-bar"><div class="progress-fill bg-user" style="width: ${DASHBOARD_STATS.userOther}%; opacity: 0.4"></div></div>
                                </div>
                            </div>
                        </c:if>

                        <div class="stat-box">
                            <h4>🔌 Sức khỏe Thiết bị <span>Thời gian thực</span></h4>
                            <div class="stat-item">
                                <div class="stat-info"><span>Đang hoạt động (Active)</span> <span>${DASHBOARD_STATS.deviceActive}%</span></div>
                                <div class="progress-bar"><div class="progress-fill bg-device" style="width: ${DASHBOARD_STATS.deviceActive}%"></div></div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-info"><span>Ngoại tuyến (Offline)</span> <span>${DASHBOARD_STATS.deviceOffline}%</span></div>
                                <div class="progress-bar"><div class="progress-fill bg-device" style="width: ${DASHBOARD_STATS.deviceOffline}%; opacity: 0.4"></div></div>
                            </div>
                        </div>

                    </div>
                </c:if>
            </div>
        </body>
    </html>