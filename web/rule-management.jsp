<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%-- Kiểm tra đăng nhập --%>
<c:if test="${empty sessionScope.LOGIN_USER}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản Lý Luật Cảnh Báo - SmartHome</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
        <style>
            :root {
                --bg-dark: #0f172a;
                --card-dark: #1e293b;
                --border-dark: #334155;
                --text-main: #f1f5f9;
                --text-sub: #94a3b8;
                --primary: #bb86fc;
                --success: #03dac6;
                --warning: #ffb74d;
                --danger: #cf6679;
                --view-bg: #0f172a;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg-dark);
                margin: 0;
                padding: 30px;
                color: var(--text-main);
            }

            .main-container {
                max-width: 1400px;
                margin: 0 auto;
            }

            /* Navigation Bar */
            .nav-bar {
                background: var(--card-dark);
                padding: 25px 35px;
                border-radius: 16px;
                margin-bottom: 30px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                border: 1px solid var(--border-dark);
                box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            }

            .nav-title h2 {
                margin: 0;
                font-weight: 800;
                letter-spacing: -1px;
                color: var(--primary);
            }
            .nav-title p {
                margin: 5px 0 0;
                font-size: 0.85rem;
                color: var(--text-sub);
            }

            .btn-group {
                display: flex;
                gap: 12px;
            }

            .btn-home {
                background: #334155;
                color: var(--text-main);
                text-decoration: none;
                padding: 12px 20px;
                border-radius: 10px;
                font-weight: 600;
                font-size: 0.9rem;
                transition: 0.3s;
                border: 1px solid var(--border-dark);
            }

            .btn-home:hover {
                background: #475569;
            }

            .btn-add {
                background: linear-gradient(135deg, var(--success), #018786);
                color: #000;
                border: none;
            }

            /* Table Styling */
            .rule-table {
                width: 100%;
                border-collapse: separate;
                border-spacing: 0 12px;
            }
            th {
                text-align: left;
                color: var(--text-sub);
                font-size: 0.75rem;
                text-transform: uppercase;
                padding: 15px;
                letter-spacing: 1px;
            }
            td {
                padding: 20px 15px;
                background-color: var(--card-dark);
                border-top: 1px solid var(--border-dark);
                border-bottom: 1px solid var(--border-dark);
            }

            tr td:first-child {
                border-radius: 14px 0 0 14px;
                border-left: 1px solid var(--border-dark);
            }
            tr td:last-child {
                border-radius: 0 14px 14px 0;
                border-right: 1px solid var(--border-dark);
            }

            /* Action Elements */
            .json-input {
                width: 100%;
                background: var(--bg-dark);
                border: 1.5px solid var(--border-dark);
                color: var(--success);
                padding: 10px;
                border-radius: 8px;
                font-family: 'JetBrains Mono', 'Courier New', monospace;
                font-size: 0.85rem;
            }

            /* View Mode Style */
            .view-only-box {
                background: var(--view-bg);
                padding: 10px;
                border-radius: 8px;
                border: 1px dashed var(--border-dark);
                font-family: monospace;
                font-size: 0.85rem;
                color: var(--text-sub);
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .badge {
                padding: 5px 12px;
                border-radius: 8px;
                font-size: 0.7rem;
                font-weight: 800;
            }
            .badge-active {
                background: rgba(3, 218, 198, 0.1);
                color: var(--success);
                border: 1px solid var(--success);
            }
            .badge-inactive {
                background: rgba(207, 102, 121, 0.1);
                color: var(--danger);
                border: 1px solid var(--danger);
            }

            .btn-save {
                background: var(--success);
                color: #000;
                border: none;
                padding: 10px 18px;
                border-radius: 8px;
                font-weight: 700;
                cursor: pointer;
            }
            .btn-toggle {
                background: var(--warning);
                color: #000;
                text-decoration: none;
                padding: 10px 18px;
                border-radius: 8px;
                font-weight: 700;
                font-size: 0.8rem;
            }

            .empty-msg {
                text-align: center;
                padding: 60px;
                color: var(--text-sub);
                font-style: italic;
                background: var(--card-dark);
                border-radius: 16px;
            }
        </style>
    </head>
    <body>

        <div class="main-container">
            <%-- PHÂN QUYỀN: View sẽ bị gán canEdit = false --%>
            <c:set var="role" value="${sessionScope.LOGIN_USER.roleName}"/>
            <c:set var="canEdit" value="${role ne 'View' && (role eq 'Admin' || role eq 'Homeowner' || role eq 'Technician')}"/>

            <div class="nav-bar">
                <div class="nav-title">
                    <h2>⚙️ QUẢN LÝ LUẬT HỆ THỐNG</h2>
                    <p>Vai trò hiện tại: <b>${role}</b></p>
                </div>
                <div class="btn-group">
                    <c:if test="${canEdit}">
                        <a href="MainController?action=AddRule" class="btn-home btn-add">➕ THÊM LUẬT MỚI</a>
                    </c:if>
                    <a href="DashboardServlet" class="btn-home">🏠 DASHBOARD</a>
                </div>
            </div>

            <table class="rule-table">
                <thead>
                    <tr>
                        <th style="width: 20%">Thông tin Luật</th>
                        <th style="width: 15%">Ngôi Nhà</th>
                        <th style="width: 35%">Cấu hình điều kiện</th>
                        <th style="width: 12%">Trạng thái</th>
                        <th style="width: 18%">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty requestScope.RULE_LIST}">
                            <c:forEach items="${requestScope.RULE_LIST}" var="r">
                                <tr>
                                    <td>
                                        <div style="font-weight: 700; font-size: 1rem;">${r.ruleName}</div>
                                        <div style="font-size: 0.75rem; color: var(--text-sub); margin-top: 4px;">
                                            Mức độ: <span style="color: ${r.severity eq 'Critical' ? 'var(--danger)' : 'var(--warning)'}">${r.severity}</span>
                                        </div>
                                    </td>
                                    <td style="color: var(--primary); font-weight: 700;">
                                        📍 ${not empty r.homeName ? r.homeName : 'Hệ thống'}
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${canEdit}">
                                                <form action="MainController" method="POST" id="form-${r.ruleId}">
                                                    <input type="hidden" name="ruleId" value="${r.ruleId}">
                                                    <input type="hidden" name="action" value="UpdateRuleContent">
                                                    <input type="text" name="conditionJson" class="json-input" value='${r.conditionJson}'>
                                                </form>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="view-only-box">
                                                    <span>🔒</span> <span>${r.conditionJson}</span>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <span class="badge ${r.isActive ? 'badge-active' : 'badge-inactive'}">
                                            ${r.isActive ? 'ĐANG CHẠY' : 'TẠM DỪNG'}
                                        </span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${canEdit}">
                                                <div style="display: flex; gap: 8px;">
                                                    <button type="submit" form="form-${r.ruleId}" class="btn-save">LƯU</button>
                                                    <a href="MainController?ruleId=${r.ruleId}&action=ToggleRule&currentStatus=${r.isActive}" class="btn-toggle">ĐỔI</a>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: var(--text-sub); font-size: 0.85rem; font-style: italic;">Chế độ chỉ xem</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="5" class="empty-msg">Hiện chưa có quy tắc nào được thiết lập cho khu vực này.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </body>
</html>