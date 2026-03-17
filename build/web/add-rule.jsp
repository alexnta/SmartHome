<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<c:if test="${sessionScope.LOGIN_USER.roleName eq 'View'}">
    <c:redirect url="RuleListServlet"/>
</c:if>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thiết Lập Luật Cảnh Báo - SmartHome OS</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg: #0f172a;
                --card: #1e293b;
                --primary: #bb86fc;
                --secondary: #03dac6;
                --danger: #cf6679;
                --text: #f1f5f9;
                --text-sub: #94a3b8;
                --border: #334155;
                --input-bg: #0f172a;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg);
                color: var(--text);
                margin: 0;
                padding: 40px 20px;
                display: flex;
                justify-content: center;
            }

            .form-container {
                width: 100%;
                max-width: 750px;
            }

            /* Header Section */
            .header-group {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
            }

            .header-group h2 {
                margin: 0;
                font-size: 1.6rem;
                font-weight: 800;
                color: var(--primary);
                letter-spacing: -1px;
            }

            .btn-back {
                background: var(--card);
                color: var(--text);
                text-decoration: none;
                padding: 12px 24px;
                border-radius: 12px;
                font-size: 0.9rem;
                font-weight: 600;
                border: 1px solid var(--border);
                transition: 0.3s;
            }

            .btn-back:hover {
                background: #334155;
                border-color: var(--text-sub);
            }

            /* Main Card */
            .card {
                background: var(--card);
                padding: 40px;
                border-radius: 28px;
                border: 1px solid var(--border);
                box-shadow: 0 25px 60px rgba(0,0,0,0.5);
            }

            .form-section-title {
                color: var(--secondary);
                font-size: 0.9rem;
                text-transform: uppercase;
                letter-spacing: 1.5px;
                margin-bottom: 25px;
                font-weight: 700;
                border-bottom: 1px solid var(--border);
                padding-bottom: 10px;
            }

            .form-group {
                margin-bottom: 25px;
            }

            label {
                display: block;
                margin-bottom: 12px;
                font-size: 0.95rem;
                font-weight: 600;
                color: var(--text);
            }

            .input-field, .select-field {
                width: 100%;
                padding: 15px 20px;
                background: var(--input-bg);
                border: 2px solid var(--border);
                border-radius: 14px;
                color: var(--text);
                font-size: 1rem;
                box-sizing: border-box;
                transition: 0.3s ease;
            }

            .input-field:focus, .select-field:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 4px rgba(187, 134, 252, 0.15);
            }

            /* Tooltip Guide */
            .tip-box {
                background: rgba(187, 134, 252, 0.05);
                border: 1px dashed var(--primary);
                padding: 15px;
                border-radius: 14px;
                margin-top: 10px;
                font-size: 0.85rem;
                color: var(--text-sub);
                line-height: 1.6;
            }

            .tip-box b {
                color: var(--primary);
            }

            .btn-submit {
                width: 100%;
                padding: 18px;
                background: linear-gradient(135deg, var(--primary), #985eff);
                color: #000;
                border: none;
                border-radius: 16px;
                font-size: 1.1rem;
                font-weight: 800;
                cursor: pointer;
                transition: 0.4s;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-top: 20px;
            }

            .btn-submit:hover {
                transform: translateY(-3px);
                box-shadow: 0 15px 30px rgba(187, 134, 252, 0.4);
                filter: brightness(1.1);
            }

            /* Row for side-by-side inputs */
            .flex-row {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 20px;
            }
        </style>
    </head>
    <body>

        <div class="form-container">
            <div class="header-group">
                <h2>➕ THIẾT LẬP LUẬT MỚI</h2>
                <a href="MainController?action=RuleList" class="btn-back">⬅ Quay lại danh sách</a>
            </div>

            <div class="card">
                <form action="MainController" method="POST">
                    <input type="hidden" name="action" value="AddRule">
                    
                    <div class="form-section-title">1. Thông tin cơ bản</div>

                    <div class="form-group">
                        <label>Tên định danh cho luật</label>
                        <input type="text" name="ruleName" class="input-field" 
                               placeholder="Ví dụ: Cảnh báo quên tắt vòi nước phòng tắm" required>
                    </div>

                    <div class="form-section-title">2. Thiết bị & Điều kiện</div>

                    <div class="form-group">
                        <label>Chọn thiết bị áp dụng</label>
                        <select name="deviceId" class="select-field" required>
                            <option value="" disabled selected>-- Chọn thiết bị trong nhà bạn --</option>
                            <c:forEach items="${requestScope.DEVICE_LIST}" var="d">
                                <option value="${d.deviceId}">
                                    ${d.name} (${d.roomName} - ${d.homeName})
                                </option>
                            </c:forEach>
                            <c:if test="${empty requestScope.DEVICE_LIST}">
                                <option value="" disabled>Bạn không có thiết bị nào để thiết lập.</option>
                            </c:if>
                        </select>
                    </div>

                    <div class="flex-row">
                        <div class="form-group">
                            <label>Trạng thái kích hoạt</label>
                            <select name="targetValue" class="select-field">
                                <option value="On">Bật (On)</option>
                                <option value="Running">Đang hoạt động (Running)</option>
                                <option value="Open">Mở (Open)</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Thời gian tối đa (Phút)</label>
                            <input type="number" name="maxMins" class="input-field" 
                                   min="1" value="30" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Mức độ khẩn cấp</label>
                        <select name="severity" class="select-field">
                            <option value="Info" style="color: #38bdf8;">🔵 Thông tin (Info)</option>
                            <option value="Warning" style="color: var(--warning);" selected>🟡 Cảnh báo (Warning)</option>
                            <option value="Critical" style="color: var(--danger);">🔴 Nguy cấp (Critical)</option>
                        </select>
                    </div>

                    <div class="tip-box">
                        <b>💡 Cơ chế hoạt động:</b> Hệ thống sẽ tự động quét và tạo Cảnh báo nếu thiết bị bạn chọn duy trì trạng thái <b>Bật/Mở</b> liên tục vượt quá số phút quy định.
                    </div>

                    <button type="submit" class="btn-submit">KÍCH HOẠT LUẬT CẢNH BÁO</button>

                </form>
            </div>
        </div>

    </body>
</html>