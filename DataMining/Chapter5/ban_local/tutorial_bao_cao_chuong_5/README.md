# Tutorial viết báo cáo Chương 5

Các file hướng dẫn theo bố cục Chương 5 của PDF mẫu: mô tả dữ liệu → tiền xử lý → chuẩn bị train → từng mô hình → so sánh và đánh giá. Nội dung bám bốn output Kaggle FULL đã có và bốn notebook tách theo tác vụ.

## Thứ tự sử dụng

1. [5.1 Mô tả bộ dữ liệu](../HUONG_DAN_VIET_MUC_5_1.md)
2. [5.2 Kiểm tra và tiền xử lý dữ liệu](02_MUC_5_2_TIEN_XU_LY.md)
3. [5.3 Chuẩn bị dữ liệu để huấn luyện](03_MUC_5_3_CHUAN_BI_HUAN_LUYEN.md)
4. [5.4.1 Đánh giá mô hình](04_MUC_5_4_1_METRICS.md)
5. [5.4.2 XGBoost](05_MUC_5_4_2_XGBOOST.md)
6. [5.4.3 WCFR–XGBoost](06_MUC_5_4_3_WCFR_XGBOOST.md)
7. [5.4.4 FT-Transformer](07_MUC_5_4_4_FT_TRANSFORMER.md)
8. [5.4.5 TabM](08_MUC_5_4_5_TABM.md)
9. [5.4.6 So sánh kết quả](09_MUC_5_4_6_SO_SANH.md)
10. [5.4.7 Đánh giá kết quả](10_MUC_5_4_7_DANH_GIA.md)
11. [Kết luận, tài liệu tham khảo và phụ lục ảnh](11_KET_LUAN_TAI_LIEU_PHU_LUC.md)

## Cách chụp code và output

- Dùng notebook mới trong `notebooks/`, chạy **Run All** sau khi gắn `Accidents_500.csv`. Cell number bên dưới được tính từ đầu file và áp dụng cho các bản notebook hiện tại trong workspace.
- Với mỗi hình minh chứng, chụp code trước và output ngay dưới cell tương ứng sau khi cell chạy thành công. Nếu output tạo bảng hoặc biểu đồ dài, chụp thành ảnh riêng, giữ đủ tiêu đề, tên mô hình, chế độ FULL và đơn vị.
- Output notebook Kaggle đã lưu trong `D:\OLAP\Pro\DataMining\Output` là các run cũ, dùng đúng run ID và có thể khác số cell sau khi tách notebook. Không trộn ảnh từ run cũ với số cell của notebook mới.
- Hình metric so sánh bốn mô hình là hình tổng hợp từ output đã xác minh; không giả định có một cell so sánh chung trong notebook riêng.
- Chỉ đưa vào báo cáo ảnh output có `FULL` và trạng thái `success`. Nếu chạy lại ra số khác, cập nhật bảng/hình cùng một run đồng bộ.

## Quy cách báo cáo

Giữ heading 5.1, 5.1.1, 5.1.2 ... theo PDF mẫu, Times New Roman 13 và giãn dòng 1,5 theo báo cáo hiện tại. Không xưng “nhóm” hoặc “tôi” trong nội dung mục nếu cần giữ văn phong khách quan. Severity là mức ảnh hưởng giao thông theo dữ liệu, không phải số người bị thương/vong. Các kết quả hiện tại mô tả riêng bốn run Kaggle FULL đã lưu.

Số bảng/hình trong từng file là số gợi ý; sau khi ghép chương, đánh lại theo thứ tự xuất hiện trong toàn bộ tài liệu.
