-- ==========================================
-- THÊM 20 NGƯỜI DÙNG MỚI VÀ GÁN VAI TRÒ
-- ==========================================

-- Sử dụng biến để lưu ID tạm thời khi gán quyền
DECLARE @NewUserID INT;
DECLARE @HomeownerRoleID INT = (SELECT role_id FROM Roles WHERE role_name = 'Homeowner');
DECLARE @TechRoleID INT = (SELECT role_id FROM Roles WHERE role_name = 'Technician');
DECLARE @ViewerRoleID INT = (SELECT role_id FROM Roles WHERE role_name = 'Viewer');

-- ------------------------------------------
-- NHÓM 1: 8 CHỦ NHÀ MỚI (Homeowner)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('hung_nv', '123', N'Nguyễn Văn Hùng', 'hungnv@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @HomeownerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('mai_lt', '123', N'Lê Thị Mai', 'mailt@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @HomeownerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('dao_tq', '123', N'Trần Quang Đạo', 'daotq@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @HomeownerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tuan_pm', '123', N'Phạm Minh Tuấn', 'tuanpm@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @HomeownerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('lien_dk', '123', N'Đỗ Kim Liên', 'liendk@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @HomeownerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('bac_tx', '123', N'Trịnh Xuân Bắc', 'bactx@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @HomeownerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tuyet_nt', '123', N'Ngô Thị Tuyết', 'tuyetnt@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @HomeownerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('nam_vh', '123', N'Vũ Hoàng Nam', 'namvh@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @HomeownerRoleID);

-- ------------------------------------------
-- NHÓM 2: 6 KỸ THUẬT VIÊN MỚI (Technician)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('chien_bv', '123', N'Bùi Văn Chiến', 'chienbv.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @TechRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('binh_pt', '123', N'Phan Thanh Bình', 'binhpt.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @TechRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('hop_dv', '123', N'Đặng Văn Hợp', 'hopdv.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @TechRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tri_vm', '123', N'Võ Minh Trí', 'trivm.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @TechRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tien_cv', '123', N'Cao Văn Tiến', 'tiencv.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @TechRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('manh_dc', '123', N'Đinh Công Mạnh', 'manhdc.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @TechRoleID);

-- ------------------------------------------
-- NHÓM 3: 6 NGƯỜI XEM/KHÁCH (Viewer)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('thanh_lg', '123', N'Lý Gia Thành', 'thanhlg@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @ViewerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('ngoan_qn', '123', N'Quách Ngọc Ngoan', 'ngoanqn@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @ViewerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('ngoc_dh', '123', N'Dương Hồng Ngọc', 'ngocdh@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @ViewerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('huy_tq', '123', N'Tạ Quang Huy', 'huytq@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @ViewerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('huyen_mt', '123', N'Mai Thu Huyền', 'huyenmt@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @ViewerRoleID);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('anh_hh', '123', N'Hồ Hoài Anh', 'anhhh@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @ViewerRoleID);

PRINT N'Đã thêm thành công 20 người dùng và gán vai trò tương ứng!';
GO

-- ==========================================
-- THÊM TIẾP 20 NGƯỜI DÙNG (DANH SÁCH SỐ 2)
-- ==========================================
DECLARE @RoleHomeowner INT = (SELECT role_id FROM Roles WHERE role_name = 'Homeowner');
DECLARE @RoleTech INT = (SELECT role_id FROM Roles WHERE role_name = 'Technician');
DECLARE @RoleViewer INT = (SELECT role_id FROM Roles WHERE role_name = 'Viewer');

-- ------------------------------------------
-- NHÓM 1: 7 CHỦ NHÀ MỚI (Homeowner)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('son_pt', '123', N'Phạm Thanh Sơn', 'sonpt@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleHomeowner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('anh_nm', '123', N'Nguyễn Minh Anh', 'anhnm@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleHomeowner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('trang_tt', '123', N'Trần Thu Trang', 'trangtt@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleHomeowner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('vinh_lq', '123', N'Lê Quang Vinh', 'vinhlq@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleHomeowner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('ngoc_db', '123', N'Đỗ Bảo Ngọc', 'ngocdb@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleHomeowner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('son_tc', '123', N'Trịnh Công Sơn', 'sontc@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleHomeowner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('duc_pm', '123', N'Phùng Minh Đức', 'ducpm@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleHomeowner);

-- ------------------------------------------
-- NHÓM 2: 7 KỸ THUẬT VIÊN MỚI (Technician)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('thai_hv', '123', N'Hoàng Văn Thái', 'thaihv.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleTech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tung_nt', '123', N'Ngô Thanh Tùng', 'tungnt.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleTech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tuan_pa', '123', N'Phan Anh Tuấn', 'tuanpa.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleTech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('trong_vd', '123', N'Vũ Đình Trọng', 'trongvd.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleTech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('minh_dq', '123', N'Đặng Quang Minh', 'minhdq.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleTech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('anh_bt', '123', N'Bùi Thế Anh', 'anhbt.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleTech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('khang_lg', '123', N'Lâm Gia Khang', 'khanglg.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleTech);

-- ------------------------------------------
-- NHÓM 3: 6 NGƯỜI XEM/KHÁCH THUÊ (Viewer)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('linh_dt', '123', N'Đỗ Thùy Linh', 'linhdt@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleViewer);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('huyen_nk', '123', N'Nguyễn Khánh Huyền', 'huyennk@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleViewer);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('bao_pq', '123', N'Phạm Quốc Bảo', 'baopq@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleViewer);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('binh_tg', '123', N'Trương Gia Bình', 'binhtg@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleViewer);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('nghia_td', '123', N'Trần Đại Nghĩa', 'nghiatd@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleViewer);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('hong_lt', '123', N'Lê Thị Hồng', 'honglt@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @RoleViewer);

PRINT N'Đã hoàn tất thêm 20 người dùng mới và phân quyền!';
GO

DELETE FROM Home WHERE code >= 'H021';

-- ==========================================
-- BƯỚC 2: NẠP 15 NGÔI NHÀ CHO 15 NGƯỜI MỚI ĐẦU TIÊN
-- ==========================================
INSERT INTO Home (code, name, address_text, status, owner_user_id)
SELECT 
    'H' + RIGHT('000' + CAST(20 + ROW_NUMBER() OVER (ORDER BY user_id ASC) AS VARCHAR), 3),
    N'Nhà của ' + full_name,
    CASE (ROW_NUMBER() OVER (ORDER BY user_id ASC) % 3)
        WHEN 0 THEN N'Khu đô thị Ciputra, Tây Hồ'
        WHEN 1 THEN N'Vinhomes Grand Park, Quận 9'
        ELSE N'Căn hộ Sunrise City, Quận 7'
    END,
    'Active',
    user_id
FROM (
    SELECT TOP 15 user_id, full_name
    FROM Users
    WHERE user_id > (
        SELECT MAX(user_id) 
        FROM Users 
        WHERE username IN ('admin', 'chu_nha_1', 'chu_nha_2', 'chu_nha_3', 'chu_nha_4')
    )
    ORDER BY user_id ASC
) AS NewOwners;

IF @@ROWCOUNT = 15
    PRINT N'Thành công: Đã nạp đúng 15 ngôi nhà cho 15 người dùng mới!';
ELSE
    PRINT N'Cảnh báo: Số lượng dòng được nạp có thể không khớp với yêu cầu.';
GO

-- ==========================================
-- BƯỚC 1: DỌN DẸP VÙNG DỮ LIỆU SẮP NẠP (PHÒNG HỜ)
-- ==========================================
DELETE FROM Home WHERE code BETWEEN 'H036' AND 'H055';

-- ==========================================
-- BƯỚC 2: NẠP 20 NGÔI NHÀ CHO 20 NGƯỜI DÙNG TIẾP THEO
-- ==========================================
INSERT INTO Home (code, name, address_text, status, owner_user_id)
SELECT 
    'H' + RIGHT('000' + CAST(35 + ROW_NUMBER() OVER (ORDER BY user_id ASC) AS VARCHAR), 3),
    N'Biệt thự ' + full_name,
    CASE (ROW_NUMBER() OVER (ORDER BY user_id ASC) % 4)
        WHEN 0 THEN N'Khu đô thị Sala, TP. Thủ Đức'
        WHEN 1 THEN N'Khu đô thị Phú Mỹ Hưng, Quận 7'
        WHEN 2 THEN N'Vinhomes Riverside, Long Biên'
        ELSE N'Đại đô thị Ecopark, Hưng Yên'
    END,
    'Active',
    user_id
FROM (
    SELECT user_id, full_name
    FROM Users
    WHERE user_id > (
        SELECT MAX(user_id) 
        FROM Users 
        WHERE username IN ('admin', 'chu_nha_1', 'chu_nha_2', 'chu_nha_3', 'chu_nha_4')
    )
    ORDER BY user_id ASC
    OFFSET 15 ROWS FETCH NEXT 20 ROWS ONLY
) AS Next20Owners;

IF @@ROWCOUNT = 20
    PRINT N'Thành công: Đã thêm tiếp 20 ngôi nhà từ H036 đến H055!';
ELSE
    PRINT N'Lưu ý: Đã nạp ' + CAST(@@ROWCOUNT AS VARCHAR) + N' căn nhà (có thể danh sách người dùng còn lại ít hơn 20).';
GO

-- ==========================================
-- BƯỚC 1: XÁC ĐỊNH "SIÊU QUẢN LÝ"
-- ==========================================
DECLARE @SuperManagerID INT = (SELECT user_id FROM Users WHERE username = 'chu_nha_1');

IF @SuperManagerID IS NULL 
    SET @SuperManagerID = (SELECT TOP 1 user_id FROM Users ORDER BY user_id ASC);

-- ==========================================
-- BƯỚC 2: DỌN DẸP TRƯỚC KHI NẠP (TRÁNH LỖI TRÙNG MÃ)
-- ==========================================
DELETE FROM Home WHERE code BETWEEN 'H056' AND 'H075';

-- ==========================================
-- BƯỚC 3: NẠP 20 CĂN NHÀ MỚI GÁN CHO DUY NHẤT 1 USER
-- ==========================================
INSERT INTO Home (code, name, address_text, status, owner_user_id)
SELECT 
    'H' + RIGHT('000' + CAST(55 + n AS VARCHAR), 3),
    N'Căn hộ dịch vụ AirBnB - Căn số ' + CAST(n AS NVARCHAR),
    CASE (n % 5)
        WHEN 0 THEN N'Tòa S1, Vinhomes Ocean Park'
        WHEN 1 THEN N'Tòa R2, Royal City, Thanh Xuân'
        WHEN 2 THEN N'Tòa Park 7, Vinhomes Central Park'
        WHEN 3 THEN N'Tòa Landmark 4, Bình Thạnh'
        ELSE N'Tòa Sky 3, Ecopark'
    END,
    'Active',
    @SuperManagerID
FROM (
    SELECT TOP 20 ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
) AS Numbers;

PRINT N'Thành công: Đã gán thêm 20 căn nhà cho người dùng ID: ' + CAST(@SuperManagerID AS VARCHAR);
GO

-- ==========================================
-- THÊM 20 NGƯỜI DÙNG MỚI VỚI ĐA DẠNG VAI TRÒ
-- ==========================================
DECLARE @R_Admin INT = (SELECT role_id FROM Roles WHERE role_name = 'Admin');
DECLARE @R_Owner INT = (SELECT role_id FROM Roles WHERE role_name = 'Homeowner');
DECLARE @R_Tech INT = (SELECT role_id FROM Roles WHERE role_name = 'Technician');
DECLARE @R_View INT = (SELECT role_id FROM Roles WHERE role_name = 'Viewer');

-- ------------------------------------------
-- NHÓM 1: 2 QUẢN TRỊ VIÊN MỚI (Admin)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('admin_lan', '123', N'Lê Thị Ngọc Lan', 'lan.ltn@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Admin);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('admin_bach', '123', N'Hoàng Xuân Bách', 'bach.hx@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Admin);

-- ------------------------------------------
-- NHÓM 2: 8 CHỦ NHÀ MỚI (Homeowner)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('hoang_nam', '123', N'Phạm Hoàng Nam', 'namph@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Owner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('thuy_tien', '123', N'Võ Thùy Tiên', 'tienvt@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Owner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('quoc_anh', '123', N'Đặng Quốc Anh', 'anhdq@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Owner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('minh_khuê', '123', N'Chu Minh Khuê', 'khuecm@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Owner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('duc_thinh', '123', N'Bùi Đức Thịnh', 'thinhbd@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Owner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('ngoc_diệp', '123', N'Lý Ngọc Diệp', 'diepln@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Owner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('thanh_lam', '123', N'Nguyễn Thanh Lam', 'lamnt@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Owner);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('gia_huy', '123', N'Trần Gia Huy', 'huytg@gmail.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Owner);

-- ------------------------------------------
-- NHÓM 3: 5 KỸ THUẬT VIÊN MỚI (Technician)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('tech_quang', '123', N'Trần Nhật Quang', 'quang.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Tech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tech_hieu', '123', N'Lê Minh Hiếu', 'hieu.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Tech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tech_vy', '123', N'Nguyễn Thúy Vy', 'vy.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Tech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tech_long', '123', N'Phạm Hoàng Long', 'long.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Tech);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('tech_nguyen', '123', N'Đỗ Khắc Nguyên', 'nguyen.tech@smarthome.vn', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_Tech);

-- ------------------------------------------
-- NHÓM 4: 5 NGƯỜI XEM (Viewer)
-- ------------------------------------------
INSERT INTO Users (username, password, full_name, email, status) VALUES ('guest_khanh', '123', N'Vũ Quốc Khánh', 'khanhvq@outlook.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_View);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('guest_mai', '123', N'Đỗ Phương Mai', 'maidp@outlook.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_View);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('guest_dung', '123', N'Trần Tiến Dũng', 'dungtt@outlook.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_View);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('guest_an', '123', N'Nguyễn Bình An', 'annb@outlook.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_View);

INSERT INTO Users (username, password, full_name, email, status) VALUES ('guest_trinh', '123', N'Lê Ngọc Trinh', 'trinhln@outlook.com', 1);
INSERT INTO UserRole (user_id, role_id) VALUES (SCOPE_IDENTITY(), @R_View);

PRINT N'Đã hoàn tất thêm 20 người dùng mới với các vai trò đa dạng!';
GO

-- ==========================================
-- BƯỚC 1: DỌN DẸP DẢI MÃ NHÀ
-- ==========================================
DELETE FROM Home WHERE code BETWEEN 'H076' AND 'H095';

-- ==========================================
-- BƯỚC 2: NẠP 20 NHÀ VỚI ALIAS RÕ RÀNG
-- ==========================================
INSERT INTO Home (code, name, address_text, status, owner_user_id)
SELECT 
    'H' + RIGHT('000' + CAST(75 + ROW_NUMBER() OVER (ORDER BY u.user_id ASC) AS VARCHAR), 3),
    CASE 
        WHEN r.role_name = 'Admin' THEN N'Trụ sở vận hành - ' + u.full_name
        WHEN r.role_name = 'Technician' THEN N'Trạm kỹ thuật - ' + u.full_name
        ELSE N'Căn hộ thông minh - ' + u.full_name
    END,
    CASE (ROW_NUMBER() OVER (ORDER BY u.user_id ASC) % 5)
        WHEN 0 THEN N'Khu công nghệ cao Hòa Lạc, Hà Nội'
        WHEN 1 THEN N'Phố đi bộ Nguyễn Huệ, Quận 1'
        WHEN 2 THEN N'Khu biệt thự Thảo Điền, Quận 2'
        WHEN 3 THEN N'Căn hộ cao cấp Metropole, Thủ Thiêm'
        ELSE N'Phố cổ Hội An, Quảng Nam'
    END,
    'Active',
    u.user_id
FROM (
    SELECT TOP 20 user_id, full_name
    FROM Users
    ORDER BY user_id DESC
) AS u
JOIN UserRole ur ON u.user_id = ur.user_id
JOIN Roles r ON ur.role_id = r.role_id;

PRINT N'Đã fix lỗi và nạp thành công 20 ngôi nhà mới!';
GO

-- ==========================================
-- BƯỚC 1: DỌN DẸP TRƯỚC KHI NẠP (H096 - H130)
-- ==========================================
DELETE FROM Home WHERE code BETWEEN 'H096' AND 'H130';

-- ==========================================
-- BƯỚC 2: CHIA ĐỀU 35 NHÀ CHO USER CÓ ÍT NHÀ NHẤT
-- ==========================================
;WITH UserAssetCount AS (
    SELECT 
        u.user_id, 
        u.full_name,
        COUNT(h.home_id) AS current_homes
    FROM Users u
    LEFT JOIN Home h ON u.user_id = h.owner_user_id
    GROUP BY u.user_id, u.full_name
),
SortedUsers AS (
    SELECT TOP 35 
        user_id, 
        full_name,
        ROW_NUMBER() OVER (ORDER BY current_homes ASC, user_id ASC) AS row_num
    FROM UserAssetCount
)
INSERT INTO Home (code, name, address_text, status, owner_user_id)
SELECT 
    'H' + RIGHT('000' + CAST(95 + row_num AS VARCHAR), 3),
    N'Nhà thông minh cao cấp - ' + full_name,
    CASE (row_num % 5)
        WHEN 0 THEN N'Khu đô thị SwanBay, Nhơn Trạch'
        WHEN 1 THEN N'Vinhomes Smart City, Tây Mỗ'
        WHEN 2 THEN N'Aqua City, Đồng Nai'
        WHEN 3 THEN N'Meyhomes Capital, Phú Quốc'
        ELSE N'Grand Marina, Ba Son, Quận 1'
    END,
    'Active',
    user_id
FROM SortedUsers;

PRINT N'Đã thêm thành công 35 ngôi nhà và chia đều cho các User thiếu hụt tài sản!';
GO

-- ==========================================
-- THÊM 30 NGÔI NHÀ NGẪU NHIÊN (H131 - H160)
-- ==========================================
DELETE FROM Home WHERE code BETWEEN 'H131' AND 'H160';

INSERT INTO Home (code, name, address_text, status, owner_user_id)
SELECT 
    'H' + RIGHT('000' + CAST(130 + n AS VARCHAR), 3),
    CASE (ABS(CHECKSUM(NEWID())) % 4)
        WHEN 0 THEN N'Nhà phố sân vườn'
        WHEN 1 THEN N'Căn hộ phong cách tối giản'
        WHEN 2 THEN N'Biệt thự ven sông'
        ELSE N'Penthouse hiện đại'
    END + ' - Số ' + CAST(130 + n AS NVARCHAR),
    CASE (ABS(CHECKSUM(NEWID())) % 6)
        WHEN 0 THEN N'Phố Trần Duy Hưng, Cầu Giấy, Hà Nội'
        WHEN 1 THEN N'Đường Lê Thánh Tôn, Quận 1, TP.HCM'
        WHEN 2 THEN N'Đường Bạch Đằng, Quận Hải Châu, Đà Nẵng'
        WHEN 3 THEN N'Khu đô thị mới Thủ Thiêm, Quận 2'
        WHEN 4 THEN N'Đường Nguyễn Văn Linh, Quận 7, TP.HCM'
        ELSE N'Phố Phan Đình Phùng, Ba Đình, Hà Nội'
    END,
    'Active',
    (SELECT TOP 1 user_id FROM Users ORDER BY NEWID())
FROM (
    SELECT TOP 30 ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects
) AS Numbers;

PRINT N'Đã hoàn tất nạp 30 ngôi nhà ngẫu nhiên vào hệ thống!';
GO

-- =========================================================
-- KHỞI TẠO 20 THIẾT BỊ NGẪU NHIÊN CHO CÁC CĂN NHÀ
-- =========================================================
IF OBJECT_ID('tempdb..#TargetHomes') IS NOT NULL DROP TABLE #TargetHomes;

BEGIN TRANSACTION;
BEGIN TRY
    CREATE TABLE #TargetHomes (ID INT IDENTITY(1,1), HomeID INT, HomeCode VARCHAR(20));
    INSERT INTO #TargetHomes (HomeID, HomeCode)
    SELECT TOP 20 home_id, code FROM Home ORDER BY NEWID();

    INSERT INTO Room (home_id, name, room_type)
    SELECT th.HomeID, N'Phòng Khách Mặc Định', 'LivingRoom'
    FROM #TargetHomes th
    WHERE NOT EXISTS (SELECT 1 FROM Room r WHERE r.home_id = th.HomeID);

    INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status)
    SELECT 
        (SELECT TOP 1 room_id FROM Room r WHERE r.home_id = th.HomeID),
        CASE (th.ID % 5)
            WHEN 0 THEN N'Đèn trần thông minh'
            WHEN 1 THEN N'Cảm biến chuyển động'
            WHEN 2 THEN N'Khóa cửa vân tay'
            WHEN 3 THEN N'Camera giám sát 360'
            ELSE N'Công tắc điều hòa'
        END + ' (' + th.HomeCode + ')',
        CASE (th.ID % 5)
            WHEN 0 THEN 'SmartLight'
            WHEN 1 THEN 'Sensor'
            WHEN 2 THEN 'SmartLock'
            WHEN 3 THEN 'Camera'
            ELSE 'LightSwitch'
        END,
        'SN-' + th.HomeCode + '-' + CAST(CAST(RAND()*10000 AS INT) AS VARCHAR),
        CASE (th.ID % 4)
            WHEN 0 THEN 'Xiaomi'
            WHEN 1 THEN 'Philips Hue'
            WHEN 2 THEN 'Samsung SmartThings'
            ELSE 'Tuya Smart'
        END,
        CASE (th.ID % 2) WHEN 0 THEN 'On' ELSE 'Off' END
    FROM #TargetHomes th;

    COMMIT TRANSACTION;
    PRINT N'Đã lắp đặt thành công 20 thiết bị vào 20 ngôi nhà ngẫu nhiên!';
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT N'Lỗi khi nạp thiết bị: ' + ERROR_MESSAGE();
END CATCH;

IF OBJECT_ID('tempdb..#TargetHomes') IS NOT NULL DROP TABLE #TargetHomes;
GO

-- =========================================================
-- THÊM TIẾP 20 THIẾT BỊ VÀO CÁC CĂN NHÀ NGẪU NHIÊN (ĐỢT 2)
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    IF OBJECT_ID('tempdb..#SelectedHomes') IS NOT NULL DROP TABLE #SelectedHomes;
    
    CREATE TABLE #SelectedHomes (
        Seq INT IDENTITY(1,1), 
        TargetHomeID INT, 
        TargetHomeCode VARCHAR(20)
    );

    INSERT INTO #SelectedHomes (TargetHomeID, TargetHomeCode)
    SELECT TOP 20 home_id, code 
    FROM Home 
    ORDER BY NEWID();

    INSERT INTO Room (home_id, name, room_type)
    SELECT sh.TargetHomeID, N'Phòng Sinh Hoạt Chung', 'LivingRoom'
    FROM #SelectedHomes sh
    WHERE NOT EXISTS (SELECT 1 FROM Room r WHERE r.home_id = sh.TargetHomeID);

    INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status)
    SELECT 
        (SELECT TOP 1 room_id FROM Room r WHERE r.home_id = sh.TargetHomeID),
        CASE (sh.Seq % 6)
            WHEN 0 THEN N'Loa thông minh Google Nest'
            WHEN 1 THEN N'Cảm biến khói an toàn'
            WHEN 2 THEN N'Rèm cửa tự động'
            WHEN 3 THEN N'Robot hút bụi thông minh'
            WHEN 4 THEN N'Cảm biến tràn nước'
            ELSE N'Bình nóng lạnh Wi-Fi'
        END + ' (' + sh.TargetHomeCode + ')',
        CASE (sh.Seq % 6)
            WHEN 0 THEN 'SmartSpeaker'
            WHEN 1 THEN 'SmokeSensor'
            WHEN 2 THEN 'SmartCurtain'
            WHEN 3 THEN 'Vacuum'
            WHEN 4 THEN 'WaterLeakSensor'
            ELSE 'WaterHeater'
        END,
        'SN-' + CAST(sh.TargetHomeID AS VARCHAR) + '-' + LEFT(REPLACE(CAST(NEWID() AS VARCHAR(50)), '-', ''), 8),
        CASE (sh.Seq % 4)
            WHEN 0 THEN 'Google'
            WHEN 1 THEN 'Xiaomi'
            WHEN 2 THEN 'Sonoff'
            ELSE 'Dyson'
        END,
        CASE (sh.Seq % 2) WHEN 0 THEN 'Online' ELSE 'Offline' END
    FROM #SelectedHomes sh;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã lắp thêm 20 thiết bị vào hệ thống!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi thực thi: ' + ERROR_MESSAGE();
END CATCH;

IF OBJECT_ID('tempdb..#SelectedHomes') IS NOT NULL DROP TABLE #SelectedHomes;
GO

-- =========================================================
-- THÊM 30 THIẾT BỊ VÀO CÁC CĂN NHÀ NGẪU NHIÊN (ĐỢT 3)
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    IF OBJECT_ID('tempdb..#Batch3Homes') IS NOT NULL DROP TABLE #Batch3Homes;
    
    CREATE TABLE #Batch3Homes (
        ID INT IDENTITY(1,1), 
        HomeID INT, 
        HomeCode VARCHAR(20)
    );

    INSERT INTO #Batch3Homes (HomeID, HomeCode)
    SELECT TOP 30 home_id, code 
    FROM Home 
    ORDER BY NEWID();

    INSERT INTO Room (home_id, name, room_type)
    SELECT b.HomeID, N'Phòng Đa Năng', 'UtilityRoom'
    FROM #Batch3Homes b
    WHERE NOT EXISTS (SELECT 1 FROM Room r WHERE r.home_id = b.HomeID);

    INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status)
    SELECT 
        (SELECT TOP 1 room_id FROM Room r WHERE r.home_id = b.HomeID),
        CASE (b.ID % 6)
            WHEN 0 THEN N'Máy lọc không khí HEPA'
            WHEN 1 THEN N'Smart TV 4K OLED'
            WHEN 2 THEN N'Cảm biến nhiệt độ & độ ẩm'
            WHEN 3 THEN N'Bộ điều khiển cổng tự động'
            WHEN 4 THEN N'Hệ thống tưới cây thông minh'
            ELSE N'Ổ cắm điện Wi-Fi'
        END + ' [' + b.HomeCode + ']',
        CASE (b.ID % 6)
            WHEN 0 THEN 'AirPurifier'
            WHEN 1 THEN 'SmartTV'
            WHEN 2 THEN 'TempHumiditySensor'
            WHEN 3 THEN 'GateController'
            WHEN 4 THEN 'IrrigationSystem'
            ELSE 'SmartPlug'
        END,
        'DEV-' + b.HomeCode + '-' + UPPER(LEFT(REPLACE(CAST(NEWID() AS VARCHAR(50)), '-', ''), 6)),
        CASE (b.ID % 5)
            WHEN 0 THEN 'Dyson'
            WHEN 1 THEN 'Samsung'
            WHEN 2 THEN 'Aqara'
            WHEN 3 THEN 'Sonoff'
            ELSE 'LG'
        END,
        CASE (b.ID % 3) 
            WHEN 0 THEN 'Active' 
            WHEN 1 THEN 'Standby' 
            ELSE 'Offline' 
        END
    FROM #Batch3Homes b;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã lắp đặt thêm 30 thiết bị mới vào các căn nhà!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi hệ thống: ' + ERROR_MESSAGE();
END CATCH;

IF OBJECT_ID('tempdb..#Batch3Homes') IS NOT NULL DROP TABLE #Batch3Homes;
GO

-- =========================================================
-- THÊM 50 THIẾT BỊ VÀO CÁC CĂN NHÀ NGẪU NHIÊN (ĐỢT 4)
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    IF OBJECT_ID('tempdb..#LargeBatchHomes') IS NOT NULL DROP TABLE #LargeBatchHomes;
    
    CREATE TABLE #LargeBatchHomes (
        SeqID INT IDENTITY(1,1), 
        HomeID INT, 
        HomeCode VARCHAR(20)
    );

    INSERT INTO #LargeBatchHomes (HomeID, HomeCode)
    SELECT TOP 50 home_id, code 
    FROM Home 
    CROSS JOIN (SELECT TOP 50 1 AS n FROM sys.all_objects) AS Mult
    ORDER BY NEWID();

    INSERT INTO Room (home_id, name, room_type)
    SELECT DISTINCT b.HomeID, N'Khu vực kỹ thuật', 'TechnicalRoom'
    FROM #LargeBatchHomes b
    WHERE NOT EXISTS (SELECT 1 FROM Room r WHERE r.home_id = b.HomeID);

    INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status)
    SELECT 
        (SELECT TOP 1 room_id FROM Room r WHERE r.home_id = b.HomeID),
        CASE (b.SeqID % 10)
            WHEN 0 THEN N'Cảm biến rung kính'
            WHEN 1 THEN N'Máy pha cà phê Wi-Fi'
            WHEN 2 THEN N'Lò vi sóng thông minh'
            WHEN 3 THEN N'Bộ điều khiển nhiệt độ sàn'
            WHEN 4 THEN N'Đèn LED dây đổi màu'
            WHEN 5 THEN N'Cảm biến chất lượng không khí'
            WHEN 6 THEN N'Khóa tủ đồ thông minh'
            WHEN 7 THEN N'Bộ lặp sóng Zigbee'
            WHEN 8 THEN N'Máy chiếu thông minh'
            ELSE N'Cân sức khỏe kết nối App'
        END + ' (v4.' + CAST(b.SeqID AS NVARCHAR) + ')',
        CASE (b.SeqID % 10)
            WHEN 0 THEN 'VibrationSensor'
            WHEN 1 THEN 'CoffeeMaker'
            WHEN 2 THEN 'SmartMicrowave'
            WHEN 3 THEN 'FloorHeating'
            WHEN 4 THEN 'RGBLightStrip'
            WHEN 5 THEN 'AirQualitySensor'
            WHEN 6 THEN 'CabinetLock'
            WHEN 7 THEN 'ZigbeeRepeater'
            WHEN 8 THEN 'SmartProjector'
            ELSE 'SmartScale'
        END,
        'V4-' + b.HomeCode + '-' + UPPER(LEFT(REPLACE(CAST(NEWID() AS VARCHAR(50)), '-', ''), 8)),
        CASE (b.SeqID % 5)
            WHEN 0 THEN 'Xiaomi'
            WHEN 1 THEN 'Tuya'
            WHEN 2 THEN 'IKEA'
            WHEN 3 THEN 'Bose'
            ELSE 'Philips'
        END,
        CASE (b.SeqID % 4) 
            WHEN 0 THEN 'Active' 
            WHEN 1 THEN 'Inactive' 
            WHEN 2 THEN 'Updating'
            ELSE 'Error' 
        END
    FROM #LargeBatchHomes b;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã nạp thêm 50 thiết bị mới!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi: ' + ERROR_MESSAGE();
END CATCH;

IF OBJECT_ID('tempdb..#LargeBatchHomes') IS NOT NULL DROP TABLE #LargeBatchHomes;
GO

-- =========================================================
-- THÊM 50 THIẾT BỊ VÀO CÁC CĂN NHÀ NGẪU NHIÊN (ĐỢT 5)
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    IF OBJECT_ID('tempdb..#V5_BatchHomes') IS NOT NULL DROP TABLE #V5_BatchHomes;
    
    CREATE TABLE #V5_BatchHomes (
        RowID INT IDENTITY(1,1), 
        HomeID INT, 
        HomeCode VARCHAR(20)
    );

    INSERT INTO #V5_BatchHomes (HomeID, HomeCode)
    SELECT TOP 50 h.home_id, h.code 
    FROM Home h
    CROSS JOIN (SELECT TOP 50 1 AS n FROM sys.all_objects) AS X
    ORDER BY NEWID();

    INSERT INTO Room (home_id, name, room_type)
    SELECT DISTINCT b.HomeID, N'Phòng Tiện Ích', 'UtilityRoom'
    FROM #V5_BatchHomes b
    WHERE NOT EXISTS (SELECT 1 FROM Room r WHERE r.home_id = b.HomeID);

    INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status)
    SELECT 
        (SELECT TOP 1 room_id FROM Room r WHERE r.home_id = b.HomeID),
        CASE (b.RowID % 10)
            WHEN 0 THEN N'Biến tần năng lượng mặt trời'
            WHEN 1 THEN N'Tủ lạnh thông minh Family Hub'
            WHEN 2 THEN N'Hệ thống lọc nước trung tâm'
            WHEN 3 THEN N'Bộ sạc xe điện Wallbox'
            WHEN 4 THEN N'Cảm biến chất lượng đất (Sân vườn)'
            WHEN 5 THEN N'Chuông cửa thông minh AI'
            WHEN 6 THEN N'Máy sấy quần áo Heatpump'
            WHEN 7 THEN N'Bộ điều khiển âm thanh đa vùng'
            WHEN 8 THEN N'Máy rửa bát kết nối Wi-Fi'
            ELSE N'Cảm biến cường độ ánh sáng'
        END + ' (v5.' + CAST(b.RowID AS NVARCHAR) + ')',
        CASE (b.RowID % 10)
            WHEN 0 THEN 'SolarInverter'
            WHEN 1 THEN 'SmartFridge'
            WHEN 2 THEN 'WaterFiltration'
            WHEN 3 THEN 'EV-Charger'
            WHEN 4 THEN 'SoilSensor'
            WHEN 5 THEN 'SmartDoorbell'
            WHEN 6 THEN 'SmartDryer'
            WHEN 7 THEN 'MultiZoneAudio'
            WHEN 8 THEN 'SmartDishwasher'
            ELSE 'LightIntensitySensor'
        END,
        'V5-' + b.HomeCode + '-' + UPPER(LEFT(REPLACE(CAST(NEWID() AS VARCHAR(50)), '-', ''), 8)),
        CASE (b.RowID % 5)
            WHEN 0 THEN 'Samsung'
            WHEN 1 THEN 'LG Electronics'
            WHEN 2 THEN 'Tesla Energy'
            WHEN 3 THEN 'Siemens'
            ELSE 'Bosch'
        END,
        CASE (b.RowID % 5) 
            WHEN 0 THEN 'Active' 
            WHEN 1 THEN 'PowerSaving' 
            WHEN 2 THEN 'Offline'
            WHEN 3 THEN 'Maintenance'
            ELSE 'Standby' 
        END
    FROM #V5_BatchHomes b;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã lắp đặt thêm 50 thiết bị đợt 5 vào hệ thống!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi thực thi SQL: ' + ERROR_MESSAGE();
END CATCH;

IF OBJECT_ID('tempdb..#V5_BatchHomes') IS NOT NULL DROP TABLE #V5_BatchHomes;
GO

-- =========================================================
-- THÊM 50 THIẾT BỊ VÀO CÁC CĂN NHÀ NGẪU NHIÊN (ĐỢT 6)
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    IF OBJECT_ID('tempdb..#V6_BatchHomes') IS NOT NULL DROP TABLE #V6_BatchHomes;
    
    CREATE TABLE #V6_BatchHomes (
        SeqID INT IDENTITY(1,1), 
        HomeID INT, 
        HomeCode VARCHAR(20)
    );

    INSERT INTO #V6_BatchHomes (HomeID, HomeCode)
    SELECT TOP 50 h.home_id, h.code 
    FROM Home h
    CROSS JOIN (SELECT TOP 50 1 AS n FROM sys.all_objects) AS X
    ORDER BY NEWID();

    INSERT INTO Room (home_id, name, room_type)
    SELECT DISTINCT b.HomeID, N'Khu vực Giám sát', 'SecurityRoom'
    FROM #V6_BatchHomes b
    WHERE NOT EXISTS (SELECT 1 FROM Room r WHERE r.home_id = b.HomeID);

    INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status)
    SELECT 
        (SELECT TOP 1 room_id FROM Room r WHERE r.home_id = b.HomeID),
        CASE (b.SeqID % 10)
            WHEN 0 THEN N'Máy đo huyết áp thông minh'
            WHEN 1 THEN N'Cảm biến nhịp tim đeo tay'
            WHEN 2 THEN N'Camera nhận diện khuôn mặt AI'
            WHEN 3 THEN N'Cảm biến vỡ kính (Glass Break)'
            WHEN 4 THEN N'Hệ thống báo động hàng rào hồng ngoại'
            WHEN 5 THEN N'Nút bấm khẩn cấp SOS'
            WHEN 6 THEN N'Cảm biến CO (Khí độc)'
            WHEN 7 THEN N'Máy đo nồng độ Oxy SpO2'
            WHEN 8 THEN N'Cảm biến hiện diện (Human Presence)'
            ELSE N'Khóa cổng từ xa thông minh'
        END + ' (v6.' + CAST(b.SeqID AS NVARCHAR) + ')',
        CASE (b.SeqID % 10)
            WHEN 0 THEN 'BloodPressureMonitor'
            WHEN 1 THEN 'HeartRateSensor'
            WHEN 2 THEN 'AICamera'
            WHEN 3 THEN 'GlassBreakSensor'
            WHEN 4 THEN 'PerimeterAlarm'
            WHEN 5 THEN 'SOS-Button'
            WHEN 6 THEN 'CO-Sensor'
            WHEN 7 THEN 'SpO2-Monitor'
            WHEN 8 THEN 'PresenceSensor'
            ELSE 'SmartGateLock'
        END,
        'V6-' + b.HomeCode + '-' + UPPER(LEFT(REPLACE(CAST(NEWID() AS VARCHAR(50)), '-', ''), 8)),
        CASE (b.SeqID % 5)
            WHEN 0 THEN 'Omron'
            WHEN 1 THEN 'Hikvision'
            WHEN 2 THEN 'Dahua'
            WHEN 3 THEN 'Xiaomi Health'
            ELSE 'Ring'
        END,
        CASE (b.SeqID % 6) 
            WHEN 0 THEN 'Active' 
            WHEN 1 THEN 'LowBattery' 
            WHEN 2 THEN 'Alert' 
            WHEN 3 THEN 'Tampered' 
            WHEN 4 THEN 'Offline'
            ELSE 'Standby' 
        END
    FROM #V6_BatchHomes b;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã lắp đặt thêm 50 thiết bị đợt 6 (An ninh & Y tế)!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi thực thi: ' + ERROR_MESSAGE();
END CATCH;

IF OBJECT_ID('tempdb..#V6_BatchHomes') IS NOT NULL DROP TABLE #V6_BatchHomes;
GO

-- =========================================================
-- THÊM 50 THIẾT BỊ VÀO CÁC CĂN NHÀ NGẪU NHIÊN (ĐỢT 7)
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    IF OBJECT_ID('tempdb..#V7_BatchHomes') IS NOT NULL DROP TABLE #V7_BatchHomes;
    
    CREATE TABLE #V7_BatchHomes (
        SeqID INT IDENTITY(1,1), 
        HomeID INT, 
        HomeCode VARCHAR(20)
    );

    INSERT INTO #V7_BatchHomes (HomeID, HomeCode)
    SELECT TOP 50 h.home_id, h.code 
    FROM Home h
    CROSS JOIN (SELECT TOP 50 1 AS n FROM sys.all_objects) AS X 
    ORDER BY NEWID();

    INSERT INTO Room (home_id, name, room_type)
    SELECT DISTINCT b.HomeID, N'Phòng Kỹ thuật Hạ tầng', 'InfrastructureRoom'
    FROM #V7_BatchHomes b
    WHERE NOT EXISTS (SELECT 1 FROM Room r WHERE r.home_id = b.HomeID);

    INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status)
    SELECT 
        (SELECT TOP 1 room_id FROM Room r WHERE r.home_id = b.HomeID),
        CASE (b.SeqID % 10)
            WHEN 0 THEN N'Cảm biến rò rỉ khí Gas'
            WHEN 1 THEN N'Công tơ điện thông minh 3 pha'
            WHEN 2 THEN N'Cảm biến áp suất nước sạch'
            WHEN 3 THEN N'Bộ điều khiển thông gió trung tâm'
            WHEN 4 THEN N'Cảm biến cường độ tiếng ồn'
            WHEN 5 THEN N'Trạm đo chất lượng nước đầu vào'
            WHEN 6 THEN N'Hệ thống khử khuẩn UV'
            WHEN 7 THEN N'Bộ lưu điện UPS thông minh'
            WHEN 8 THEN N'Cảm biến lưu lượng chất lỏng'
            ELSE N'Trung tâm điều khiển Zigbee Pro'
        END + ' (v7.' + CAST(b.SeqID AS NVARCHAR) + ')',
        CASE (b.SeqID % 10)
            WHEN 0 THEN 'GasLeakDetector'
            WHEN 1 THEN 'SmartPowerMeter'
            WHEN 2 THEN 'WaterPressureSensor'
            WHEN 3 THEN 'VentilationControl'
            WHEN 4 THEN 'NoiseMonitor'
            WHEN 5 THEN 'WaterQualityStation'
            WHEN 6 THEN 'UVSterilizer'
            WHEN 7 THEN 'SmartUPS'
            WHEN 8 THEN 'FlowSensor'
            ELSE 'ZigbeeGatewayPro'
        END,
        'V7-' + b.HomeCode + '-' + UPPER(LEFT(REPLACE(CAST(NEWID() AS VARCHAR(50)), '-', ''), 8)),
        CASE (b.SeqID % 5)
            WHEN 0 THEN 'Schneider Electric'
            WHEN 1 THEN 'Honeywell'
            WHEN 2 THEN 'Siemens'
            WHEN 3 THEN 'ABB'
            ELSE 'Legrand'
        END,
        CASE (b.SeqID % 5) 
            WHEN 0 THEN 'Active' 
            WHEN 1 THEN 'Warning' 
            WHEN 2 THEN 'Calibrating' 
            WHEN 3 THEN 'Offline'
            ELSE 'Standby' 
        END
    FROM #V7_BatchHomes b;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã lắp đặt thêm 50 thiết bị đợt 7 (Hạ tầng & Năng lượng)!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi thực thi: ' + ERROR_MESSAGE();
END CATCH;

IF OBJECT_ID('tempdb..#V7_BatchHomes') IS NOT NULL DROP TABLE #V7_BatchHomes;
GO

-- =========================================================
-- THÊM 50 THIẾT BỊ VÀO CÁC CĂN NHÀ NGẪU NHIÊN (ĐỢT 8)
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    IF OBJECT_ID('tempdb..#V8_BatchHomes') IS NOT NULL DROP TABLE #V8_BatchHomes;
    
    CREATE TABLE #V8_BatchHomes (
        SeqID INT IDENTITY(1,1), 
        HomeID INT, 
        HomeCode VARCHAR(20)
    );

    INSERT INTO #V8_BatchHomes (HomeID, HomeCode)
    SELECT TOP 50 h.home_id, h.code 
    FROM Home h
    CROSS JOIN (SELECT TOP 50 1 AS n FROM sys.all_objects) AS X 
    ORDER BY NEWID();

    INSERT INTO Room (home_id, name, room_type)
    SELECT DISTINCT b.HomeID, N'Phòng Làm Việc & Giải Trí', 'WorkRoom'
    FROM #V8_BatchHomes b
    WHERE NOT EXISTS (SELECT 1 FROM Room r WHERE r.home_id = b.HomeID);

    INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status)
    SELECT 
        (SELECT TOP 1 room_id FROM Room r WHERE r.home_id = b.HomeID),
        CASE (b.SeqID % 10)
            WHEN 0 THEN N'Bàn làm việc nâng hạ Ergonomic'
            WHEN 1 THEN N'Màn hình thông minh UltraWide'
            WHEN 2 THEN N'Hệ thống đèn Livestream chuyên dụng'
            WHEN 3 THEN N'Loa hội nghị không dây'
            WHEN 4 THEN N'Máy chiếu phim 4K Laser'
            WHEN 5 THEN N'Màn chiếu điện tự động'
            WHEN 6 THEN N'Hệ thống âm thanh Surround 7.1'
            WHEN 7 THEN N'Bộ lưu trữ dữ liệu NAS cá nhân'
            WHEN 8 THEN N'Đèn nền màn hình Sync-Light'
            ELSE N'Kính thực tế ảo VR Docking'
        END + ' (v8.' + CAST(b.SeqID AS NVARCHAR) + ')',
        CASE (b.SeqID % 10)
            WHEN 0 THEN 'ErgoDesk'
            WHEN 1 THEN 'SmartMonitor'
            WHEN 2 THEN 'StudioLight'
            WHEN 3 THEN 'ConferenceSpeaker'
            WHEN 4 THEN 'LaserProjector'
            WHEN 5 THEN 'ProjectorScreen'
            WHEN 6 THEN 'SurroundSound'
            WHEN 7 THEN 'NAS-Storage'
            WHEN 8 THEN 'SyncLight'
            ELSE 'VR-System'
        END,
        'V8-' + b.HomeCode + '-' + UPPER(LEFT(REPLACE(CAST(NEWID() AS VARCHAR(50)), '-', ''), 8)),
        CASE (b.SeqID % 5)
            WHEN 0 THEN 'Dell'
            WHEN 1 THEN 'Logitech'
            WHEN 2 THEN 'Sony'
            WHEN 3 THEN 'Synology'
            ELSE 'Elgato'
        END,
        CASE (b.SeqID % 5) 
            WHEN 0 THEN 'Active' 
            WHEN 1 THEN 'In-Use' 
            WHEN 2 THEN 'Sleep' 
            WHEN 3 THEN 'Offline'
            ELSE 'Standby' 
        END
    FROM #V8_BatchHomes b;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã lắp đặt thêm 50 thiết bị đợt 8 (Văn phòng & Giải trí)!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi thực thi: ' + ERROR_MESSAGE();
END CATCH;

IF OBJECT_ID('tempdb..#V8_BatchHomes') IS NOT NULL DROP TABLE #V8_BatchHomes;
GO

-- =========================================================
-- THÊM 30 THIẾT BỊ VÀO CÁC CĂN NHÀ NGẪU NHIÊN (ĐỢT 9)
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    IF OBJECT_ID('tempdb..#V9_BatchHomes') IS NOT NULL DROP TABLE #V9_BatchHomes;
    
    CREATE TABLE #V9_BatchHomes (
        SeqID INT IDENTITY(1,1), 
        HomeID INT, 
        HomeCode VARCHAR(20)
    );

    INSERT INTO #V9_BatchHomes (HomeID, HomeCode)
    SELECT TOP 30 h.home_id, h.code 
    FROM Home h
    ORDER BY NEWID();

    INSERT INTO Room (home_id, name, room_type)
    SELECT DISTINCT b.HomeID, N'Khu vực Sân vườn', 'Outdoor'
    FROM #V9_BatchHomes b
    WHERE NOT EXISTS (SELECT 1 FROM Room r WHERE r.home_id = b.HomeID);

    INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status)
    SELECT 
        (SELECT TOP 1 room_id FROM Room r WHERE r.home_id = b.HomeID),
        CASE (b.SeqID % 6)
            WHEN 0 THEN N'Hệ thống tưới cỏ tự động'
            WHEN 1 THEN N'Đèn rọi sân vườn RGB'
            WHEN 2 THEN N'Cảm biến độ ẩm đất'
            WHEN 3 THEN N'Robot cắt cỏ tự động'
            WHEN 4 THEN N'Trạm thời tiết thông minh'
            ELSE N'Máy lọc nước hồ bơi'
        END + ' (v9.' + CAST(b.SeqID AS NVARCHAR) + ')',
        CASE (b.SeqID % 6)
            WHEN 0 THEN 'SmartSprinkler'
            WHEN 1 THEN 'GardenLight'
            WHEN 2 THEN 'SoilMoistureSensor'
            WHEN 3 THEN 'MowingRobot'
            WHEN 4 THEN 'WeatherStation'
            ELSE 'PoolFiltration'
        END,
        'V9-' + b.HomeCode + '-' + UPPER(LEFT(REPLACE(CAST(NEWID() AS VARCHAR(50)), '-', ''), 8)),
        CASE (b.SeqID % 5)
            WHEN 0 THEN 'Gardena'
            WHEN 1 THEN 'Netatmo'
            WHEN 2 THEN 'Husqvarna'
            WHEN 3 THEN 'Philips Hue'
            ELSE 'Xiaomi'
        END,
        CASE (b.SeqID % 4) 
            WHEN 0 THEN 'Active' 
            WHEN 1 THEN 'Watering' 
            WHEN 2 THEN 'Charging' 
            ELSE 'Offline' 
        END
    FROM #V9_BatchHomes b;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã lắp đặt thêm 30 thiết bị đợt 9 (Ngoại thất)!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi thực thi: ' + ERROR_MESSAGE();
