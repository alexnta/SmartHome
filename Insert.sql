-- ==========================================
-- BƯỚC 1: TẠO VAI TRÒ (Bảng Ông Nội)
-- ==========================================
INSERT INTO Roles (role_name, description) VALUES 
('Admin', N'Quản trị viên toàn hệ thống'),
('Homeowner', N'Chủ nhà, quản lý thiết bị cá nhân'), -- Đã sửa lỗi dấu chấm phẩy tại đây
('Technician', N'Thợ sửa chữa'),
('Viewer', N'Người xem, người trong gia đình');
GO

-- ==========================================
-- BƯỚC 2: TẠO NGƯỜI DÙNG (Bảng Cha)
-- ==========================================
INSERT INTO Users (username, password, full_name, email, status) VALUES 
('admin', '123', N'Trùm Cuối SmartHome', 'admin@smarthome.vn', 1),
('chu_nha_1', '123', N'Nguyễn Văn A', 'nva@gmail.com', 1),
('chu_nha_2', '123', N'Trần Thị B', 'ttb@gmail.com', 1);
GO

-- ==========================================
-- BƯỚC 3: GÁN QUYỀN CHO NGƯỜI DÙNG (Bảng Trung gian)
-- ==========================================
INSERT INTO UserRole (user_id, role_id) VALUES 
(1, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Admin')),
(2, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Homeowner')), 
(3, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Homeowner'));
GO

-- ==========================================
-- BƯỚC 4: TẠO 5 NGÔI NHÀ (Bảng Con của Users)
-- ==========================================
INSERT INTO Home (code, name, address_text, status, owner_user_id) VALUES 
('H001', N'Biệt thự Vinhomes Riverside', N'Khu Hoa Lan, Long Biên', 'Active', 2), 
('H002', N'Căn hộ Landmark 81', N'Tầng 45, Vinhomes Central Park', 'Active', 2), 
('H003', N'Nhà vườn Đà Lạt', N'Đường Mai Anh Đào, Đà Lạt', 'Active', 3), 
('H004', N'Căn hộ Studio D''Capitale', N'Trần Duy Hưng, Hà Nội', 'Active', 3), 
('H005', N'Nhà phố Sala', N'Khu đô thị Sala, TP.Thủ Đức', 'Inactive', 2); 
GO

-- ==========================================
-- BƯỚC 5: TẠO 5 CĂN PHÒNG ĐẦU TIÊN (Bảng Cháu)
-- ==========================================
INSERT INTO Room (home_id, name, floor, room_type) VALUES 
(1, N'Phòng Khách Hiện Đại', 1, 'LivingRoom'), 
(1, N'Phòng Bếp & Ăn', 1, 'Kitchen'),        
(2, N'Phòng Ngủ Master', 45, 'BedRoom'),     
(3, N'Sảnh Đón Khách', 0, 'LivingRoom'),     
(4, N'Không Gian Chung', 12, 'LivingRoom');  
GO

-- ==========================================
-- BƯỚC 6: THÊM 5 NGÔI NHÀ TIẾP THEO 
-- ==========================================
INSERT INTO Home (code, name, address_text, status, owner_user_id) VALUES 
('H006', N'Nhà thông minh Duy Tân', N'Ngõ 11 Duy Tân, Cầu Giấy', 'Active', 2),
('H007', N'Chung cư Ocean Park', N'Khu Sapphire 2, Gia Lâm', 'Active', 3),
('H008', N'Kho xưởng Tân Bình', N'KCN Tân Bình, Tân Phú', 'Maintenance', 2), 
('H009', N'Penthouse Hồ Tây', N'Đường Thanh Niên, Tây Hồ', 'Active', 3),
('H010', N'Villa Phú Quốc', N'Bãi Khem, An Thới', 'Active', 2);
GO

-- ==========================================
-- BƯỚC 7: THÊM 16 CĂN PHÒNG ĐA DẠNG 
-- ==========================================
INSERT INTO Room (home_id, name, floor, room_type) VALUES 
(1, N'Phòng Tắm Master', 2, 'BathRoom'),
(2, N'Ban Công Ngắm Cảnh', 45, 'Balcony'),
(3, N'Khu Vực Bếp Lò', 0, 'Kitchen'),        
(4, N'Phòng Ngủ Cỏ Lau', 12, 'BedRoom'),
(5, N'Gara Ô tô', 0, 'Garage'),              
(5, N'Phòng Bếp', 1, 'Kitchen'),
(6, N'Phòng Khách TT', 1, 'LivingRoom'),
(6, N'Phòng Máy Chủ (Server)', 2, 'WorkRoom'),
(7, N'Phòng Khách', 8, 'LivingRoom'),
(7, N'Phòng Ngủ Master', 8, 'BedRoom'),
(8, N'Xưởng Chính', 0, 'Factory'),           
(8, N'Văn Phòng Điều Hành', 1, 'WorkRoom'), 
(9, N'Siêu Phòng Khách', 30, 'LivingRoom'),
(9, N'Bếp Đảo Tiệc', 30, 'Kitchen'),
(10, N'Phòng Khách Mở', 1, 'LivingRoom'),
(10, N'Phòng Ngủ View Biển', 2, 'BedRoom');
GO

-- ==========================================
-- BƯỚC 8: THÊM 2 CHỦ NHÀ & 1 ADMIN MỚI
-- ==========================================
INSERT INTO Users (username, password, full_name, email, status) VALUES 
('chu_nha_3', '123', N'Lê Hoàng C', 'lhc@gmail.com', 1),
('chu_nha_4', '123', N'Phạm Thu D', 'ptd@gmail.com', 1),
('admin_minh', '123', N'Hoàng Quang Minh', 'minh.hq@smarthome.vn', 1);

INSERT INTO UserRole (user_id, role_id) VALUES 
((SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_3'), (SELECT TOP 1 role_id FROM Roles WHERE role_name='Homeowner')),
((SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_4'), (SELECT TOP 1 role_id FROM Roles WHERE role_name='Homeowner')),
((SELECT TOP 1 user_id FROM Users WHERE username = 'admin_minh'), (SELECT TOP 1 role_id FROM Roles WHERE role_name='Admin'));

PRINT N'Đã thêm Chủ nhà và Admin mới thành công!';
GO

-- ==========================================
-- BƯỚC 9: THÊM NGƯỜI DÙNG KỸ THUẬT VIÊN & NGƯỜI XEM
-- Lỗi DECLARE @LastID đã được khắc phục ở đây
-- ==========================================
DECLARE @LastID INT;

-- Kỹ thuật viên
INSERT INTO Users (username, password, full_name, email, status) VALUES ('tech_son', '123', N'Trần Hồng Sơn', 'son.tech@smarthome.vn', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Technician'));

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tech_dung', '123', N'Lê Tiến Dũng', 'dung.tech@smarthome.vn', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Technician'));

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tech_an', '123', N'Đỗ Bình An', 'an.tech@smarthome.vn', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Technician'));

-- Người xem
INSERT INTO Users (username, password, full_name, email, status) VALUES ('view_khanh', '123', N'Đặng Quốc Khánh', 'khanh.dq@gmail.com', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Viewer'));

INSERT INTO Users (username, password, full_name, email, status) VALUES ('view_ngoc', '123', N'Phan Bảo Ngọc', 'ngoc.pb@gmail.com', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Viewer'));

INSERT INTO Users (username, password, full_name, email, status) VALUES ('view_tu', '123', N'Nguyễn Anh Tú', 'tu.na@gmail.com', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Viewer'));

INSERT INTO Users (username, password, full_name, email, status) VALUES ('view_ha', '123', N'Hoàng Thu Hà', 'ha.ht@gmail.com', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Viewer'));

INSERT INTO Users (username, password, full_name, email, status) VALUES ('view_thinh', '123', N'Bùi Đức Thịnh', 'thinh.bd@gmail.com', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Viewer'));

INSERT INTO Users (username, password, full_name, email, status) VALUES ('view_linh', '123', N'Trương Mỹ Linh', 'linh.tm@gmail.com', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Viewer'));

INSERT INTO Users (username, password, full_name, email, status) VALUES ('view_quan', '123', N'Vũ Minh Quân', 'quan.vm@gmail.com', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Viewer'));

INSERT INTO Users (username, password, full_name, email, status) VALUES ('view_yen', '123', N'Ngô Hải Yến', 'yen.nh@gmail.com', 1);
SET @LastID = SCOPE_IDENTITY();
INSERT INTO UserRole (user_id, role_id) VALUES (@LastID, (SELECT TOP 1 role_id FROM Roles WHERE role_name='Viewer'));
GO

-- ==========================================
-- BƯỚC 10: THÊM 10 NGÔI NHÀ MỚI (Mã từ H011 đến H020)
-- ==========================================
INSERT INTO Home (code, name, address_text, status, owner_user_id) VALUES 
('H011', N'Nhà phố Vạn Phúc', N'KĐT Vạn Phúc, TP. Thủ Đức', 'Active', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_3')),
('H012', N'Chung cư Masteri', N'Thảo Điền, Quận 2, TP.HCM', 'Active', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_3')),
('H015', N'Căn hộ Sunrise City', N'Nguyễn Hữu Thọ, Quận 7', 'Inactive', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_3')),
('H013', N'Biệt thự Ecopark', N'KĐT Ecopark, Hưng Yên', 'Active', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_4')),
('H014', N'Nhà vườn Ba Vì', N'Xã Vân Hòa, Ba Vì, Hà Nội', 'Active', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_4')),
('H018', N'Biệt thự đồi Monaco', N'Hạ Long, Quảng Ninh', 'Maintenance', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_4')),
('H016', N'Nhà ngõ Khâm Thiên', N'Ngõ Thổ Quan, Đống Đa, HN', 'Active', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_1')),
('H019', N'Nhà liền kề Gamuda', N'Yên Sở, Hoàng Mai, HN', 'Active', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_1')), 
('H017', N'Căn hộ chung cư Giai Việt', N'Tạ Quang Bửu, Quận 8', 'Active', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_2')),
('H020', N'Căn hộ nghỉ dưỡng', N'Nha Trang, Khánh Hòa', 'Active', (SELECT TOP 1 user_id FROM Users WHERE username = 'chu_nha_2'));

PRINT N'Đã thêm 10 Ngôi nhà mới thành công!';
GO

-- ==========================================
-- BƯỚC 11: THÊM 15 PHÒNG CHO CÁC NGÔI NHÀ MỚI (Từ H011 - H020)
-- ==========================================
INSERT INTO Room (home_id, name, floor, room_type) VALUES 
((SELECT TOP 1 home_id FROM Home WHERE code = 'H011'), N'Phòng Khách Tầng 1', 1, 'LivingRoom'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H011'), N'Phòng Bếp', 1, 'Kitchen'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H011'), N'Phòng Ngủ Master', 2, 'BedRoom'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H012'), N'Không Gian Chung', 18, 'LivingRoom'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H012'), N'Phòng Ngủ Nhỏ', 18, 'BedRoom'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H013'), N'Sảnh Chính', 1, 'LivingRoom'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H013'), N'Phòng Ăn Lớn', 1, 'Kitchen'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H013'), N'Phòng Đọc Sách', 2, 'WorkRoom'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H013'), N'Ban Công BBQ', 2, 'Balcony'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H014'), N'Phòng Khách Gỗ', 1, 'LivingRoom'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H014'), N'Nhà Kho Nông Cụ', 0, 'Storage'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H016'), N'Phòng Khách Nhỏ', 1, 'LivingRoom'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H016'), N'Phòng Ngủ Tầng 2', 2, 'BedRoom'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H019'), N'Gara Ô tô', 0, 'Garage'),
((SELECT TOP 1 home_id FROM Home WHERE code = 'H019'), N'Phòng Giải Trí', 3, 'Entertainment');

PRINT N'Đã thêm 15 Căn phòng mới thành công!';
GO

-- ==========================================
-- BƯỚC 12: LẮP ĐẶT 40 THIẾT BỊ 
-- ==========================================
INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status) VALUES 
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H001' AND r.name=N'Phòng Khách Hiện Đại'), N'Đèn trần chính', 'SmartLight', 'SL-H1-001', 'Philips Hue', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H001' AND r.name=N'Phòng Khách Hiện Đại'), N'Khóa cửa vân tay', 'SmartLock', 'LK-H1-002', 'Xiaomi', 'Locked'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H001' AND r.name=N'Phòng Bếp & Ăn'), N'Cảm biến khói bếp', 'Sensor', 'SS-H1-003', 'Tuya', 'Active'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H001' AND r.name=N'Phòng Tắm Master'), N'Công tắc bình nóng lạnh', 'LightSwitch', 'SW-H1-004', 'Sonoff', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H002' AND r.name=N'Phòng Ngủ Master'), N'Đèn ngủ thông minh', 'SmartLight', 'SL-H2-005', 'Yeelight', 'On'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H002' AND r.name=N'Ban Công Ngắm Cảnh'), N'Đèn hắt ban công', 'SmartLight', 'SL-H2-006', 'Philips Hue', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H003' AND r.name=N'Sảnh Đón Khách'), N'Cảm biến mở cửa chính', 'DoorSensor', 'DS-H3-007', 'Aqara', 'Closed'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H003' AND r.name=N'Khu Vực Bếp Lò'), N'Đèn sưởi', 'SmartLight', 'SL-H3-008', 'Tuya', 'On'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H004' AND r.name=N'Không Gian Chung'), N'Công tắc đèn tổng', 'LightSwitch', 'SW-H4-009', 'Xiaomi', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H004' AND r.name=N'Phòng Ngủ Cỏ Lau'), N'Đèn rọi tranh', 'SmartLight', 'SL-H4-010', 'Philips Hue', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H005' AND r.name=N'Gara Ô tô'), N'Cửa cuốn Gara', 'SmartLock', 'LK-H5-011', 'Austdoor', 'Locked'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H005' AND r.name=N'Phòng Bếp'), N'Đèn Led tủ bếp', 'SmartLight', 'SL-H5-012', 'Yeelight', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H006' AND r.name=N'Phòng Khách TT'), N'Đèn chùm trung tâm', 'SmartLight', 'SL-H6-013', 'Tuya', 'On'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H006' AND r.name=N'Phòng Máy Chủ (Server)'), N'Khóa từ cửa Server', 'SmartLock', 'LK-H6-014', 'Yale', 'Locked'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H006' AND r.name=N'Phòng Máy Chủ (Server)'), N'Cảm biến mở cửa', 'DoorSensor', 'DS-H6-015', 'Aqara', 'Closed'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H008' AND r.name=N'Xưởng Chính'), N'Đèn pha LED Xưởng', 'SmartLight', 'SL-H8-016', 'Rạng Đông', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H008' AND r.name=N'Văn Phòng Điều Hành'), N'Công tắc điều hòa', 'LightSwitch', 'SW-H8-017', 'Sonoff', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H009' AND r.name=N'Siêu Phòng Khách'), N'Hệ thống LED quầy bar', 'SmartLight', 'SL-H9-018', 'Philips Hue', 'On'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H010' AND r.name=N'Phòng Khách Mở'), N'Cảm biến cửa lùa', 'DoorSensor', 'DS-H10-019', 'Aqara', 'Closed'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H010' AND r.name=N'Phòng Ngủ View Biển'), N'Công tắc rèm cửa', 'LightSwitch', 'SW-H10-020', 'Tuya', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H011' AND r.name=N'Phòng Khách Tầng 1'), N'Đèn âm trần', 'SmartLight', 'SL-H11-021', 'Rạng Đông', 'On'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H011' AND r.name=N'Phòng Bếp'), N'Cảm biến nước rò rỉ', 'Sensor', 'SS-H11-022', 'Aqara', 'Active'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H011' AND r.name=N'Phòng Ngủ Master'), N'Rèm cửa tự động', 'SmartCurtain', 'SC-H11-023', 'Tuya', 'Closed'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H012' AND r.name=N'Không Gian Chung'), N'Điều hòa trung tâm', 'AC-Controller', 'AC-H12-024', 'Samsung', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H012' AND r.name=N'Phòng Ngủ Nhỏ'), N'Đèn đổi màu RGB', 'SmartLight', 'SL-H12-025', 'Yeelight', 'On'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H013' AND r.name=N'Sảnh Chính'), N'Chuông cửa có hình', 'VideoBell', 'VB-H13-026', 'Hikvision', 'Online'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H013' AND r.name=N'Phòng Ăn Lớn'), N'Đèn thả bàn ăn', 'SmartLight', 'SL-H13-027', 'Philips Hue', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H013' AND r.name=N'Phòng Đọc Sách'), N'Đèn bàn bảo vệ mắt', 'SmartLight', 'SL-H13-028', 'Xiaomi', 'On'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H014' AND r.name=N'Phòng Khách Gỗ'), N'Cảm biến chuyển động', 'MotionSensor', 'MS-H14-029', 'Aqara', 'Detected'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H014' AND r.name=N'Nhà Kho Nông Cụ'), N'Ổ cắm thông minh', 'SmartPlug', 'SP-H14-030', 'Sonoff', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H016' AND r.name=N'Phòng Khách Nhỏ'), N'Loa thông minh', 'SmartSpeaker', 'SS-H16-031', 'Google', 'Online'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H017'), N'Hệ thống báo cháy', 'FireAlarm', 'FA-H17-032', 'Honeywell', 'Active'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H018'), N'Đèn hồ bơi', 'SmartLight', 'SL-H18-033', 'Pentair', 'Off'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H019' AND r.name=N'Gara Ô tô'), N'Cảm biến CO2 Gara', 'Sensor', 'SS-H19-034', 'Tuya', 'Normal'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H019' AND r.name=N'Phòng Giải Trí'), N'Đèn nền TV Ambilight', 'SmartLight', 'SL-H19-035', 'Philips', 'On'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H020'), N'Khóa thẻ từ khách sạn', 'SmartLock', 'LK-H20-036', 'Adel', 'Locked'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H011'), N'Wifi Router Smart', 'Gateway', 'GW-H11-037', 'TP-Link', 'Online'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H013'), N'Robot hút bụi', 'Vacuum', 'VC-H13-038', 'Roborock', 'Charging'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H009'), N'Máy lọc không khí', 'AirPurifier', 'AP-H9-039', 'Dyson', 'On'),
((SELECT TOP 1 r.room_id FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.code='H007'), N'Camera ban công', 'Camera', 'CAM-H7-040', 'Ezviz', 'Recording');

