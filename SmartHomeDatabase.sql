﻿-- 1. Tạo Database (Nếu chưa có) 05/02
CREATE DATABASE SmartHomeDB;
GO
USE SmartHomeDB;
GO

-- =============================================
-- PHẦN 1: QUẢN LÝ NGƯỜI DÙNG VÀ PHÂN QUYỀN
-- =============================================

-- 2. Bảng Roles (Vai trò)
-- Mục đích: Định nghĩa các quyền hạn trong hệ thống (Admin, Owner,...)
CREATE TABLE Roles (
    role_id INT IDENTITY(1,1) PRIMARY KEY, -- Tự động tăng
    role_name NVARCHAR(50) NOT NULL UNIQUE, -- Tên vai trò (Admin, Viewer...)
    description NVARCHAR(200) -- Mô tả thêm
);
GO

-- 3. Bảng Users (Người dùng)
-- Mục đích: Lưu thông tin đăng nhập và cá nhân
CREATE TABLE Users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE, -- Tên đăng nhập (không dấu)
    password VARCHAR(255) NOT NULL, -- Mật khẩu (Nên lưu Hash, demo có thể lưu plain text tạm)
    full_name NVARCHAR(100), -- Tên hiển thị (có dấu tiếng Việt)
    email VARCHAR(100),
    status BIT DEFAULT 1, -- 1: Active (Hoạt động), 0: Inactive (Bị khóa)
    created_at DATETIME DEFAULT GETDATE() -- Thời điểm tạo tài khoản
);
GO

-- 4. Bảng UserRole (Bảng trung gian)
-- Mục đích: Gán người dùng vào vai trò (Theo thiết kế mục 9.1 [73])
CREATE TABLE UserRole (
    user_id INT NOT NULL,
    role_id INT NOT NULL,
    assigned_at DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (user_id, role_id), -- Khóa chính kép
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES Roles(role_id) ON DELETE CASCADE
);
GO

-- =============================================
-- PHẦN 2: QUẢN LÝ NHÀ (HOME)
-- =============================================

-- 5. Bảng Home (Ngôi nhà)
-- Mục đích: Quản lý thông tin căn nhà cần giám sát [75]
CREATE TABLE Home (
    home_id INT IDENTITY(1,1) PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE, -- Mã nhà (Ví dụ: H01, H02) để dễ tìm kiếm
    name NVARCHAR(100) NOT NULL, -- Tên gợi nhớ (Nhà Cầu Giấy, Nhà nghỉ dưỡng...)
    address_text NVARCHAR(255), -- Địa chỉ cụ thể
    status NVARCHAR(20) DEFAULT 'Active', -- Trạng thái: Active, Maintenance, Inactive
    owner_user_id INT, -- Ai là chủ nhà này? (FK liên kết sang Users)
    created_at DATETIME DEFAULT GETDATE(),
    
    FOREIGN KEY (owner_user_id) REFERENCES Users(user_id)
);
GO

-- =============================================
-- PHẦN 3: QUẢN LÝ KHÔNG GIAN (ROOM)
-- =============================================

CREATE TABLE Room (
    room_id INT IDENTITY(1,1) PRIMARY KEY,
    home_id INT NOT NULL,
    name NVARCHAR(100) NOT NULL, -- Tên phòng (Phòng ngủ Master, Bếp...)
    floor INT DEFAULT 1, -- Số tầng (1, 2, 3...)
    room_type NVARCHAR(50), -- Loại phòng: LivingRoom, BedRoom, Kitchen, BathRoom
    status NVARCHAR(20) DEFAULT 'Active',
    created_at DATETIME DEFAULT GETDATE(),
    
    FOREIGN KEY (home_id) REFERENCES Home(home_id) ON DELETE CASCADE
);
GO

-- =============================================
-- PHẦN 4: QUẢN LÝ THIẾT BỊ (DEVICE)
-- =============================================

