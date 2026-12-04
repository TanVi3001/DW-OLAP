# Báo cáo Power BI

Thư mục chứa `3_PBi.pbix` và `Video_Olap_PBI.pbix`. Báo cáo `3_PBi.pbix` sử dụng kết nối tới cube SSAS của project; để mở trên máy khác cần kiểm tra server, database, quyền truy cập và trạng thái kết nối.

Báo cáo có các trang phân tích Severity, Top 5 bang theo Distance và hạ tầng giao thông. Bộ lọc trên trang tác động đến kết quả hiển thị; khi so sánh số liệu cần kiểm tra trạng thái lọc, đặc biệt bộ lọc tiểu bang trong bảng so sánh toàn quốc với California.

Với kết nối trực tiếp tới SSAS Multidimensional, các calculated member được định nghĩa tại cube bằng MDX. Sau khi cập nhật cube, deploy và kiểm tra lại kết nối trong Power BI. Không chạy lại các script SQL hoặc thay đổi dữ liệu nguồn chỉ để mở báo cáo.