END CATCH;

IF OBJECT_ID('tempdb..#V9_BatchHomes') IS NOT NULL DROP TABLE #V9_BatchHomes;
GO

-- =========================================================
-- NẠP 50 CẢNH BÁO (ALERT) MÔ PHỎNG CÁC TÌNH HUỐNG THỰC TẾ
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    ;WITH RandomDeviceData AS (
        SELECT TOP 50
            d.device_id,
            h.home_id,
            d.name AS device_name,
            h.code AS home_code,
            ABS(CHECKSUM(NEWID())) % 4 AS type_idx,
            DATEADD(MINUTE, -ABS(CHECKSUM(NEWID()) % 10080), GETDATE()) AS random_ts
        FROM Device d
        JOIN Room r ON d.room_id = r.room_id
        JOIN Home h ON r.home_id = h.home_id
        ORDER BY NEWID()
    )
    INSERT INTO Alert (home_id, device_id, alert_type, severity, status, message, start_ts)
    SELECT 
        home_id,
        device_id,
        CASE type_idx
            WHEN 0 THEN 'Security'
            WHEN 1 THEN 'Safety'
            WHEN 2 THEN 'Energy'
            ELSE 'DeviceHealth'
        END,
        CASE (device_id % 2) 
            WHEN 0 THEN 'Critical' 
            ELSE 'Warning' 
        END,
        CASE (device_id % 3)
            WHEN 0 THEN 'Open'
            WHEN 1 THEN 'Assigned'
            ELSE 'Resolved'
        END,
        CASE type_idx
            WHEN 0 THEN N'Cảnh báo an ninh: Phát hiện chuyển động lạ tại ' + device_name
            WHEN 1 THEN N'Cảnh báo an toàn: Chỉ số bất thường ghi nhận từ ' + device_name
            WHEN 2 THEN N'Cảnh báo năng lượng: ' + device_name + N' tiêu thụ vượt ngưỡng định mức'
            ELSE N'Sức khỏe thiết bị: ' + device_name + N' mất kết nối hoặc pin yếu'
        END,
        random_ts
    FROM RandomDeviceData;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã nạp 50 cảnh báo mới vào bảng Alert!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi thực thi: ' + ERROR_MESSAGE();