PRINT N'Đã lắp đặt tổng cộng 40 Thiết bị thông minh!';
GO

-- Thực thi các lệnh test xóa thiết bị
DELETE FROM Device WHERE serial_no IN ('SS-H19-034', 'VC-H13-038', 'CAM-H7-040');
DELETE FROM Device WHERE serial_no = 'MS-H14-029';
GO

-- ==========================================
-- BƯỚC 13: NẠP NHẬT KÝ SỰ KIỆN (EVENTLOG) & CẢNH BÁO (ALERT)
-- (Sử dụng TOP 1 để đảm bảo tính an toàn cho subquery)
-- ==========================================
INSERT INTO EventLog (device_id, event_type, event_value, ts) VALUES 
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'SL-H1-001'), 'LightOn', 'Brightness: 80%', GETDATE() - 0.1),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'LK-H1-002'), 'DoorUnlocked', N'User: Nguyễn Văn A', GETDATE() - 0.2),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'SS-H1-003'), 'Heartbeat', 'Normal', GETDATE()),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'SL-H2-005'), 'LightOff', 'Manual', GETDATE() - 0.5),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'SL-H2-006'), 'Heartbeat', 'Online', GETDATE()),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'DS-H3-007'), 'DoorOpen', 'Alert', GETDATE() - 1),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'SL-H3-008'), 'LightOn', 'Auto', GETDATE() - 0.8),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'LK-H6-014'), 'DoorLocked', 'System', GETDATE() - 2),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'DS-H6-015'), 'DoorClosed', 'Normal', GETDATE() - 1.5),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'LK-H6-014'), 'Heartbeat', 'Encrypted', GETDATE()),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'SL-H11-021'), 'LightOn', 'Schedule', GETDATE() - 0.3),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'SS-H11-022'), 'LeakDetected', 'CRITICAL', GETDATE() - 0.05),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'SL-H9-018'), 'ColorChanged', 'Blue', GETDATE() - 0.4),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'AP-H9-039'), 'AirQuality', 'Good (AQI: 12)', GETDATE()),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'VB-H13-026'), 'Heartbeat', 'Online', GETDATE()),
((SELECT TOP 1 device_id FROM Device WHERE serial_no = 'GW-H11-037'), 'Heartbeat', 'Signal: 95%', GETDATE());
-- Đã bỏ qua bản ghi cho CAM-H7-040 vì đã bị test Delete ở trên

