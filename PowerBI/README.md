# Báo cáo Power BI

## Ảnh báo cáo Power BI

### 1. Tai nạn theo Severity

![Trang Power BI phân tích tai nạn theo Severity](Snapshots/01_tai_nan_theo_severity.png)

*Ảnh được chụp khi bộ lọc ngày cuối tuần đang chọn True.*

### 2. Top 5 bang theo tổng Distance

![Trang Power BI phân tích top 5 bang theo tổng Distance](Snapshots/02_top_5_bang_distance.png)

### 3. Hạ tầng giao thông

![Trang Power BI phân tích hạ tầng giao thông](Snapshots/03_ha_tang_giao_thong.png)

*Ảnh được chụp khi bộ lọc tiểu bang đang chọn California; kết quả trên trang chịu tác động của bộ lọc này.*


Thư mục chứa `3_PBi.pbix` và `Video_Olap_PBI.pbix`. Báo cáo `3_PBi.pbix` sử dụng kết nối tới cube SSAS của project; để mở trên máy khác cần kiểm tra server, database, quyền truy cập và trạng thái kết nối.

Báo cáo có các trang phân tích Severity, Top 5 bang theo Distance và hạ tầng giao thông. Bộ lọc trên trang tác động đến kết quả hiển thị; khi so sánh số liệu cần kiểm tra trạng thái lọc, đặc biệt bộ lọc tiểu bang trong bảng so sánh toàn quốc với California.

Với kết nối trực tiếp tới SSAS Multidimensional, các calculated member được định nghĩa tại cube bằng MDX. Sau khi cập nhật cube, deploy và kiểm tra lại kết nối trong Power BI. Không chạy lại các script SQL hoặc thay đổi dữ liệu nguồn chỉ để mở báo cáo.
