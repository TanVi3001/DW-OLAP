# 5.4.7 Đánh giá kết quả mô hình

## Dàn ý nhận xét dựa trên output

1. **Macro-F1:** FT-Transformer đạt 0,405247; XGBoost 0,399768; TabM 0,374560; WCFR–XGBoost 0,352404. Chênh lệch FT so với XGBoost là 0,005479 trong bốn run này. Mỗi phương pháp chỉ có một run được đưa vào bảng, nên chưa đánh giá được độ ổn định qua nhiều seed.
2. **Các metric xếp hạng khác nhau:** FT-Transformer cao nhất về Accuracy, Weighted-F1 và QWK; XGBoost cao nhất về Balanced Accuracy. Trình bày metric chính và bổ sung cùng nhau.
3. **Kết quả theo lớp:** XGBoost có F1 cao nhất ở Severity 1 và 3; FT-Transformer ở Severity 2 và 4. Support rất lệch: 874, 79.647, 16.800, 2.641. Không diễn giải accuracy như chất lượng đều nhau trên mọi lớp.
4. **WCFR–XGBoost:** Macro-F1 thấp hơn XGBoost 0,047364 trong hai run hiện có. Không quy chênh lệch hoàn toàn cho WCFR vì phiên bản XGBoost và thiết bị train khác nhau; selector Top-10 cũng được cố định thay vì sweep K trên validation.
5. **Phạm vi:** kết quả thuộc file 500.000 dòng, seed 217, một split nhóm gần đúng và các cấu hình/thiết bị đã ghi. Đây không phải temporal holdout, nhiều-seed benchmark hay kết luận phổ quát.

## Ảnh cần chèn

Ảnh ở mục này nên là hình tổng hợp Macro-F1 và F1 theo lớp đã giới thiệu ở 5.4.6, không lặp lại screenshot code. Nếu cần minh họa lỗi lớp hiếm, chọn confusion matrix từ cùng run FULL và nêu class labels. Không cắt legend, nhãn trục hay tiêu đề.

## Câu kết gợi ý

“Trong bốn output Kaggle FULL được khảo sát, FT-Transformer đạt Macro-F1 cao nhất, trong khi XGBoost có Balanced Accuracy cao nhất. Hiệu quả theo từng Severity khác nhau giữa các mô hình. Do mới có một lượt chạy mỗi mô hình và điều kiện thiết bị boosting/neural chưa đồng nhất, kết quả được giới hạn trong phạm vi các run này.”