INSERT INTO Alert (home_id, device_id, alert_type, severity, status, message, start_ts) VALUES 
((SELECT TOP 1 home_id FROM Home WHERE code='H001'), (SELECT TOP 1 device_id FROM Device WHERE serial_no='LK-H1-002'), N'Security', N'Critical', N'Open', N'Phát hiện xâm nhập: Khóa cửa bị mở trái phép!', GETDATE() - 0.5),
((SELECT TOP 1 home_id FROM Home WHERE code='H011'), (SELECT TOP 1 device_id FROM Device WHERE serial_no='SS-H11-022'), N'Safety', N'Critical', N'Open', N'Khẩn cấp: Phát hiện rò rỉ nước tại khu vực bếp!', GETDATE() - 0.1),
((SELECT TOP 1 home_id FROM Home WHERE code='H001'), (SELECT TOP 1 device_id FROM Device WHERE serial_no='SS-H1-003'), N'Safety', N'Critical', N'Open', N'Cảnh báo cháy: Phát hiện nồng độ khói vượt mức cho phép!', GETDATE() - 0.02),
((SELECT TOP 1 home_id FROM Home WHERE code='H006'), (SELECT TOP 1 device_id FROM Device WHERE serial_no='DS-H6-015'), N'Security', N'Warning', N'Assigned', N'Nhắc nhở: Cửa phòng Server đang mở quá lâu.', GETDATE() - 1),
((SELECT TOP 1 home_id FROM Home WHERE code='H002'), (SELECT TOP 1 device_id FROM Device WHERE serial_no='SL-H2-005'), N'Energy', N'Warning', N'Open', N'Tiết kiệm điện: Đèn ngủ đang bật liên tục 48h.', GETDATE() - 2),
((SELECT TOP 1 home_id FROM Home WHERE code='H011'), (SELECT TOP 1 device_id FROM Device WHERE serial_no='GW-H11-037'), N'DeviceHealth', N'Critical', N'Open', N'Mất mạng: Bộ điều khiển trung tâm (Gateway) ngắt kết nối.', GETDATE() - 0.2),
((SELECT TOP 1 home_id FROM Home WHERE code='H017'), (SELECT TOP 1 device_id FROM Device WHERE serial_no='FA-H17-032'), N'Safety', N'Critical', N'Open', N'Hệ thống báo cháy đang được kích hoạt!', GETDATE() - 0.01),
((SELECT TOP 1 home_id FROM Home WHERE code='H010'), (SELECT TOP 1 device_id FROM Device WHERE serial_no='LK-H20-036'), N'Security', N'Warning', N'Resolved', N'Bảo trì: Khóa thẻ từ có dấu hiệu kẹt cơ học.', GETDATE() - 3);

