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
        <title>Tạo Phòng Mới - SmartHome System</title>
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
                color: var(--text-main);
            }

            .form-container {
                background: var(--card-dark);
                padding: 40px;
                border-radius: 16px;
                box-shadow: 0 15px 35px rgba(0,0,0,0.6);
                width: 100%;
                max-width: 480px;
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
                margin-bottom: 20px;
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

            .btn-save {
                width: 100%;
                background-color: var(--secondary);
                color: #000;
                padding: 14px;
                border: none;
                border-radius: 8px;
                font-weight: 700;
                cursor: pointer;
                margin-top: 15px;
                font-size: 1rem;
                transition: all 0.3s ease;
                text-transform: uppercase;
            }

            .btn-save:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 20px rgba(3, 218, 198, 0.4);
                filter: brightness(1.1);
            }

            .btn-cancel {
                display: block;
                text-align: center;
                text-decoration: none;
                color: var(--text-sub);
                margin-top: 20px;
                font-size: 0.9rem;
                font-weight: 500;
                transition: color 0.3s;
            }

            .btn-cancel:hover {
                color: var(--error);
            }

            .info-text {
                font-size: 0.75rem;
                color: #666;
                margin-top: 4px;
            }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h2>Thiết Kế Không Gian</h2>

            <form action="MainController" method="POST">
                <input type="hidden" name="action" value="AddRoom">
                
                <div class="form-group">
                    <label>📍 Chọn Ngôi nhà mục tiêu</label>
                    <select name="ddlHome" required>
                        <option value="" disabled selected>-- Danh sách nhà đang quản lý --</option>
                        <c:forEach items="${requestScope.HOME_LIST}" var="home">
                            <option value="${home.homeId}">${home.name}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label>🏷️ Tên phòng</label>
                    <input type="text" name="txtRoomName" required 
                           placeholder="Ví dụ: Phòng Khách Master, Bếp chính...">
                </div>

                <div class="form-group">
                    <label>🏢 Vị trí Tầng</label>
                    <%-- Lưu ý: Bạn nên để type="number" nếu Database là INT --%>
                    <input type="number" name="txtFloor" required 
                           placeholder="Nhập số tầng (0 cho tầng trệt)..." value="1">
                    <div class="info-text">* Sử dụng số âm cho tầng hầm.</div>
                </div>

                <div class="form-group">
                    <label>🧩 Loại phòng chức năng</label>
                    <select name="ddlRoomType" required>
                        <option value="Living Room">Phòng Khách (Living Room)</option>
                        <option value="Bedroom">Phòng Ngủ (Bedroom)</option>
                        <option value="Kitchen">Nhà Bếp (Kitchen)</option>
                        <option value="Bathroom">Phòng Tắm (Bathroom)</option>
                        <option value="Garage">Nhà Xe (Garage)</option>
                        <option value="Other">Khác (Other)</option>
                    </select>
                </div>

                <button type="submit" class="btn-save">Xác Nhận Tạo Phòng</button>

                <a href="MainController?action=RoomList" class="btn-cancel">Quay lại danh sách</a>
            </form>
        </div>
    </body>
</html>