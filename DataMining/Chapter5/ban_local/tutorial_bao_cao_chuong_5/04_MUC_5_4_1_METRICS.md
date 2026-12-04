# 5.4.1 Đánh giá mô hình

## Nội dung viết vào báo cáo

Các mô hình được đánh giá trên cùng số mẫu test đã ghi trong output. Macro-F1 là metric chính vì phân bố nhãn không đều. Accuracy, Weighted-F1, Balanced Accuracy, QWK và Precision/Recall/F1 theo lớp được báo cáo bổ sung. Confusion matrix giữ thứ tự Severity 1, 2, 3, 4.

$$Precision_c=\frac{TP_c}{TP_c+FP_c},\qquad Recall_c=\frac{TP_c}{TP_c+FN_c}$$

$$F1_c=\frac{2Precision_c Recall_c}{Precision_c+Recall_c},\qquad MacroF1=\frac{1}{4}\sum_{c=1}^{4}F1_c$$

Macro-F1 lấy trung bình đều giữa bốn lớp; Weighted-F1 cân theo support; Balanced Accuracy là trung bình recall các lớp. QWK áp trọng số bậc hai cho sai lệch giữa các nhãn có thứ tự. Loss validation như `mlogloss` hoặc weighted Cross-Entropy theo dõi quá trình huấn luyện, không thay cho metric test.

## Ảnh cần chèn

**📸 Hình 5.4a — code đánh giá.** Trong notebook XGBoost, cell 52 chụp `add_success` phần gọi metric và lưu confusion matrix; lấy khoảng dòng 1–38. Caption: *Hàm tổng hợp metric trên nhãn test và confusion matrix.*

**📸 Hình 5.4b — output chung.** Sau Run All, cell 66 của XGBoost, 73 của WCFR–XGBoost, 71 của FT-Transformer và 71 của TabM hiển thị bảng metric và biểu đồ Macro-F1. Không ghép các kết quả từ những lần chạy khác nhau. Với class-level scores, chụp bảng `class_metrics`/classification report từ đúng output đã lưu.

## Điều cần tránh

Không kết luận từ Accuracy đơn lẻ; không gọi loss là metric test; không đọc confusion matrix như số tai nạn thương vong. Hãy ghi test support cạnh các metric theo lớp.
