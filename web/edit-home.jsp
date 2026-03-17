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
        <title>Sửa Thông Tin Nhà - SmartHome OS</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #0f111a;
                --card-dark: #1a1d2e;
                --primary: #ff9f43;
                --text-main: #ffffff;
                --text-sub: #94a3b8;
                --input-bg: #2d314d;
                --border: #334155;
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
                padding: 45px;
                border-radius: 20px;
                box-shadow: 0 20px 50px rgba(0,0,0,0.5);
                width: 100%;
                max-width: 480px;
                border: 1px solid var(--border);
                position: relative;
                overflow: hidden;
            }

            .form-container::before {
                content: "";
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 5px;
                background: linear-gradient(90deg, var(--primary), #ee5253);
            }

            h2 {
                text-align: center;
                font-weight: 800;
                margin-top: 0;
                margin-bottom: 10px;
                color: var(--primary);
                letter-spacing: 1px;
                text-transform: uppercase;
                font-size: 1.5rem;
            }

            p.subtitle {
                text-align: center;
                color: var(--text-sub);
                font-size: 0.85rem;
                margin-bottom: 35px;
            }

            .form-group {
                margin-bottom: 22px;
            }

            label {
                display: block;
                font-size: 0.8rem;
                font-weight: 600;
                margin-bottom: 8px;
                color: var(--text-sub);
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            input[type="text"] {
                width: 100%;
                padding: 14px 18px;
                background-color: var(--input-bg);
                border: 2px solid transparent;
                border-radius: 12px;
                color: white;
                font-size: 1rem;
                box-sizing: border-box;
                transition: all 0.3s ease;
                outline: none;
            }

            input:focus {
                border-color: var(--primary);
                background-color: #363b5e;
                box-shadow: 0 0 15px rgba(255, 159, 67, 0.2);
            }

            .btn-save {
                width: 100%;
                background: linear-gradient(135deg, var(--primary) 0%, #ee5253 100%);
                color: #000;
                padding: 16px;
                border: none;
                border-radius: 12px;
                font-weight: 600;
                cursor: pointer;
                margin-top: 15px;
                font-size: 1rem;
                letter-spacing: 1px;
                text-transform: uppercase;
                transition: all 0.4s ease;
                box-shadow: 0 10px 20px rgba(238, 82, 83, 0.2);
            }

            .btn-save:hover {
                transform: translateY(-3px);
                box-shadow: 0 15px 30px rgba(238, 82, 83, 0.4);
                filter: brightness(1.1);
            }

            .btn-cancel {
                display: block;
                text-align: center;
                text-decoration: none;
                color: var(--text-sub);
                margin-top: 25px;
                font-size: 0.9rem;
                font-weight: 500;
                transition: 0.3s;
            }

            .btn-cancel:hover {
                color: var(--text-main);
                text-decoration: underline;
            }

            input[readonly] {
                opacity: 0.6;
                cursor: not-allowed;
                border-style: dashed;
                border-color: var(--border);
            }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h2>🏢 CẬP NHẬT NGÔI NHÀ</h2>
            <p class="subtitle">Chỉnh sửa thông số kỹ thuật và địa chỉ Gateway</p>

            <form action="MainController" method="POST">
                <input type="hidden" name="action" value="EditHome">
                <input type="hidden" name="txtHomeId" value="${HOME_INFO.homeId}">

                <div class="form-group">
                    <label>📡 Mã Gateway (Code)</label>
                    <input type="text" name="txtCode" value="${HOME_INFO.code}" 
                           placeholder="Ví dụ: GW-2026-001" required>
                </div>

                <div class="form-group">
                    <label>🏠 Tên gọi hệ thống</label>
                    <input type="text" name="txtName" value="${HOME_INFO.name}" 
                           placeholder="Ví dụ: Căn hộ Vinhomes A2" required>
                </div>

                <div class="form-group">
                    <label>📍 Địa chỉ lắp đặt</label>
                    <input type="text" name="txtAddress" value="${HOME_INFO.addressText}" 
                           placeholder="Số nhà, đường, quận..." required>
                </div>

                <button type="submit" class="btn-save">💾 LƯU THÔNG TIN MỚI</button>
                <a href="HomeListServlet" class="btn-cancel">← Quay lại danh sách nhà</a>
            </form>
        </div>
    </body>
</html>