CREATE TABLE Device (
    device_id INT IDENTITY(1,1) PRIMARY KEY,
    room_id INT, -- Thiết bị có thể chưa gán vào phòng nào (NULL)
    name NVARCHAR(100) NOT NULL, -- Tên gợi nhớ (Đèn trần, Cảm biến cửa chính)
    
    -- Quan trọng: Loại thiết bị để phân chia logic xử lý [78]
    -- Giá trị dự kiến: 'DoorSensor', 'SmartLock', 'LightSwitch', 'SmartLight'
    device_type VARCHAR(50) NOT NULL, 
    
    serial_no VARCHAR(50) UNIQUE, -- Mã seri phần cứng (giả lập)
    vendor VARCHAR(50), -- Hãng sản xuất (Xiaomi, Tuya, Samsung...)
    
    -- Trạng thái: 'On', 'Off', 'Locked', 'Unlocked', 'Open', 'Closed'
    -- Hoặc trạng thái kết nối: 'Active', 'Offline', 'Error'
    -- Ở đây ta dùng status để lưu trạng thái hoạt động chính
    status NVARCHAR(50) DEFAULT 'Off', 
    
    -- Thời điểm cuối cùng thiết bị gửi tín hiệu. 
    -- Dùng để phát hiện thiết bị Offline (Device Health) [89]
    last_seen_ts DATETIME DEFAULT GETDATE(),
    
    is_active BIT DEFAULT 1, -- 1: Đang sử dụng, 0: Đã gỡ bỏ
    created_at DATETIME DEFAULT GETDATE(),
    
    FOREIGN KEY (room_id) REFERENCES Room(room_id) ON DELETE SET NULL
);
GO

-- =============================================
-- PHẦN 5: NGỮ CẢNH NHÀ (HOME MODE)
-- =============================================

 



-- =============================================
-- PHẦN 6. BẢNG RULE (LUẬT CẢNH BÁO)
-- =============================================
CREATE TABLE [Rule] (
    rule_id INT IDENTITY(1,1) PRIMARY KEY,
    home_id INT,
    rule_name NVARCHAR(100), -- VD: Cảnh báo mở cửa quá lâu
    
    -- Loại trigger: 'Schedule' (Theo giờ), 'Event' (Theo sự kiện), 'Threshold' (Ngưỡng)
    trigger_type VARCHAR(50), 
    
    -- Điều kiện (Lưu JSON để linh hoạt hoặc text đơn giản)
    -- VD: {"duration": 10, "unit": "minute"}
    condition_json NVARCHAR(MAX), 
    
    severity NVARCHAR(20) DEFAULT 'Warning', -- Info, Warning, Critical
    is_active BIT DEFAULT 1,
    created_at DATETIME DEFAULT GETDATE(),
    
    FOREIGN KEY (home_id) REFERENCES Home(home_id)
);
GO

-- =============================================
-- PHẦN 7. BẢNG EVENT LOG (NHẬT KÝ SỰ KIỆN)
-- =============================================
CREATE TABLE EventLog (
    event_id BIGINT IDENTITY(1,1) PRIMARY KEY, -- Dùng BIGINT vì bảng này sẽ rất lớn
    device_id INT NOT NULL,
    
    -- Loại sự kiện: DoorOpen, DoorClose, LightOn, LightOff, Heartbeat...
    event_type VARCHAR(50), 
    
    event_value NVARCHAR(50), -- Giá trị (nếu có)
    ts DATETIME DEFAULT GETDATE(), -- Thời điểm xảy ra (Timestamp)
    
    FOREIGN KEY (device_id) REFERENCES Device(device_id)
);

-- Tạo Index để tìm kiếm nhanh theo thời gian và thiết bị (Yêu cầu bài toán [87])
CREATE INDEX IDX_EventLog_Device_Time ON EventLog(device_id, ts);
GO

-- =============================================
-- PHẦN 8. BẢNG ALERT (CẢNH BÁO) & ALERT ACTION
-- =============================================
CREATE TABLE Alert (
    alert_id INT IDENTITY(1,1) PRIMARY KEY,
    home_id INT,
    device_id INT,
    rule_id INT, -- Vi phạm luật nào?
    
    alert_type NVARCHAR(50), -- Security, Safety, Energy, DeviceHealth
    severity NVARCHAR(20), -- Critical, Warning
    status NVARCHAR(20) DEFAULT 'Open', -- Open, Assigned, Resolved, Closed
    message NVARCHAR(255),
    
    start_ts DATETIME, -- Thời điểm bắt đầu sự cố
    end_ts DATETIME,   -- Thời điểm kết thúc (nếu đã xong)
    
    created_at DATETIME DEFAULT GETDATE(),
    
    FOREIGN KEY (home_id) REFERENCES Home(home_id),
    FOREIGN KEY (device_id) REFERENCES Device(device_id),
    FOREIGN KEY (rule_id) REFERENCES [Rule](rule_id)
);

CREATE TABLE AlertAction (
    action_id INT IDENTITY(1,1) PRIMARY KEY,
    alert_id INT,
    actor_user_id INT, -- Ai là người thực hiện?
    action_type NVARCHAR(50), -- Acknowledge, Fix, Comment, Close
    note NVARCHAR(255),
    action_ts DATETIME DEFAULT GETDATE(),
    
    FOREIGN KEY (alert_id) REFERENCES Alert(alert_id) ON DELETE CASCADE,
    FOREIGN KEY (actor_user_id) REFERENCES Users(user_id)
);
GO

