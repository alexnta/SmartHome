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
        <title>IoT Simulator - SmartHome System</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #0f111a;
                --card-dark: #1a1d2e;
                --primary: #bb86fc;
                --secondary: #03dac6;
                --text-main: #ffffff;
                --text-sub: #94a3b8;
                --input-bg: #2d314d;
                --danger: #ff4757;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg-dark);
                display: flex;
                flex-direction: column;
                align-items: center;
                min-height: 100vh;
                margin: 0;
                padding: 40px 20px;
                color: var(--text-main);
            }

            /* Nav Bar kiểu Module */
            .nav-bar {
                width: 100%;
                max-width: 500px;
                display: flex;
                justify-content: space-between;
                gap: 10px;
                margin-bottom: 30px;
            }

            .nav-bar a {
                flex: 1;
                text-align: center;
                color: var(--text-sub);
                text-decoration: none;
                padding: 10px;
                background: var(--card-dark);
                border-radius: 8px;
                font-size: 0.85rem;
                font-weight: 600;
                border: 1px solid #334155;
                transition: 0.3s;
            }

            .nav-bar a:hover {
                color: var(--primary);
                border-color: var(--primary);
                background: rgba(187, 134, 252, 0.05);
            }

            /* Container chính */
            .form-container {
                background: var(--card-dark);
                padding: 40px;
                border-radius: 20px;
                box-shadow: 0 20px 50px rgba(0,0,0,0.5);
                width: 100%;
                max-width: 460px;
                border: 1px solid #334155;
                position: relative;
                overflow: hidden;
            }

            .form-container::before {
                content: "";
                position: absolute;
                top: 0; left: 0; width: 100%; height: 4px;
                background: linear-gradient(90deg, var(--primary), var(--secondary));
            }

            h2 {
                text-align: center;
                font-weight: 800;
                margin-top: 0;
                color: var(--primary);
                letter-spacing: 1px;
                font-size: 1.5rem;
            }

            .form-group {
                margin-bottom: 22px;
            }

            label {
                display: block;
                font-size: 0.85rem;
                font-weight: 600;
                margin-bottom: 10px;
                color: var(--text-sub);
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            input[type="text"], select {
                width: 100%;
                padding: 14px 16px;
                background-color: var(--input-bg);
                border: 2px solid transparent;
                border-radius: 10px;
                color: white;
                font-size: 0.95rem;
                box-sizing: border-box;
                transition: 0.3s;
                outline: none;
            }

            input:focus, select:focus {
                border-color: var(--primary);
                background-color: #363b5e;
                box-shadow: 0 0 15px rgba(187, 134, 252, 0.2);
            }

            /* Nút Phát tín hiệu cực mạnh */
            .btn-send {
                width: 100%;
                background: linear-gradient(135deg, var(--primary) 0%, #9b59b6 100%);
                color: #000;
                padding: 16px;
                border: none;
                border-radius: 12px;
                font-weight: 800;
                cursor: pointer;
                margin-top: 15px;
                font-size: 1rem;
                letter-spacing: 1px;
                transition: 0.4s;
                box-shadow: 0 8px 20px rgba(187, 134, 252, 0.3);
            }

            .btn-send:hover {
                transform: translateY(-3px);
                box-shadow: 0 12px 25px rgba(187, 134, 252, 0.5);
                filter: brightness(1.1);
            }

            .help-text {
                font-size: 0.75rem;
                color: #64748b;
                margin-top: 8px;
                line-height: 1.4;
            }

            .status-badge {
                display: inline-block;
                padding: 2px 8px;
                border-radius: 4px;
                background: rgba(3, 218, 198, 0.1);
                color: var(--secondary);
                font-size: 0.7rem;
                margin-bottom: 20px;
            }
        </style>
    </head>
    <body>

        <div class="nav-bar">
            <a href="DashboardServlet">🏠 Home</a>
            <a href="EventLogServlet">📜 Logs</a>
            <a href="AlertListServlet">🚨 Alerts</a>
        </div>

        <div class="form-container">
            <div style="text-align: center;">
                <span class="status-badge">● SIMULATOR ONLINE</span>
            </div>
            <h2>📟 IoT TRAM TRANSMITTER</h2>
            <p style="text-align: center; color: var(--text-sub); font-size: 0.85rem; margin-bottom: 30px;">
                Giả lập gói tin từ thiết bị gửi về Gateway
            </p>

            <form action="DeviceSimulatorServlet" method="POST">

                <div class="form-group">
                    <label>📡 Thiết bị nguồn (Source Device)</label>
                    <select name="deviceId" required>
                        <option value="" disabled selected>-- Chọn thiết bị để giả lập --</option>
                        <c:forEach items="${requestScope.DEVICE_LIST}" var="d">
                            <option value="${d.deviceId}">${d.name} (${d.serialNo})</option>
                        </c:forEach>
                    </select>
                    <span class="help-text">Chọn thiết bị bạn muốn gửi tín hiệu giả.</span>
                </div>

                <div class="form-group">
                    <label>🛠️ Loại sự kiện (Packet Type)</label>
                    <select name="eventType" required>
                        <option value="Light">💡 Tín hiệu Đèn (Light Status)</option>
                        <option value="Door">🚪 Cảm biến Cửa (Door State)</option>
                        <option value="Lock">🔒 Trạng thái Khóa (Lock State)</option>
                        <option value="Connection">📶 Sức khỏe mạng (Ping/Heartbeat)</option>
                        <option value="Sensor">🌡️ Dữ liệu cảm biến (Sensor Data)</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>📊 Giá trị trả về (Payload)</label>
                    <input type="text" name="eventValue" required placeholder="VD: Failed, Offline, 45%...">
                    <div class="help-text">
                        <strong>Mẹo test:</strong> Nhập <span style="color: var(--danger)">'Failed'</span> hoặc <span style="color: var(--danger)">'Offline'</span> để ép hệ thống tạo Cảnh báo (Alert).
                    </div>
                </div>

                <button type="submit" class="btn-send">📡 BROADCAST TO SERVER</button>
            </form>
        </div>

    </body>
</html>