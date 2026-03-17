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
        <title>Sửa Thiết Bị - SmartHome OS</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #0f111a;
                --card-dark: #1a1d2e;
                --border: #334155;
                --text-main: #ffffff;
                --text-sub: #94a3b8;
                --primary: #f1c40f; /* Màu Gold cho linh kiện thiết bị */
                --input-bg: #2d314d;
                --success: #03dac6;
                --danger: #cf6679;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg-dark);
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                margin: 0;
                padding: 20px;
                color: var(--text-main);
            }

            .form-container {
                background: var(--card-dark);
                padding: 40px;
                border-radius: 20px;
                box-shadow: 0 20px 50px rgba(0,0,0,0.5);
                width: 100%;
                max-width: 550px;
                border: 1px solid var(--border);
                position: relative;
            }

            .form-container::before {
                content: "";
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 5px;
                background: linear-gradient(90deg, var(--primary), #d4ac0d);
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

            .form-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 20px;
            }

            .form-group {
                margin-bottom: 18px;
            }
            .full-width {
                grid-column: span 2;
            }

            label {
                display: block;
                font-size: 0.75rem;
                font-weight: 600;
                margin-bottom: 8px;
                color: var(--text-sub);
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            input[type="text"], input[type="number"], select {
                width: 100%;
                padding: 12px 15px;
                background-color: var(--input-bg);
                border: 2px solid transparent;
                border-radius: 10px;
                color: white;
                font-size: 0.95rem;
                box-sizing: border-box;
                transition: all 0.3s ease;
                outline: none;
            }

            input:focus, select:focus {
                border-color: var(--primary);
                box-shadow: 0 0 12px rgba(241, 196, 15, 0.2);
            }

            select {
                appearance: none;
                background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='white'%3e%3cpath d='M7 10l5 5 5-5z'/%3e%3c/svg%3e");
                background-repeat: no-repeat;
                background-position: right 12px center;
                background-size: 18px;
            }

            .btn-submit {
                width: 100%;
                background: linear-gradient(135deg, var(--primary) 0%, #d4ac0d 100%);
                color: #000;
                padding: 15px;
                border: none;
                border-radius: 10px;
                font-weight: 700;
                cursor: pointer;
                margin-top: 15px;
                font-size: 1rem;
                text-transform: uppercase;
                transition: 0.3s;
            }

            .btn-submit:hover {
                transform: translateY(-2px);
                box-shadow: 0 10px 20px rgba(241, 196, 15, 0.3);
            }

            .back-link {
                display: block;
                text-align: center;
                text-decoration: none;
                color: var(--text-sub);
                margin-top: 20px;
                font-size: 0.9rem;
                transition: 0.3s;
            }

            .back-link:hover {
                color: var(--text-main);
            }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h2>🛠️ Cấu Hình Thiết Bị</h2>

            <form action="MainController" method="POST">
                <input type="hidden" name="action" value="UpdateDevice">
                <input type="hidden" name="txtDeviceId" value="${DEVICE_INFO.deviceId}">

                <div class="form-grid">
                    <div class="form-group full-width">
                        <label>Tên định danh thiết bị</label>
                        <input type="text" name="txtName" value="${DEVICE_INFO.name}" required>
                    </div>

                    <div class="form-group">
                        <label>Phân loại Hardware</label>
                        <select name="ddlDeviceType">
                            <option value="SmartLight" ${DEVICE_INFO.deviceType == 'SmartLight' ? 'selected' : ''}>💡 Smart Light</option>
                            <option value="DoorSensor" ${DEVICE_INFO.deviceType == 'DoorSensor' ? 'selected' : ''}>🚪 Door Sensor</option>
                            <option value="SmartLock" ${DEVICE_INFO.deviceType == 'SmartLock' ? 'selected' : ''}>🔒 Smart Lock</option>
                            <option value="TemperatureSensor" ${DEVICE_INFO.deviceType == 'TemperatureSensor' ? 'selected' : ''}>🌡️ Temp Sensor</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Mã Serial (S/N)</label>
                        <input type="text" name="txtSerialNo" value="${DEVICE_INFO.serialNo}" required>
                    </div>

                    <div class="form-group">
                        <label>Hãng sản xuất</label>
                        <input type="text" name="txtVendor" value="${DEVICE_INFO.vendor}" required>
                    </div>

                    <div class="form-group">
                        <label>Vị trí Room ID</label>
                        <input type="number" name="txtRoomId" value="${DEVICE_INFO.roomId}" min="0" required>
                    </div>

                    <div class="form-group">
                        <label>Trạng thái (Logical)</label>
                        <select name="ddlStatus">
                            <option value="Off" ${DEVICE_INFO.status == 'Off' ? 'selected' : ''}>Off</option>
                            <option value="On" ${DEVICE_INFO.status == 'On' ? 'selected' : ''}>On</option>
                            <option value="Closed" ${DEVICE_INFO.status == 'Closed' ? 'selected' : ''}>Closed</option>
                            <option value="Open" ${DEVICE_INFO.status == 'Open' ? 'selected' : ''}>Open</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Khả dụng (Active)</label>
                        <select name="ddlIsActive">
                            <option value="true" ${DEVICE_INFO.active ? 'selected' : ''} style="color: var(--success);">🟢 Đang hoạt động</option>
                            <option value="false" ${!DEVICE_INFO.active ? 'selected' : ''} style="color: var(--danger);">🔴 Vô hiệu hóa</option>
                        </select>
                    </div>
                </div>

                <button type="submit" class="btn-submit">Lưu Cấu Hình</button>
                <a href="MainController?action=DeviceList" class="back-link">← Quay lại danh sách thiết bị</a>
            </form>
        </div>
    </body>
</html>