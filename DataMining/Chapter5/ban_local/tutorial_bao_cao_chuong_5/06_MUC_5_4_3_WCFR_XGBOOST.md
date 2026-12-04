# 5.4.3 WCFR–XGBoost

## 5.4.3.1 Cơ sở lý thuyết

WCFR là bước chọn đặc trưng; XGBoost là bộ phân loại phía sau. Dùng công thức WCFR gốc Eq. (13) của Zhou, Wang và Zhang [2], không đổi tên một bộ chọn đơn biến thành WCFR. Phần mềm hóa trong notebook dùng rời rạc hóa train và MI/CMI theo tần suất; bài ứng dụng trên U.S. Accidents [3] là ngữ cảnh tham khảo. Nêu ký hiệu `f`, `Y`, `S`, hệ số và ý nghĩa hai thành phần đúng với paper.

$$J(f;S)=(1-\delta_1)\sum_{s\in S}I(f;Y\mid s)-(1-\delta_2)\sum_{s\in S}[I(f;s)-I(f;s\mid Y)]$$

## 5.4.3.2 Xây dựng mô hình

Selector fit trên mẫu phân tầng tối đa 10.000 dòng từ train, seed 217; Top-10 cố định trong cấu hình. Sau chọn feature, XGBoost fit trên 319.993 dòng train. Ghi rõ K được cố định trong run, chưa được chọn bằng sweep validation. Run Kaggle dùng XGBoost 3.4.1 CPU; XGBoost baseline dùng phiên bản/thiết bị khác, vì vậy so sánh không cô lập hoàn toàn ảnh hưởng của WCFR.

**📸 Hình 5.6a — tiêu chí và rời rạc hóa.** Notebook `Chapter5_WCFR_XGBoost_Kaggle.ipynb`: cell 60 (entropy/MI/CMI), cell 62 (discretizer), cell 64 (selector). Chụp từng cell liên quan; không cần thu toàn bộ hàm vào một ảnh.

**📸 Hình 5.6b — thực thi chọn và train.** Cell 68: chụp đoạn gọi WCFR, in danh sách Top-10, số dòng selector và thời gian; output cell có ranking feature. Chụp thêm log XGBoost/best iteration cùng run.

Thứ tự feature trong output: `start_year`, `state`, `wind_direction`, `county`, `weather_condition`, `city`, `month_cos`, `hour_sin`, `wind_chill_f`, `pressure_in`. Score khởi tạo đầu tiên là MI; score các bước kế tiếp là score chọn thêm, không phải phần trăm đóng góp.

## 5.4.3.3 Kết quả

| Metric test | Giá trị |
|---|---:|
| Macro-F1 | 0,352404 |
| Accuracy | 0,530722 |
| Weighted-F1 | 0,605505 |
| Balanced Accuracy | 0,654106 |
| QWK | 0,197148 |
| Test | 99.962 |

| Severity | Precision | Recall | F1 | Support |
|---:|---:|---:|---:|---:|
| 1 | 0,081539 | 0,897025 | 0,149490 | 874 |
| 2 | 0,936381 | 0,507088 | 0,657898 | 79.647 |
| 3 | 0,358618 | 0,612917 | 0,452486 | 16.800 |
| 4 | 0,085558 | 0,599394 | 0,149742 | 2.641 |

Kết quả cho thấy recall của lớp 1 cao nhưng precision thấp; do đó không nên chỉ nhìn một trong hai chỉ số để nhận xét khả năng phân loại lớp hiếm.

**📸 Hình 5.6c — kết quả.** Cell 73 hiển thị metric tổng; cell 68 output có thể cho confusion và log training. Chụp output mang nhãn WCFR–XGBoost và FULL.

## 5.4.3.4 Biểu đồ kết quả

Chèn confusion matrix WCFR–XGBoost, caption nêu test FULL và thứ tự Severity 1–4. Ảnh gốc: `../outputs/report_chapter5_kaggle/anh_goc_notebook/wcfr_xgboost_cell18_confusion.png`; hoặc chụp lại output cell 68 ở run mới. Đặt ngay sau đoạn mô tả bảng theo lớp.
