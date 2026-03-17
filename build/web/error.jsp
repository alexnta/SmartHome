<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Lỗi Hệ Thống - SmartHome OS</title>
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
                --error-glow: rgba(255, 71, 87, 0.5);
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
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

            /* Hiệu ứng vòng tròn ánh sáng mờ phía sau - màu đỏ cho error */
            body::before {
                content: "";
                position: absolute;
                width: 300px;
                height: 300px;
                background: var(--error);
                filter: blur(150px);
                opacity: 0.15;
                z-index: -1;
            }

            .error-container {
                background: var(--glass-bg);
                backdrop-filter: blur(10px);
                padding: 45px;
                border-radius: 24px;
                border: 1px solid rgba(255, 71, 87, 0.2);
                box-shadow: 0 25px 50px rgba(0, 0, 0, 0.5);
                width: 100%;
                max-width: 420px;
                text-align: center;
            }

            /* Icon lỗi */
            .error-icon {
                width: 80px;
                height: 80px;
                background: rgba(255, 71, 87, 0.1);
                border: 2px solid rgba(255, 71, 87, 0.3);
                border-radius: 50%;
                display: flex;
                justify-content: center;
                align-items: center;
                margin: 0 auto 25px;
                font-size: 2.5rem;
                animation: pulse 2s infinite;
            }

            @keyframes pulse {
                0%, 100% {
                    box-shadow: 0 0 0 0 rgba(255, 71, 87, 0.4);
                }
                50% {
                    box-shadow: 0 0 20px 10px rgba(255, 71, 87, 0.1);
                }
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
                margin-bottom: 25px;
                display: block;
            }

            .error-message {
                color: var(--error);
                font-size: 0.9rem;
                font-weight: 600;
                background: rgba(255, 71, 87, 0.1);
                padding: 15px 20px;
                border-radius: 12px;
                margin-bottom: 30px;
                border: 1px solid rgba(255, 71, 87, 0.2);
                line-height: 1.5;
            }

            .error-code {
                color: var(--text-sub);
                font-size: 0.75rem;
                margin-bottom: 30px;
                padding: 10px;
                background: rgba(255, 255, 255, 0.03);
                border-radius: 8px;
                font-family: monospace;
            }

            /* Button Group */
            .btn-group {
                display: flex;
                gap: 15px;
                flex-direction: column;
            }

            /* Nút chính - Quay lại đăng nhập */
            .btn-primary {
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
                text-transform: uppercase;
                letter-spacing: 1px;
                box-shadow: 0 8px 20px rgba(0, 123, 255, 0.3);
                text-decoration: none;
                display: inline-block;
            }

            .btn-primary:hover {
                transform: translateY(-3px);
                box-shadow: 0 12px 25px rgba(0, 123, 255, 0.5);
                filter: brightness(1.1);
            }

            /* Nút phụ - Dashboard */
            .btn-secondary {
                width: 100%;
                padding: 15px;
                background: rgba(255, 255, 255, 0.05);
                color: var(--text-main);
                border: 2px solid rgba(255, 255, 255, 0.1);
                border-radius: 12px;
                font-size: 1rem;
                font-weight: 700;
                cursor: pointer;
                transition: all 0.4s ease;
                text-transform: uppercase;
                letter-spacing: 1px;
                text-decoration: none;
                display: inline-block;
            }

            .btn-secondary:hover {
                transform: translateY(-3px);
                border-color: var(--primary);
                background: rgba(255, 255, 255, 0.08);
                box-shadow: 0 8px 20px rgba(0, 123, 255, 0.2);
            }

            .footer-text {
                margin-top: 30px;
                font-size: 0.75rem;
                color: var(--text-sub);
            }

            /* Responsive */
            @media (min-width: 400px) {
                .btn-group {
                    flex-direction: row;
                }

                .btn-primary, .btn-secondary {
                    flex: 1;
                }
            }
        </style>
    </head>
    <body>
        <div class="error-container">

            <h2>SmartHome <span style="color: var(--error)">OS</span></h2>
            <span class="subtitle">Đã xảy ra lỗi trong hệ thống</span>

            <!-- Hiển thị thông báo lỗi -->
            <div class="error-message">
                <c:choose>
                    <c:when test="${not empty requestScope.ERROR_MESSAGE}">
                        ${requestScope.ERROR_MESSAGE}
                    </c:when>
                    <c:otherwise>
                        Đã xảy ra lỗi không xác định. Vui lòng thử lại sau.
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Mã lỗi (nếu có) -->
            <div class="error-code">
                Error Code: ERR_${empty requestScope.ERROR_CODE ? '500' : requestScope.ERROR_CODE} | 
                Timestamp: <%= new java.util.Date() %>
            </div>

            <!-- QUAN TRỌNG: Đây là cách đúng để các nút hoạt động -->
            <div class="btn-group">

                <!-- Cách 1: Dùng thẻ <a> với href trực tiếp đến trang login -->
                <a href="login.jsp" class="btn-primary">
                    🔐 Đăng nhập lại
                </a>

                <!-- Cách 2: Dùng form với action trỏ đến MainController -->
                <form action="MainController" method="GET" style="flex: 1; margin: 0;">
                    <input type="hidden" name="action" value="Dashboard">
                    <button type="submit" class="btn-secondary" style="width: 100%;">
                        🏠 Dashboard
                    </button>
                </form>

            </div>

            <div class="footer-text">
                &copy; 2026 SmartHome OS. Secured by Advanced Encryption.
            </div>
        </div>
    </body>
</html>