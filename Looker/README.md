# Looker Studio

| File | Nội dung |
|---|---|
| [US_Accident_Looker.pdf](US_Accident_Looker.pdf) | Bản xuất PDF của báo cáo Looker Studio |
| [Snapshots/](Snapshots/) | Ảnh chụp 3 trang báo cáo, cắt từ bản PDF |
| [extract_looker_data.py](extract_looker_data.py) | Trích 11 cột từ file CSV đã làm sạch thành `looker_data.csv` để tải lên Looker |

## Ảnh báo cáo Looker Studio

### 1. Tai nạn theo Severity (2019–2022)

![Trang Looker phân tích số vụ tai nạn theo Severity từ 2019 đến 2022](Snapshots/01_tai_nan_theo_severity.png)

Ba biểu đồ (cột chồng, cột nhóm, đường) cho cùng một số liệu: số vụ tăng từ 61.852 (2019) lên 113.734 (2022), trong đó mức 2 (Moderate Impact) chiếm phần lớn và ngày càng tăng, còn mức 3 (Severe Impact) giảm dần.

### 2. Top 5 bang theo tổng Distance (2021)

![Trang Looker phân tích top 5 bang có tổng Distance lớn nhất năm 2021](Snapshots/02_top_5_bang_distance.png)

California dẫn đầu với 22.482 vụ và 14.757,67 dặm. Oregon ít vụ nhất trong Top 5 (2.403 vụ) nhưng Distance trung bình cao nhất (1,6 dặm/vụ). Phễu bên phải thể hiện Distance của từng bang so với California (100%).

### 3. Hạ tầng giao thông: toàn quốc và California

![Trang Looker phân tích tai nạn tại các vị trí hạ tầng, toàn quốc và California](Snapshots/03_ha_tang_giao_thong.png)

Toàn quốc, đèn tín hiệu luôn có nhiều vụ nhất nhưng tỷ trọng giảm dần, còn giao lộ tăng. Bảng California cho thấy giao lộ mới là điểm nóng của bang (11.976 vụ so với 8.695 vụ tại đèn tín hiệu, giai đoạn 2016–2023). Hai bảng sắp xếp theo YEAR giảm dần; năm 2023 chỉ có dữ liệu quý 1.

*Ảnh được cắt từ bản PDF xuất với bộ lọc YEAR và STATE đang để trống (tất cả).*

## Tạo lại dữ liệu cho Looker

```powershell
python tools/clean_columns.py archive/Accidents_500.csv us_accident_500_cleaned.csv
python Looker/extract_looker_data.py us_accident_500_cleaned.csv looker_data.csv
```

`looker_data.csv` (~40 MB) không lưu trong repo; chạy lại 2 lệnh trên để tạo. Script in thêm số vụ và tổng Distance của California năm 2021 để đối chiếu với kết quả cube.

[Về trang chính](../README.md)
