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
        <title>Đăng Ký Nhà Mới - SmartHome</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #121212;
                --card-dark: #1e1e1e;
                --primary: #bb86fc;
                --primary-variant: #3700b3;
                --secondary: #03dac6;
                --error: #cf6679;
                --text-main: #ffffff;
                --text-sub: #b0b0b0;
                --input-bg: #2c2c2c;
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
                box-shadow: 0 10px 30px rgba(0,0,0,0.5);
                width: 100%;
                max-width: 450px;
                border: 1px solid #333;
            }

            h2 {
                text-align: center;
                font-weight: 700;
                margin-bottom: 30px;
                letter-spacing: -0.5px;
                color: var(--primary);
                text-transform: uppercase;
                font-size: 1.5rem;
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

            input[type="text"] {
                width: 100%;
                padding: 12px 16px;
                background-color: var(--input-bg);
                border: 2px solid transparent;
                border-radius: 8px;
                color: white;
                font-size: 1rem;
                box-sizing: border-box;
                transition: all 0.3s ease;
            }

            input[type="text"]:focus {
                outline: none;
                border-color: var(--primary);
                background-color: #333;
                box-shadow: 0 0 8px rgba(187, 134, 252, 0.2);
            }

            input::placeholder {
                color: #666;
                font-size: 0.9rem;
            }

            .btn-save {
                width: 100%;
                background-color: var(--primary);
                color: #000;
                padding: 14px;
                border: none;
                border-radius: 8px;
                font-weight: 700;
                cursor: pointer;
                margin-top: 20px;
                font-size: 1rem;
                transition: all 0.3s ease;
                text-transform: uppercase;
            }

            .btn-save:hover {
                background-color: var(--secondary);
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(3, 218, 198, 0.3);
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


            .error-msg {
                color: var(--error);
                font-size: 0.8rem;
                margin-top: 5px;
                text-align: center;
            }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h2>Đăng Ký Nhà Mới</h2>

            <form action="MainController" method="POST">
                <input type="hidden" name="action" value="AddHome">
                <div class="form-group">
                    <label>Mã định danh Gateway (Code)</label>
                    <input type="text" name="txtCode" required 
                           placeholder="">
                </div>

                <div class="form-group">
                    <label>Tên gọi Ngôi nhà</label>
                    <input type="text" name="txtName" required 
                           placeholder="">
                </div>

                <div class="form-group">
                    <label>Địa chỉ vật lý</label>
                    <input type="text" name="txtAddress" required 
                           placeholder="">
                </div>

                <c:if test="${not empty requestScope.ERROR}">
                    <div class="error-msg">${requestScope.ERROR}</div>
                </c:if>

                <button type="submit" class="btn-save">Lưu Thông Tin Nhà</button>

                <a href="MainController?action=HomeList" class="btn-cancel">Hủy bỏ và quay lại</a>
            </form>
        </div>
    </body>
</html>