<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng nhập - SmartHome OS</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary: #007bff;
                --primary-glow: rgba(0, 123, 255, 0.5);
                --bg-dark: #0f111a;
                --glass-bg: rgba(26, 29, 46, 0.8);
                --text-main: #ffffff;
                --text-sub: #94a3b8;
                --error: #ff4757;
            }

            body {
                font-family: 'Inter', sans-serif;
                background: radial-gradient(circle at center, #1a1d2e 0%, #0f111a 100%);
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
                overflow: hidden;
            }

            body::before {
                content: "";
                position: absolute;
                width: 300px;
                height: 300px;
                background: var(--primary);
                filter: blur(150px);
                opacity: 0.15;
                z-index: -1;
            }

            .login-container {
                background: var(--glass-bg);
                backdrop-filter: blur(10px);
                padding: 45px;
                border-radius: 24px;
                border: 1px solid rgba(255, 255, 255, 0.1);
                box-shadow: 0 25px 50px rgba(0, 0, 0, 0.5);
                width: 100%;
                max-width: 380px;
                text-align: center;
            }

            h2 {
                color: var(--text-main);
                font-weight: 800;
                font-size: 1.8rem;
                letter-spacing: -1px;
                margin-bottom: 8px;
                text-transform: uppercase;
            }

            .subtitle {
                color: var(--text-sub);
                font-size: 0.85rem;
                margin-bottom: 35px;
                display: block;
            }

            .form-group {
                text-align: left;
                margin-bottom: 22px;
            }

            label {
                display: block;
                font-size: 0.75rem;
                font-weight: 700;
                margin-bottom: 10px;
                color: var(--text-sub);
                text-transform: uppercase;
                letter-spacing: 1px;
            }

            input {
                width: 100%;
                padding: 14px 18px;
                background: rgba(255, 255, 255, 0.05);
                border: 2px solid rgba(255, 255, 255, 0.1);
                border-radius: 12px;
                color: white;
                font-size: 1rem;
                box-sizing: border-box;
                transition: all 0.3s ease;
                outline: none;
            }

            input:focus {
                border-color: var(--primary);
                background: rgba(255, 255, 255, 0.08);
                box-shadow: 0 0 15px var(--primary-glow);
            }

            .btn-login {
                width: 100%;
                padding: 15px;
                background: var(--primary);
                color: white;
                border: none;
                border-radius: 12px;
                font-size: 1rem;
                font-weight: 700;
                cursor: pointer;
                transition: all 0.4s ease;
                margin-top: 10px;
                text-transform: uppercase;
                letter-spacing: 1px;
                box-shadow: 0 8px 20px rgba(0, 123, 255, 0.3);
            }

            .btn-login:hover {
                transform: translateY(-3px);
                box-shadow: 0 12px 25px rgba(0, 123, 255, 0.5);
                filter: brightness(1.1);
            }

            .error-msg {
                color: var(--error);
                font-size: 0.85rem;
                font-weight: 600;
                background: rgba(255, 71, 87, 0.1);
                padding: 12px;
                border-radius: 10px;
                margin-bottom: 25px;
                border: 1px solid rgba(255, 71, 87, 0.2);
            }

            .footer-text {
                margin-top: 30px;
                font-size: 0.75rem;
                color: var(--text-sub);
            }
        </style>
    </head>
    <body>
        <div class="login-container">
            <h2>SmartHome <span style="color: var(--primary)">OS</span></h2>
            <span class="subtitle">Hệ thống giám sát & Điều khiển tập trung</span>

            <c:if test="${not empty requestScope.ERROR}">
                <div class="error-msg">
                    ⚠️ ${requestScope.ERROR}
                </div>
            </c:if>

            <form action="MainController" method="POST">
                <input type="hidden" name="action" value="Login">
                <div class="form-group">
                    <label for="username">Tên đăng nhập</label>
                    <input type="text" id="username" name="txtUsername" required 
                           placeholder="Nhập tài khoản admin..." autocomplete="off">
                </div>

                <div class="form-group">
                    <label for="password">Mật khẩu</label>
                    <input type="password" id="password" name="txtPassword" required 
                           placeholder="••••••••">
                </div>

                <button type="submit" class="btn-login">Truy cập hệ thống</button>
            </form>

            <div class="footer-text">
                &copy; 2026 SmartHome OS. Secured by Advanced Encryption.
            </div>
        </div>
    </body>
</html>