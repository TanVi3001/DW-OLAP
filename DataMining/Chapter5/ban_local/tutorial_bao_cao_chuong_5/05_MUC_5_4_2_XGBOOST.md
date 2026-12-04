# 5.4.2 XGBoost

## 5.4.2.1 Cơ sở lý thuyết

XGBoost cộng dồn các cây, mỗi cây mới điều chỉnh dự đoán từ các vòng trước. Hàm mục tiêu kết hợp loss và regularization cho cây; xấp xỉ Taylor bậc hai dùng gradient và Hessian để tính phần đóng góp của cây mới [1]. Với phân loại bốn lớp, notebook dùng `multi:softprob` để dự đoán xác suất từng Severity. Có thể đưa công thức objective của bản báo cáo vào đây, định nghĩa rõ ký hiệu và dẫn Chen & Guestrin (2016).

## 5.4.2.2 Xây dựng mô hình

Notebook dùng tối đa 250 cây; output FULL ghi `best iteration 249`. Cấu hình gồm `max_depth=6`, `learning_rate=0.08`, `subsample=0.8`, `colsample_bytree=0.8`, `reg_lambda=2.0`, objective đa lớp và 4 lớp. Run được ghi nhận train CUDA, inference CPU. Weighted validation `mlogloss` giảm từ 1,33992 tại iteration 0 xuống 0,75105 tại iteration 249.

**📸 Hình 5.5a — cấu hình và fit.** Notebook `Chapter5_XGBoost_Kaggle.ipynb`, cell 59: chụp đoạn dòng 1–35 chứa tham số classifier và `model.fit`; có thể chia hai ảnh. **Hình 5.5b — chạy và log:** cell 61 code gọi pipeline; chụp output validation log/thiết bị/best iteration. Caption thể hiện FULL và run đang xem.

## 5.4.2.3 Kết quả

| Metric test | Giá trị |
|---|---:|
| Macro-F1 | 0,399768 |
| Accuracy | 0,602159 |
| Weighted-F1 | 0,667529 |
| Balanced Accuracy | 0,689440 |
| QWK | 0,236035 |
| Test | 99.962 |

| Severity | Precision | Recall | F1 | Support |
|---:|---:|---:|---:|---:|
| 1 | 0,114388 | 0,909611 | 0,203221 | 874 |
| 2 | 0,945548 | 0,585609 | 0,723272 | 79.647 |
| 3 | 0,408455 | 0,665417 | 0,506192 | 16.800 |
| 4 | 0,096660 | 0,597122 | 0,166385 | 2.641 |

**📸 Hình 5.5c — metric test.** Cell 66 hiển thị bảng tổng hợp/biểu đồ Macro-F1; cell 61 output run có thể chứa confusion. Chụp output có tên XGBoost, FULL và số test; không lấy điểm từ local DEMO.

## 5.4.2.4 Biểu đồ kết quả

Chèn confusion matrix XGBoost, caption: *Confusion matrix của XGBoost trên tập test FULL; các ô là số dự đoán theo cặp nhãn thực tế và nhãn dự đoán.* Có thể dùng ảnh gốc `../outputs/report_chapter5_kaggle/anh_goc_notebook/xgboost_cell17_confusion.png` đã trích từ output Kaggle cũ, hoặc chụp lại output cell 61 sau khi chạy notebook mới. Ghi rõ ảnh thuộc run nào.
