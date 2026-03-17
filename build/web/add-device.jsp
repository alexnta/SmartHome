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
        <title>Thêm Thiết Bị Mới - SmartHome System</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #121212;
                --card-dark: #1e1e1e;
                --primary: #bb86fc;
                --secondary: #03dac6;
                --text-main: #ffffff;
                --text-sub: #b0b0b0;
                --input-bg: #2c2c2c;
                --error: #cf6679;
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
                border-radius: 16px;
                box-shadow: 0 15px 35px rgba(0,0,0,0.6);
                width: 100%;
                max-width: 550px;
                border: 1px solid #333;
            }

            h2 {
                text-align: center;
                font-weight: 700;
                margin-top: 0;
                margin-bottom: 30px;
                color: var(--primary);
                text-transform: uppercase;
                letter-spacing: 1px;
                font-size: 1.4rem;
            }

            .form-group {
                margin-bottom: 18px;
            }

            label {
                display: block;
                font-size: 0.85rem;
                font-weight: 600;
                margin-bottom: 8px;
                color: var(--text-sub);
            }

            input[type="text"], input[type="number"], select {
                width: 100%;
                padding: 12px 16px;
                background-color: var(--input-bg);
                border: 2px solid transparent;
                border-radius: 8px;
                color: white;
                font-size: 0.95rem;
                box-sizing: border-box;
                transition: all 0.3s ease;
                outline: none;
            }

            input:focus, select:focus {
                border-color: var(--primary);
                background-color: #333;
                box-shadow: 0 0 10px rgba(187, 134, 252, 0.15);
            }

            select {
                appearance: none;
                background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='white'%3e%3cpath d='M7 10l5 5 5-5z'/%3e%3c/svg%3e");
                background-repeat: no-repeat;
                background-position: right 12px center;
                background-size: 20px;
                cursor: pointer;
            }

            .btn-submit {
                width: 100%;
                padding: 16px;
                background: var(--primary);
                color: #000;
                border: none;
                border-radius: 12px;
                font-size: 1rem;
                font-weight: 600;
                cursor: pointer;
                transition: 0.3s;
                margin-top: 10px;
                text-transform: uppercase;
                letter-spacing: 1px;
            }


            .btn-submit:hover {
                background-color: var(--secondary);
                transform: translateY(-2px);
                box-shadow: 0 5px 20px rgba(3, 218, 198, 0.4);
            }

            .back-link {
                display: block;
                text-align: center;
                text-decoration: none;
                color: var(--text-sub);
                margin-top: 20px;
                font-size: 0.9rem;
                transition: color 0.3s;
            }

            .back-link:hover {
                color: var(--error);
            }

            .two-cols {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 15px;
            }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h2>Kích Hoạt Thiết Bị</h2>

            <form action="MainController" method="POST">
                <input type="hidden" name="action" value="AddDevice">
                
                <div class="form-group">
                    <label>🛠️ Tên thiết bị</label>
                    <input type="text" name="txtName" required placeholder="VD: Đèn trần, Khóa cửa...">
                </div>

                <div class="two-cols">
                    <div class="form-group">
                        <label>🧩 Loại thiết bị</label>
                        <select name="ddlDeviceType">
                            <option value="SmartLight">💡 Đèn thông minh</option>
                            <option value="DoorSensor">🚪 Cảm biến cửa</option>
                            <option value="SmartLock">🔒 Khóa thông minh</option>
                            <option value="Camera">📷 Camera giám sát</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>🏢 Hãng sản xuất</label>
                        <input type="text" name="txtVendor" required placeholder="VD: Xiaomi, Philips...">
                    </div>
                </div>

                <div class="form-group">
                    <label>🆔 Mã Serial (Serial No)</label>
                    <input type="text" name="txtSerialNo" required placeholder="Mã định danh phần cứng...">
                </div>

                <div class="form-group">
                    <label>📍 Vị trí lắp đặt (Phòng)</label>
                    <select name="txtRoomId" required>
                        <option value="0">-- Chưa phân bổ --</option>
                        <c:forEach items="${requestScope.ROOM_LIST}" var="room">
                            <option value="${room.roomId}">
                                ${room.name} | Tầng ${room.floor} (${room.homeName})
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="formgroup-">
                    <label>⚡ Trạng thái khởi tạo</label>
                    <select name="ddlStatus">
                        <option value="Off">Tắt (Off)</option>
                        <option value="On">Bật (On)</option>
                        <option value="Closed">Đóng (Closed)</option>
                        <option value="Locked">Khóa (Locked)</option>
                    </select>
                </div>

                <button type="submit" class="btn-submit">Lưu thiết bị</button>
                <a href="MainController?action=DeviceList" class="back-link">Quay lại danh sách</a>
            </form>
        </div>
    </body>
</html>