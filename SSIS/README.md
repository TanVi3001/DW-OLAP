# ETL bằng SSIS

Project SSIS nạp file `Accidents_500.csv` (500.000 dòng) vào kho dữ liệu `US_Accidents_DW` trên SQL Server theo mô hình hình sao: 7 bảng chiều và 1 bảng sự kiện `FACT_ACCIDENT`.

| File | Nội dung |
|---|---|
| [`SSIS.slnx`](SSIS.slnx) | Solution, mở bằng Visual Studio |
| [`SSIS/SSIS.dtproj`](SSIS/SSIS.dtproj) | Project SSIS (target SQL Server 2025) |
| [`SSIS/Package.dtsx`](SSIS/Package.dtsx) | Package ETL duy nhất, chứa toàn bộ luồng nạp |
| [`SSIS/Project.params`](SSIS/Project.params) | Tham số project (hiện để trống) |

## Luồng điều khiển (Control Flow)

Các task chạy tuần tự, mỗi bước chỉ chạy khi bước trước thành công:

```text
Execute SQL Task → DIM_DATE → DIM_TIME → DIM_LOCATION → DIM_TRAFFIC_SIGNAL
                 → DIM_ROAD_STRUCTURE → DIM_SEVERITY → DIM_WEATHER → FACT_ACCIDENT
```

- **Execute SQL Task** chạy đầu tiên để package nạp lại được nhiều lần mà không trùng dữ liệu: `TRUNCATE` bảng `FACT_ACCIDENT` (vì bảng này giữ khóa ngoại), `DELETE` 7 bảng chiều, rồi `DBCC CHECKIDENT ... RESEED, 0` để đặt lại cột tự tăng của `DIM_LOCATION`, `DIM_ROAD_STRUCTURE`, `DIM_TRAFFIC_SIGNAL`, `DIM_WEATHER`.
- **Bảng chiều nạp trước, bảng sự kiện nạp sau cùng**, vì `FACT_ACCIDENT` cần khóa thay thế (surrogate key) đã có trong các bảng chiều.

## Luồng dữ liệu (Data Flow) từng bảng

| Data Flow | Thành phần chính | Xử lý |
|---|---|---|
| `DIM_DATE` | 2 Flat File Source (Start Time, End Time) → Derived Column → Union All → Sort → ADO NET Destination | Tạo dòng ngày cho cả thời điểm bắt đầu và kết thúc; `ID_DATE = YEAR*10000 + MONTH*100 + DAY`; tách năm, quý, tháng, ngày, thứ; `IS_WEEKEND` = Chủ nhật hoặc Thứ bảy. Sort bật loại dòng trùng (EliminateDuplicates). |
| `DIM_TIME` | 2 Flat File Source (Start Time, End Time) → Derived Column → Union All → Sort → ADO NET Destination | `ID_TIME = HOUR*10000 + MINUTE*100 + SECOND`; tách giờ, phút, giây. |
| `DIM_LOCATION` | Flat File Source → Derived Column → Sort → ADO NET Destination | Street rỗng hoặc NULL đổi thành `Unknown`; giữ Street, City, County, State, Timezone. |
| `DIM_TRAFFIC_SIGNAL` | Flat File Source → Sort → ADO NET Destination | Tổ hợp duy nhất của Crossing, Give_Way, Stop, Traffic_Calming, Traffic_Signal. |
| `DIM_ROAD_STRUCTURE` | Flat File Source → Sort → ADO NET Destination | Tổ hợp duy nhất của Amenity, Bump, Junction, No_Exit, Railway, Roundabout, Station. |
| `DIM_SEVERITY` | Flat File Source → Derived Column → Sort → ADO NET Destination | Thêm mô tả `Level 1: Minimal Impact` … `Level 4: Critical Impact`. |
| `DIM_WEATHER` | Flat File Source → Derived Column → Sort → ADO NET Destination | Weather_Condition và Wind_Direction rỗng đổi thành `N/A`. |
| `FACT_ACCIDENT` | Flat File Source → Derived Column → 9 Lookup → ADO NET Destination | Chuẩn hóa chuỗi giống bước nạp chiều, tính lại khóa ngày/giờ bắt đầu và kết thúc, rồi tra 9 Lookup (`DIM_DATE_START`, `DIM_DATE_END`, `DIM_TIME_START`, `DIM_TIME_END`, `DIM_LOCATION`, `DIM_ROAD_STRUCTURE`, `DIM_TRAFFIC_SIGNAL`, `DIM_SEVERITY`, `DIM_WEATHER`) để lấy khóa thay thế. |

Hai chiều `DIM_DATE` và `DIM_TIME` được tra hai lần (bắt đầu và kết thúc). Đây là role-playing dimension (một chiều đóng nhiều vai trò); trong cube SSAS chúng xuất hiện thành `ID START DATE`, `ID END DATE`, `ID START TIME`, `ID END TIME`.

Bước chuẩn hóa chuỗi trong `FACT_ACCIDENT` phải giống hệt bước nạp chiều (`Unknown`, `N/A`, `TRIM`). Nếu lệch, Lookup sẽ không khớp và dòng bị lỗi.

## Kết nối

| Connection Manager | Loại | Giá trị trong package |
|---|---|---|
| `LAPTOP-40H784NV.US_Accidents_DW` | ADO.NET (SqlClient) | Server `LAPTOP-40H784NV`, database `US_Accidents_DW`, Windows Authentication |
| `LAPTOP-40H784NV.US_Accidents_DW1` | OLE DB | Cùng server và database, dùng cho Execute SQL Task |
| `US Accidents Flat File` | Flat File | `D:\OLAP\Pro\archive\Accidents_500.csv` |

## Chạy trên máy khác

1. Tạo database và các bảng bằng [`SQL/QueryProject.sql`](../SQL/QueryProject.sql).
2. Mở `SSIS/SSIS.slnx` bằng Visual Studio có extension **SQL Server Integration Services Projects**. Nếu Visual Studio không mở được `.slnx`, mở `SSIS/SSIS/SSIS.dtproj`.
3. Trong **Connection Managers**, sửa server của hai kết nối SQL và đường dẫn file CSV theo máy của bạn. File CSV nằm trong [`archive/`](../archive/) (lưu bằng Git LFS, chạy `git lfs pull` trước).
4. Chạy package (F5). Execute SQL Task sẽ xóa dữ liệu cũ trước khi nạp, nên **không chạy package lên database đang chứa dữ liệu cần giữ**.
5. Kiểm tra: `FACT_ACCIDENT` có 500.000 dòng.

Chi tiết từng bước kèm ảnh chụp: [`Tai_lieu/Bao_cao/24520814_24521985_SSIS.docx`](../Tai_lieu/Bao_cao/24520814_24521985_SSIS.docx).

[Về trang chính](../README.md)
