# 5.4.6 So sánh kết quả của các mô hình

## Bảng so sánh để đưa vào báo cáo

Các giá trị dưới đây lấy từ `comparison_full_verified.csv`, bốn run Kaggle FULL, cùng n_test = 99.962. Bảng giữ sáu chữ số như output.

| Mô hình | Macro-F1 | Accuracy | Weighted-F1 | Balanced Accuracy | QWK |
|---|---:|---:|---:|---:|---:|
| FT-Transformer | 0,405247 | 0,640593 | 0,695937 | 0,662001 | 0,273033 |
| XGBoost | 0,399768 | 0,602159 | 0,667529 | 0,689440 | 0,236035 |
| TabM | 0,374560 | 0,556942 | 0,626890 | 0,676512 | 0,214043 |
| WCFR–XGBoost | 0,352404 | 0,530722 | 0,605505 | 0,654106 | 0,197148 |

FT-Transformer có Macro-F1 cao nhất trong bốn run; XGBoost có Balanced Accuracy cao nhất. Nêu cụ thể đây là thứ hạng trong các run được báo cáo.

| Severity | XGBoost F1 | WCFR–XGBoost F1 | FT-Transformer F1 | TabM F1 | Support test |
|---:|---:|---:|---:|---:|---:|
| 1 | 0,203221 | 0,149490 | 0,186009 | 0,183645 | 874 |
| 2 | 0,723272 | 0,657898 | 0,761182 | 0,678465 | 79.647 |
| 3 | 0,506192 | 0,452486 | 0,494335 | 0,479337 | 16.800 |
| 4 | 0,166385 | 0,149742 | 0,179465 | 0,156793 | 2.641 |

## Hình cần chèn

**Hình 5.9 — so sánh Macro-F1/Accuracy.** Dùng biểu đồ tổng hợp `../outputs/report_chapter5_kaggle/comparison_full.png`. Đây là hình tạo từ metric CSV đã xác minh, không phải screenshot của một cell so sánh chung.

**Hình 5.10 — F1 theo lớp.** Dùng `../outputs/report_chapter5_kaggle/class_f1_full.png`, tổng hợp class metrics của bốn notebook.

**📸 Ảnh đối chiếu nguồn — không bắt buộc đưa vào báo cáo.** Chụp output metric từng model: XGBoost cell 66, WCFR cell 73, FT cell 71, TabM cell 71. Ảnh này dùng rà lại số trong bảng; không ghép bảng từ các run ID khác nhau.

## Thời gian và điều kiện thực thi

| Model | Tiền xử lý (s) | Chọn feature (s) | Train (s) | Inference (s) |
|---|---:|---:|---:|---:|
| XGBoost | 2,984535 | 0 | 6,640787 | 1,212256 |
| WCFR–XGBoost | 3,560003 | 135,445125 | 105,881401 | 1,348256 |
| FT-Transformer | 2,436904 | 0 | 1.643,848974 | 29,823995 |
| TabM | 2,409012 | 0 | 265,376354 | 2,218590 |

Ghi kèm giới hạn: XGBoost chạy CUDA, còn ba run khác CPU; boosting còn khác version XGBoost. Thời gian là số đo từng run, không benchmark phần cứng đồng nhất.

**Hình 5.11 — validation boosting:** dùng `../outputs/report_chapter5_kaggle/validation_boosting_full.png`; ghi rõ đây là các mốc validation được log, không phải toàn bộ 250 vòng.