PRINT N'Đã nạp EventLog và Alert thành công!';
GO

-- ==========================================
-- BƯỚC 14: ALTER & CẬP NHẬT BẢNG RULE 
-- ==========================================
-- Đổi cấu trúc trước khi thao tác
ALTER TABLE [Rule] ALTER COLUMN rule_name NVARCHAR(200);
ALTER TABLE [Rule] ALTER COLUMN condition_json NVARCHAR(MAX);
ALTER TABLE [Rule] ADD user_id INT;
GO

ALTER TABLE [Rule] ADD CONSTRAINT FK_Rule_User FOREIGN KEY (user_id) REFERENCES Users(user_id);
GO

-- Thêm rule mẫu
INSERT INTO [Rule] (rule_name, trigger_type, condition_json, is_active)
VALUES (N'Cảnh báo Robot chạy lâu', 'Threshold', 'target_event:RobotStatus|max_mins:30', 1);

-- Gán rule chưa có chủ sở hữu cho Admin
UPDATE [Rule] SET user_id = 1 WHERE user_id IS NULL;
GO

-- ==========================================
-- BƯỚC 15: NẠP DỮ LIỆU ĐỘNG VÀO EVENTLOG THEO TỪNG LOẠI
-- ==========================================
IF EXISTS (SELECT 1 FROM Device)
BEGIN
    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'DoorOpen', N'Cửa chính đã mở', GETDATE() FROM Device WHERE name LIKE '%Door%' OR name LIKE '%Cửa%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'DoorClose', N'Cửa chính đã đóng', DATEADD(MINUTE, -2, GETDATE()) FROM Device WHERE name LIKE '%Door%' OR name LIKE '%Cửa%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'LightOn', N'Đèn bật (100%)', DATEADD(MINUTE, -15, GETDATE()) FROM Device WHERE name LIKE '%Light%' OR name LIKE '%Đèn%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'LightOff', N'Đèn đã tắt', DATEADD(HOUR, -1, GETDATE()) FROM Device WHERE name LIKE '%Light%' OR name LIKE '%Đèn%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'LockSuccess', N'Mở khóa bằng vân tay', DATEADD(HOUR, -2, GETDATE()) FROM Device WHERE name LIKE '%Lock%' OR name LIKE '%Khóa%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'MotionAlert', N'CRITICAL: Phát hiện chuyển động lạ', DATEADD(HOUR, -3, GETDATE()) FROM Device WHERE name LIKE '%Motion%' OR name LIKE '%Cảm biến%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'Heartbeat', N'Thiết bị trực tuyến', DATEADD(HOUR, -4, GETDATE()) FROM Device;

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'TempChange', N'Đặt nhiệt độ 24°C', DATEADD(HOUR, -5, GETDATE()) FROM Device WHERE name LIKE '%Air%' OR name LIKE '%Điều hòa%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 5 device_id, 'StatusCheck', N'Hoạt động bình thường', DATEADD(DAY, -1, GETDATE()) FROM Device;

    -- Thêm sự kiện trong quá khứ
    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'SystemError', N'Mất kết nối Gateway', DATEADD(DAY, -2, GETDATE()) FROM Device;

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'SystemRecover', N'Đã kết nối lại thành công', DATEADD(MINUTE, 5, DATEADD(DAY, -2, GETDATE())) FROM Device;

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'LightOn', N'Bật đèn tự động (Cảm biến)', DATEADD(HOUR, 18, DATEADD(DAY, -3, GETDATE())) FROM Device WHERE name LIKE '%Light%' OR name LIKE '%Đèn%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'LightOff', N'Tắt đèn (Hết chuyển động)', DATEADD(HOUR, 23, DATEADD(DAY, -3, GETDATE())) FROM Device WHERE name LIKE '%Light%' OR name LIKE '%Đèn%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'LockSuccess', N'Mở khóa bởi: tech_nam', DATEADD(HOUR, 10, DATEADD(DAY, -5, GETDATE())) FROM Device WHERE name LIKE '%Lock%' OR name LIKE '%Khóa%';

    INSERT INTO EventLog (device_id, event_type, event_value, ts)
    SELECT TOP 1 device_id, 'CriticalAlert', N'🚨 Phát hiện khói tại khu vực bếp', DATEADD(DAY, -7, GETDATE()) FROM Device WHERE name LIKE '%Smoke%' OR name LIKE '%Khói%' OR name LIKE '%Cảm biến%';

    PRINT N'Đã nạp thành công dữ liệu động vào bảng EventLog!';
END
ELSE
BEGIN
    PRINT N'LỖI: Không tìm thấy thiết bị để nạp nhật ký!';
END
GO