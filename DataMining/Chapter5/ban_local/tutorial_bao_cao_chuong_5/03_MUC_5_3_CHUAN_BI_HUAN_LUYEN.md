# 5.3 Chuẩn bị dữ liệu để bắt đầu huấn luyện mô hình

## Nội dung viết vào báo cáo

### Bước 1: Chia train, validation và test

Các notebook dùng seed 217 và tạo các nhóm gần đúng theo `Start_Time` cùng tọa độ bắt đầu đã làm tròn; hai lượt `StratifiedGroupKFold` tạo tập test xấp xỉ 20%, validation xấp xỉ 16% và phần còn lại làm train. Nhóm gần đúng là quy ước thực nghiệm từ thời gian/tọa độ, không phải event ID do nhà cung cấp xác nhận.

| Tập | Số dòng | Sev. 1 | Sev. 2 | Sev. 3 | Sev. 4 |
|---|---:|---:|---:|---:|---:|
| Train | 319.993 | 2.726 | 254.727 | 54.196 | 8.344 |
| Validation | 80.045 | 674 | 63.768 | 13.524 | 2.079 |
| Test | 99.962 | 874 | 79.647 | 16.800 | 2.641 |

**📸 Hình 5.3a–b — split.** Trong notebook XGBoost, cell 34 là code tạo split (chụp đoạn `StratifiedGroupKFold`); cell 38 lưu split IDs, in kích thước/phân bố lớp và kiểm tra group không giao nhau. Cell 36 chỉ định nghĩa hàm kiểm tra. Chụp code cell 34 và output cell 38. Các notebook model khác dùng cùng cell number cho split.

### Bước 2: Mapping nhãn, trọng số lớp và đầu vào

Severity 1–4 được ánh xạ thành mã 0–3 trong thư viện huấn luyện và đổi về nhãn gốc khi báo cáo. Trọng số lớp được tính từ nhãn train theo công thức:

$$w_c=\frac{N_{train}}{4n_c}$$

Tiền xử lý được fit trên train và áp dụng lên validation/test. Không dùng test để học median, vocabulary, scaler, class weights hay chọn checkpoint. Không có bước SMOTE trong bốn notebook được dùng cho các kết quả này.

**📸 Hình 5.3c — input và class weights.** XGBoost, cell 47: chụp output class weights và kích thước ma trận CSR. FT-Transformer/TabM, cell 47: chụp shape numerical/categorical và class weights. Dùng notebook tương ứng để chứng minh cấu hình thực tế.

### Bước 3: Giao thức so sánh

Macro-F1 là metric chính. Validation được dùng cho early stopping hoặc chọn checkpoint; test được dùng báo cáo cuối sau khi đã chọn điểm dừng. Bốn output hiện có cùng checksum, seed nguồn split, số lượng test và phân bố nhãn test được in. Tuy nhiên, file `split_ids.csv` của bốn run Kaggle chưa được cung cấp để so sánh độc lập từng ID; vì thế cần mô tả đây là cùng quy tắc/mã split và cùng số đếm đã ghi, không khẳng định đã đối chiếu từng dòng test.

**📸 Hình 5.3d — xác nhận giao thức.** Chụp output cell 38 có Train/Validation/Test và phân bố lớp; phần code ở cell 34 cho thấy split phân tầng theo nhóm. Caption phải nói rõ split phân tầng theo nhóm gần đúng, không phải temporal holdout.
