# Kết luận, tài liệu tham khảo và phụ lục ảnh

## Kết luận chương

Bốn notebook Kaggle FULL ghi nhận trạng thái `success` trên 99.962 mẫu test. Trong các output đã lưu, Macro-F1 lần lượt là FT-Transformer 0,405247; XGBoost 0,399768; TabM 0,374560; WCFR–XGBoost 0,352404. XGBoost có Balanced Accuracy cao nhất. Kết luận chỉ áp dụng cho file, seed, split, cấu hình và môi trường thực thi được báo cáo; cần thêm nhiều seed và môi trường thống nhất để so sánh chắc hơn.

## Tài liệu tham khảo

Giữ đúng các tài liệu thực sự được trích trong thân bài và thống nhất cách đánh số [1]–[6]:

1. Chen, T. và Guestrin, C. (2016), “XGBoost: A Scalable Tree Boosting System”, DOI 10.1145/2939672.2939785.
2. Zhou, H., Wang, X. và Zhang, Y., “Feature selection based on weighted conditional mutual information”, DOI 10.1016/j.aci.2019.12.003.
3. Alobidan, Y. A. và cộng sự (2026), bài ứng dụng WCFR trên U.S. Accidents, DOI 10.3390/electronics15061308.
4. Gorishniy, Y. và cộng sự (2021), “Revisiting Deep Learning Models for Tabular Data”, NeurIPS; arXiv:2106.11959.
5. Gorishniy, Y. và cộng sự (2025), “TabM: Advancing Tabular Deep Learning With Parameter-Efficient Ensembling”, ICLR; arXiv:2410.24210.
6. Kaggle, “Accidents in US”, file `Accidents_500.csv`.

Đối chiếu thông tin xuất bản/DOI trước khi nộp; không dùng điểm benchmark paper thay cho kết quả dataset này.

## Phụ lục: bảng vị trí chụp

Nêu quy ước: cell được đếm từ đầu notebook gồm cả Markdown; execution count `In[n]` có thể khác; số dòng tính từ đầu code cell. Ghi notebook, cell, dòng code và output cần thấy.

| Chủ đề | Notebook/cell mới | Chụp |
|---|---|---|
| Config | Mỗi notebook model, cell 6 | `MODE=FULL`, seed, model/cấu hình |
| Đọc CSV | XGBoost, cell 14 | Code và output shape/checksum |
| Schema | XGBoost, cell 16 | Code và một phần bảng schema |
| Duplicate/time | XGBoost, cell 18 | Code và output |
| Phân bố Severity | XGBoost, cell 20 | Code, counts và chart |
| Features/leakage | XGBoost, cell 23/27/29 | Danh sách feature, hàm xử lý và shape X/y |
| Split | XGBoost, cell 34/38 | Code chia, class counts, lưu split |
| Model results | XGB 61/66; WCFR 68/73; FT 66/71; TabM 66/71 | Log training, bảng metric, confusion/curves |

Đối với cell số liệu khác ở các notebook khác, kiểm tra lại notebook thực tế sau khi upload; số cell sẽ đổi nếu notebook được sửa. Không gắn screenshot của một run vào bảng kết quả từ run khác.
