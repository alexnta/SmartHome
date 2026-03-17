package com.smarthome.controller; 

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "MainController", urlPatterns = {"/MainController"})
public class MainController extends HttpServlet {
    private static final String ERROR_PAGE = "error.jsp";
    private static final String LOGIN_PAGE = "login.jsp";

    private static final String LOGIN_CONTROLLER = "LoginServlet";
    private static final String LOGOUT_CONTROLLER = "LogoutServlet";
    private static final String DASHBOARD_CONTROLLER = "DashboardServlet";

    private static final String HOME_LIST_CONTROLLER = "HomeListServlet";
    private static final String ADD_HOME_CONTROLLER = "AddHomeServlet";
    private static final String EDIT_HOME_CONTROLLER = "EditHomeServlet";
    private static final String TOGGLE_HOME_CONTROLLER = "ToggleHomeServlet";

    private static final String ROOM_LIST_CONTROLLER = "RoomListServlet";
    private static final String ADD_ROOM_CONTROLLER = "AddRoomServlet";
    private static final String EDIT_ROOM_CONTROLLER = "EditRoomServlet";
    private static final String TOGGLE_ROOM_CONTROLLER = "ToggleRoomServlet";
    
    private static final String DEVICE_LIST_CONTROLLER = "DeviceListServlet";
    private static final String ADD_DEVICE_CONTROLLER = "AddDeviceServlet";
    private static final String UPDATE_DEVICE_CONTROLLER = "UpdateDeviceServlet";
    private static final String DELETE_DEVICE_CONTROLLER = "DeleteDeviceServlet";
    private static final String TOGGLE_DEVICE_CONTROLLER = "ToggleDeviceServlet";
    
    private static final String RULE_LIST_CONTROLLER = "RuleListServlet";
    private static final String ADD_RULE_CONTROLLER = "AddRuleServlet";
    private static final String UPDATE_RULE_CONTROLLER = "UpdateRuleServlet";
    
    private static final String ALER_LIST_CONTROLLER = "AlertListServlet";
    private static final String UPDATE_ALERT_STATUS_CONTROLLER = "UpdateAlertStatusServlet";
    
    private static final String EVENT_LOG_CONTROLLER = "EventLogServlet";
    
    private static final String USER_LIST_CONTROLLER = "UserListServlet";
    private static final String ADD_USER_CONTROLLER = "AddUserServlet";
    private static final String EDIT_USER_CONTROLLER = "EditUserServlet";
    private static final String TOGGLE_USER_CONTROLLER = "ToggleUserServlet";
    

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        String url = LOGIN_PAGE;

        try {
            String action = request.getParameter("action");

            if (action == null) {
                url = LOGIN_PAGE;
            }
            else {
                switch (action) {
                    case "Login":
                        url = LOGIN_CONTROLLER;
                        break;
                    case "Logout":
                        url = LOGOUT_CONTROLLER;
                        break;
                    case "Dashboard":
                        url = DASHBOARD_CONTROLLER;
                        break;
                        
                    case "HomeList":
                        url = HOME_LIST_CONTROLLER;
                        break;
                    case "AddHome":
                        url = ADD_HOME_CONTROLLER;
                        break;
                    case "EditHome":
                        url = EDIT_HOME_CONTROLLER;
                        break;
                    case "ToggleHome":
                        url = TOGGLE_HOME_CONTROLLER;
                        break;
                    
                    case "RoomList":
                        url = ROOM_LIST_CONTROLLER;
                        break;
                        case "AddRoom":
                        url = ADD_ROOM_CONTROLLER;
                        break;
                    case "EditRoom":
                        url = EDIT_ROOM_CONTROLLER;
                        break;
                    case "ToggleRoom":
                        url = TOGGLE_ROOM_CONTROLLER;
                        break;
                        
                    case "DeviceList":
                        url = DEVICE_LIST_CONTROLLER;
                        break;
                    case "AddDevice":
                        url = ADD_DEVICE_CONTROLLER;
                        break;
                    case "UpdateDevice":
                        url = UPDATE_DEVICE_CONTROLLER;
                        break;
                    case "DeactivateDevice":
                        url = DELETE_DEVICE_CONTROLLER;
                        break;
                    case "ToggleDevice":
                        url = TOGGLE_DEVICE_CONTROLLER;
                        break;
                        
                    case "RuleList":
                        url = RULE_LIST_CONTROLLER;
                        break;
                    case "AddRule":
                        url = ADD_RULE_CONTROLLER;
                        break;
                    case "UpdateRuleContent":
                    case "ToggleRule":
                        url = UPDATE_RULE_CONTROLLER;
                        break;
                        
                    case "AlertList":
                        url = ALER_LIST_CONTROLLER;
                        break;
                    case "UpdateAlertStatus":
                        url = UPDATE_ALERT_STATUS_CONTROLLER;
                        break;
                        
                    case "EventLog":
                        url = EVENT_LOG_CONTROLLER;
                        break;
                        
                    case "UserList":
                        url = USER_LIST_CONTROLLER;
                        break;
                    case "AddUser":
                        url = ADD_USER_CONTROLLER;
                        break;
                    case "EditUser":
                        url = EDIT_USER_CONTROLLER;
                        break;
                    case "ToggleUser":
                        url = TOGGLE_USER_CONTROLLER;
                        break;
                        
                    default:
                        request.setAttribute("ERROR_MESSAGE", "Chức năng (Action) không được hỗ trợ!");
                        url = ERROR_PAGE;
                        break;
                }
            }
        } catch (Exception e) {
            log("Lỗi tại MainController: " + e.toString());
            request.setAttribute("ERROR_MESSAGE", "Đã xảy ra lỗi hệ thống tại Trạm điều hướng!");
            url = ERROR_PAGE;
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
