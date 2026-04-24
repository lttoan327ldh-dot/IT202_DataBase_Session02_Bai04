USE session02;

DROP TABLE IF EXISTS USERS;

CREATE TABLE USERS (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Phone INT  -- Lỗi: Sẽ bị mất số 0 ở đầu
);

INSERT INTO USERS (FullName, Phone) 
VALUES 
('Nguyễn Văn A', 0981234567), 
('Trần Thị B', 0901112222);   

ALTER TABLE USERS 
MODIFY COLUMN Phone VARCHAR(15);


/* 
1. Phân tích & Đề xuất 2 giải pháp DDL:
Vì bảng có tới 2 triệu bản ghi, việc thay đổi cấu trúc sẽ tốn thời gian và có nguy cơ khóa bảng (Table Lock), làm sập app. 
- Giải pháp 1 (ALTER): Dùng trực tiếp lệnh ALTER TABLE ... MODIFY để đổi kiểu dữ liệu.
- Giải pháp 2 (Table Swap): Tạo 1 bảng mới `USERS_NEW` với kiểu Phone chuẩn VARCHAR. Chép 2 triệu dữ liệu từ bảng cũ sang bảng mới. Sau đó dùng lệnh RENAME đổi tên bảng mới thành `USERS`.

2. Bảng so sánh Ưu/Nhược điểm:
| Tiêu chí | Giải pháp 1 (Sửa trực tiếp bằng ALTER) |           Giải pháp 2 (Table Swap)           |
|  :---    |                 :---                   |                    :---                      | 
| Ưu điểm  | Cú pháp rất ngắn gọn (1 lệnh duy nhất).| Không gây khóa bảng lâu, App ít bị sập/treo. |
| Nhược điểm | Gây khóa bảng (Table Lock) toàn diện trong lúc hệ thống đang convert dữ liệu. | Rất phức tạp, tốn gấp đôi dung lượng ổ cứng lúc đang chép dữ liệu. |

3. Chọn giải pháp:
- Lựa chọn: Giải pháp 1 (Dùng ALTER TABLE ... MODIFY).
- Lý do: Đề bài yêu cầu giải quyết bằng một câu lệnh DDL duy nhất nên giải pháp 1 là đáp ứng đúng nhất. Để giải quyết nhược điểm sập ứng dụng, giải pháp thi công thực tế là: Sẽ hẹn lịch chạy câu lệnh ALTER này vào lúc nửa đêm (2h-3h sáng) - thời điểm App ít người dùng nhất, hạn chế tối đa rủi ro.
*/