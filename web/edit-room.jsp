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
        <title>Sửa Thông Tin Phòng - SmartHome OS</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #0b0e14;
                --card-dark: #151921;
                --border: #2d343f;
                --text-main: #ffffff;
                --text-sub: #8a94a6;
                --primary: #f39c12;
                --input-bg: #1e232d;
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
                border-radius: 20px;
                box-shadow: 0 25px 50px rgba(0,0,0,0.5);
                width: 100%;
                max-width: 480px;
                border: 1px solid var(--border);
                position: relative;
            }

            .form-container::before {
                content: "";
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 4px;
                background: linear-gradient(90deg, var(--primary), #e67e22);
                border-radius: 20px 20px 0 0;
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

            .form-group {
                margin-bottom: 20px;
            }

            label {
                display: block;
                font-size: 0.8rem;
                font-weight: 600;
                margin-bottom: 8px;
                color: var(--text-sub);
                text-transform: uppercase;
            }

            input[type="text"], select {
                width: 100%;
                padding: 12px 16px;
                background-color: var(--input-bg);
                border: 2px solid transparent;
                border-radius: 10px;
                color: white;
                font-size: 0.95rem;
                box-sizing: border-box;
                transition: all 0.3s ease;
                outline: none;
            }

            select {
                appearance: none;
                background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='white'%3e%3cpath d='M7 10l5 5 5-5z'/%3e%3c/svg%3e");
                background-repeat: no-repeat;
                background-position: right 12px center;
                background-size: 18px;
                cursor: pointer;
            }

            input:focus, select:focus {
                border-color: var(--primary);
                background-color: #252b36;
                box-shadow: 0 0 12px rgba(243, 156, 18, 0.15);
            }

            .btn-save {
                width: 100%;
                background-color: var(--primary);
                color: #000;
                padding: 15px;
                border: none;
                border-radius: 10px;
                font-weight: 700;
                cursor: pointer;
                margin-top: 15px;
                font-size: 1rem;
                transition: all 0.3s ease;
                text-transform: uppercase;
            }

            .btn-save:hover {
                background-color: #e67e22;
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(230, 126, 34, 0.3);
            }

            .btn-cancel {
                display: block;
                text-align: center;
                text-decoration: none;
                color: var(--text-sub);
                margin-top: 20px;
                font-size: 0.9rem;
                font-weight: 500;
            }

            .btn-cancel:hover {
                color: var(--text-main);
                text-decoration: underline;
            }

            option {
                background: var(--card-dark);
                color: white;
            }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h2>⚙️ Cấu Hình Phòng</h2>

            <form action="EditRoomServlet" method="POST">
                <%-- Hidden ID --%>
                <input type="hidden" name="txtRoomId" value="${ROOM_INFO.roomId}">

                <div class="form-group">
                    <label>📍 Thuộc Ngôi nhà</label>
                    <select name="ddlHome" required>
                        <c:forEach items="${requestScope.HOME_LIST}" var="home">
                            <option value="${home.homeId}" ${home.homeId == ROOM_INFO.homeId ? 'selected' : ''}>
                                ${home.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label>📛 Tên phòng</label>
                    <input type="text" name="txtRoomName" value="${ROOM_INFO.name}" 
                           placeholder="Ví dụ: Phòng khách VIP" required>
                </div>

                <div class="form-group">
                    <label>🪜 Vị trí Tầng</label>
                    <input type="text" name="txtFloor" value="${ROOM_INFO.floor}" 
                           placeholder="Ví dụ: 1, 2, hoặc G" required>
                </div>

                <div class="form-group">
                    <label>📋 Phân loại không gian</label>
                    <select name="ddlRoomType" required>
                        <option value="Living Room" ${ROOM_INFO.roomType == 'Living Room' ? 'selected' : ''}>🛋️ Phòng Khách</option>
                        <option value="Bedroom" ${ROOM_INFO.roomType == 'Bedroom' ? 'selected' : ''}>🛏️ Phòng Ngủ</option>
                        <option value="Kitchen" ${ROOM_INFO.roomType == 'Kitchen' ? 'selected' : ''}>🍳 Nhà Bếp</option>
                        <option value="Bathroom" ${ROOM_INFO.roomType == 'Bathroom' ? 'selected' : ''}>🚿 Phòng Tắm</option>
                        <option value="Garage" ${ROOM_INFO.roomType == 'Garage' ? 'selected' : ''}>🚗 Nhà Xe</option>
                        <option value="Other" ${ROOM_INFO.roomType == 'Other' ? 'selected' : ''}>📦 Khác</option>
                    </select>
                </div>

                <button type="submit" class="btn-save">Xác nhận cập nhật</button>
                <a href="MainController?action=RoomList" class="btn-cancel">Hủy bỏ và quay lại</a>
            </form>
        </div>
    </body>
</html>