END CATCH;
GO

-- =========================================================
-- NẠP TIẾP 50 CẢNH BÁO (ALERT) - ĐỢT 2
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    ;WITH NewAlertSource AS (
        SELECT TOP 50
            d.device_id,
            h.home_id,
            d.name AS device_name,
            d.device_type,
            ABS(CHECKSUM(NEWID())) % 5 AS scenario_idx,
            DATEADD(MINUTE, -ABS(CHECKSUM(NEWID()) % 2880), GETDATE()) AS start_time
        FROM Device d
        JOIN Room r ON d.room_id = r.room_id
        JOIN Home h ON r.home_id = h.home_id
        ORDER BY NEWID()
    )
    INSERT INTO Alert (home_id, device_id, alert_type, severity, status, message, start_ts)
    SELECT 
        home_id,
        device_id,
        CASE 
            WHEN scenario_idx = 0 THEN 'Security'
            WHEN scenario_idx = 1 THEN 'Safety'
            WHEN scenario_idx = 2 THEN 'DeviceHealth'
            WHEN scenario_idx = 3 THEN 'Energy'
            ELSE 'Environmental'
        END,
        CASE 
            WHEN (scenario_idx % 2 = 0) THEN 'Critical' 
            ELSE 'Warning' 
        END,
        'Open', 
        CASE scenario_idx
            WHEN 0 THEN N'Phát hiện nỗ lực truy cập trái phép vào ' + device_name
            WHEN 1 THEN N'Cảnh báo: ' + device_name + N' báo cáo thông số vượt ngưỡng nguy hiểm'
            WHEN 2 THEN N'Lỗi kết nối: ' + device_name + N' không phản hồi tín hiệu Heartbeat'
            WHEN 3 THEN N'Lãng phí năng lượng: ' + device_name + N' đang hoạt động lãng phí'
            ELSE N'Môi trường: Chỉ số từ ' + device_name + N' đang ảnh hưởng đến sức khỏe'
        END,
        start_time
    FROM NewAlertSource;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã nạp thêm 50 cảnh báo mới (Đợt 2)!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi: ' + ERROR_MESSAGE();
