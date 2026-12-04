# 5.2 Kiểm tra và tiền xử lý dữ liệu

## Nội dung viết vào báo cáo

Trình bày theo các bước giống nhịp của PDF mẫu. Có thể dùng các đoạn sau làm bản nháp, sau đó thống nhất thuật ngữ với phần còn lại của báo cáo.

### Bước 1: Kiểm tra chất lượng dữ liệu

CSV đầu vào có 500.000 bản ghi và 46 cột. Trước xử lý, `End_Lat` và `End_Lng` thiếu 220.377 giá trị mỗi cột (44,0754%); `Precipitation(in)` thiếu 142.616 giá trị (28,5232%); `Wind_Chill(F)` thiếu 129.017 giá trị (25,8034%). Các giá trị này mô tả CSV gốc, không phải số missing sau khi biến đổi.

| Thuộc tính | Missing | Tỷ lệ |
|---|---:|---:|
| `End_Lat`, `End_Lng` | 220.377 mỗi cột | 44,0754% |
| `Precipitation(in)` | 142.616 | 28,5232% |
| `Wind_Chill(F)` | 129.017 | 25,8034% |
| `Wind_Speed(mph)` | 36.987 | 7,3974% |
| `Visibility(mi)` | 11.291 | 2,2582% |
| `Wind_Direction` | 11.197 | 2,2394% |

**📸 Hình 5.2a–b — schema/missing.** Dùng `Chapter5_XGBoost_Kaggle.ipynb`, cell 16: chụp code dòng 1–9, rồi output schema ở cell đó. Output có 46 dòng; chỉ chụp tiêu đề và khoảng 8–12 dòng đầu có tỷ lệ thiếu cao, không nén toàn bảng thành ảnh nhỏ. Caption: *Code khảo sát schema và các cột có dữ liệu thiếu trong CSV.*

### Bước 2: Chọn thuộc tính và tránh rò rỉ nhãn

`Severity` là biến mục tiêu. `ID` dùng để đối chiếu bản ghi, không đưa vào ma trận đầu vào. Danh sách pipeline gồm 18 đặc trưng số và 23 đặc trưng danh mục. Các trường `End_Time`, tọa độ kết thúc, `Distance(mi)` và `Description` không nằm trong danh sách đầu vào. Thời điểm dự đoán được đặt tại lúc bắt đầu ghi nhận sự cố.

| Nhóm | Cách xử lý | Lý do ghi trong báo cáo |
|---|---|---|
| `Severity` | y; mã hóa 1–4 thành 0–3 khi train | Không đưa nhãn vào X |
| `ID` | Không thuộc `FEATURE_NAMES` | Định danh, không dùng làm đặc trưng |
| `End_Time`, `End_Lat`, `End_Lng`, `Distance(mi)`, `Description` | Loại khỏi danh sách feature | Chứa kết quả/hậu nghiệm hoặc phạm vi ghi nhận sau sự cố |
| Thời tiết | Chỉ giữ quan sát không sau Start_Time, tuổi tối đa 120 phút | Hạn chế dùng thông tin tương lai |
| Các trường vị trí/địa danh | Chỉ giữ trường đã nêu trong `FEATURE_NAMES` | Tránh đưa ID/proxy không cần thiết |

**📸 Hình 5.2c–d — feature và leakage.** Dùng notebook XGBoost, cell 23 chụp danh sách feature/mapping, cell 27 chụp phần `make_safe_features` kiểm tra `weather_ok` và dựng thời gian. Chụp hai ảnh code riêng nếu cần; thêm output X/y ở cell 29 có `MODE: FULL`, số dòng và 41 đặc trưng. Không dùng screenshot code quá dài từ một cell.

### Bước 3: Tạo đặc trưng thời gian và lọc thời tiết

Từ `Start_Time`, pipeline tạo năm, các thành phần sin/cos của giờ, thứ và tháng, cùng cờ cuối tuần. Độ lệch giữa `Start_Time` và `Weather_Timestamp` được dùng xác định tuổi quan sát; trường thời tiết bị chuyển thành missing khi timestamp ở tương lai hoặc cách thời điểm bắt đầu quá 120 phút. Đây là quy tắc tiền xử lý đã cài trong notebook.

### Bước 4: Điền missing và mã hóa theo kiến trúc

Median, vocabulary, scaler, encoder và trọng số lớp chỉ fit trên train. Pipeline XGBoost tạo khối số với missing indicators, one-hot danh mục và ma trận sparse CSR. FT-Transformer và TabM giữ khối số và mã danh mục riêng để dùng numerical/categorical tokenizer hoặc embedding tương ứng. Cách biểu diễn khác nhau theo kiến trúc nhưng nguồn feature hợp lệ là cùng danh sách 41 biến.

**📸 Hình 5.2e–f — preprocessing.** XGBoost: cell 45, chụp code biến đổi numerical/categorical, one-hot và output `Sparse CSR train` cùng shape train/validation/test. FT-Transformer và TabM: cell 45 của notebook tương ứng, chụp code tạo numeric/categorical blocks và output shape. Caption phân biệt rõ sparse one-hot với đầu vào neural.

## Ghi chú ảnh

Đặt từng cặp code/output sát đoạn văn giải thích tương ứng. Nếu các số thiếu khác khi chạy lại notebook, lấy số từ output mới và cập nhật bảng, không giữ số cũ.