END CATCH;
GO

-- =========================================================
-- NẠP TIẾP 50 CẢNH BÁO (ALERT) - ĐỢT 3
-- =========================================================
BEGIN TRANSACTION;
BEGIN TRY
    ;WITH Batch3AlertSource AS (
        SELECT TOP 50
            d.device_id,
            h.home_id,
            d.name AS device_name,
            d.device_type,
            ABS(CHECKSUM(NEWID())) % 6 AS scenario_idx,
            DATEADD(MINUTE, -ABS(CHECKSUM(NEWID()) % 1440), GETDATE()) AS start_time
        FROM Device d
        JOIN Room r ON d.room_id = r.room_id
        JOIN Home h ON r.home_id = h.home_id
        ORDER BY NEWID()
    )
    INSERT INTO Alert (home_id, device_id, alert_type, severity, status, message, start_ts)
    SELECT 
        home_id,
        device_id,
        CASE 
            WHEN scenario_idx IN (0, 1) THEN 'Infrastructure'
            WHEN scenario_idx IN (2) THEN 'Security'
            WHEN scenario_idx IN (3) THEN 'Safety'
            WHEN scenario_idx IN (4) THEN 'DeviceHealth'
            ELSE 'DataStorage'
        END,
        CASE 
            WHEN (scenario_idx % 2 = 0) THEN 'Critical' 
            ELSE 'Warning' 
        END,
        'Open',
        CASE scenario_idx
            WHEN 0 THEN N'Sự cố hạ tầng: ' + device_name + N' báo cáo sụt áp hoặc quá tải dòng điện'
            WHEN 1 THEN N'Lỗi vận hành: Hệ thống điều khiển tại ' + device_name + N' phản hồi chậm'
            WHEN 2 THEN N'An ninh: Phát hiện tác động vật lý (Tamper) lên vỏ thiết bị ' + device_name
            WHEN 3 THEN N'An toàn: Cảm biến tại ' + device_name + N' ghi nhận nồng độ khí lạ'
            WHEN 4 THEN N'Cập nhật thất bại: ' + device_name + N' đang chạy phiên bản Firmware lỗi'
            ELSE N'Lưu trữ: Bộ nhớ đệm của ' + device_name + N' đã đầy, dữ liệu có thể bị mất'
        END,
        start_time
    FROM Batch3AlertSource;

    COMMIT TRANSACTION;
    PRINT N'Thành công: Đã nạp thêm 50 cảnh báo mới (Đợt 3)!';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'Lỗi thực thi SQL: ' + ERROR_MESSAGE();
END CATCH;
GOoo