# Khối OLAP bằng SSAS

Project SSAS Multidimensional xây cube `US Accidents DW` trên kho `US_Accidents_DW`, phục vụ 15 câu hỏi nghiệp vụ bằng Cube Browser, Excel PivotTable, MDX và Power BI.

| Đường dẫn | Nội dung |
|---|---|
| [`SSAS.slnx`](SSAS.slnx) | Solution, mở bằng Visual Studio |
| [`SSAS/`](SSAS/) | Project: data source, data source view, 8 dimension, cube, partition |
| [`MDX/`](MDX/) | Truy vấn MDX của 15 câu và các bản cập nhật câu b, e, f |
| [`Cap_nhat_b_e_f.md`](Cap_nhat_b_e_f.md) | Ghi chú lần sửa khóa DIM TIME, DIM LOCATION và thêm SUNRISE SUNSET |
| [`backups/`](backups/) | Bản sao lưu trước khi sửa, script XMLA deploy và kết quả kiểm chứng câu b, e, f |

## Cấu trúc project

| File | Vai trò |
|---|---|
| `US Accidents DW.ds` | Data Source kết nối database `US_Accidents_DW` (server `LAPTOP-40H784NV`, Windows Authentication) |
| `US Accidents DW.dsv` | Data Source View gồm 7 bảng chiều và `FACT_ACCIDENT` |
| `*.dim` | 8 dimension (xem bảng dưới) |
| `US Accidents DW.cube` | Cube, measure group, calculated member, named set |
| `US Accidents DW.partitions` | Partition của measure group `FACT ACCIDENT` |
| `SSAS.database`, `SSAS.dwproj` | Thông tin database và project |

### Dimension

| Dimension | Thuộc tính | Hierarchy (phân cấp) |
|---|---|---|
| `DIM DATE` | ID_DATE, FULL DATE, DAY, MONTH, QUARTER, YEAR, DAY OF WEEK, IS WEEKEND | `Hierarchy`: YEAR → QUARTER → MONTH → DAY |
| `DIM TIME` | ID TIME, FULL TIME, HOUR, MINUTE, SECOND | `Hierarchy`: HOUR → MINUTE → SECOND |
| `DIM LOCATION` | ID LOCATION, STREET, CITY, COUNTY, STATE, TIMEZONE | `Location_BEF`: STATE → COUNTY → CITY → STREET |
| `DIM ROAD STRUCTURE` | AMENITY, BUMP, JUNCTION, NO EXIT, RAILWAY, ROUNDABOUT, STATION | – |
| `DIM TRAFFIC SIGNAL` | CROSSING, GIVE WAY, STOP SIGN, TRAFFIC CALMING, TRAFFIC SIGNAL | – |
| `DIM SEVERITY` | ID SEVERITY, SEVERITY DESC | – |
| `DIM WEATHER` | WEATHER CONDITION, WIND DIRECTION | – |
| `FACT ACCIDENT` | Khóa ngoại và SUNRISE SUNSET (Day/Night) | – |

Các thuộc tính con dùng khóa ghép (KeyColumns) để không gộp nhầm khi drill-down, ví dụ tháng 3 của các năm khác nhau:

- `DIM DATE`: QUARTER = YEAR + QUARTER; MONTH = YEAR + MONTH; DAY = YEAR + MONTH + DAY.
- `DIM LOCATION`: COUNTY = STATE + COUNTY; CITY = STATE + COUNTY + CITY; STREET = STATE + COUNTY + CITY + STREET.
- `DIM TIME`: MINUTE = HOUR + MINUTE; SECOND = HOUR + MINUTE + SECOND.

### Cube `US Accidents DW`

- **Measure group `FACT ACCIDENT`**: DISTANCE, TEMPERATURE, HUMIDITY, PRESSURE, VISIBILITY, WIND SPEED, PRECIPITATION, FACT ACCIDENT Count.
- **Role-playing dimension** (một chiều đóng nhiều vai trò): `DIM DATE` gắn vào cube 2 lần thành `ID START DATE`, `ID END DATE`; `DIM TIME` thành `ID START TIME`, `ID END TIME`. Các truy vấn theo thời gian dùng `ID START DATE`.
- **Calculated member** (độ đo tính toán), định nghĩa trong tab Calculations:

| Nhóm | Calculated member | Dùng cho câu |
|---|---|---|
| Số vụ theo hạ tầng, toàn quốc và CA | `US_/CA_Junction`, `US_/CA_Roundabout`, `US_/CA_Railway`, `US_/CA_Traffic_Signal` | a |
| Trung bình | `Average_Distance`, `AVG DISTANCE`, `AVG VISBILITY`, `AVG TEMP`, `AVG HUMIDITY`, `AVG PRESSURE`, `AVG PRECIPITATION`, `AVG WIND SPEED` | c, h–o |
| Tỷ lệ | `Fog_Accident_Rate`, `YoY_Growth_Rate`, `Severity_3_4_Rate`, `Night_Accident_Rate`, `PERCENT ACCIDENTS`, `SEV 3_4 RATIO`, `SEV 4 COUNT`, `SEV 4 RATIO`, `NIGHT ACCIDENTS`, `NIGHT RATIO` | d, g, i, j, m, n |
| Hạ tầng gộp | `JUNCTION ONLY COUNT`, `SIGNAL ONLY COUNT`, `BOTH COUNT`, `INFRA ACCIDENTS`, `INFRA DISTANCE`, `INFRA VISIBILITY`, `INFRA AVG DISTANCE`, `INFRA AVG VISIBILITY` | m, o |

`INFRA ACCIDENTS` đếm vụ ở giao lộ **hoặc** có đèn tín hiệu theo công thức A + B − (A ∩ B), để mỗi vụ chỉ tính một lần. Tên `AVG VISBILITY` trong cube viết thiếu chữ "I"; truy vấn phải gọi đúng tên này.

- **Named set** (tập hợp đặt tên): `Top_City_Severity4_Year2021` (b), `TX_Cities_Over_1000` (c), `States_Fog_Rate_Over_5Pct` (d), `Top5_CA_Street_City_Night_Signal` (f), `ExtremesStates` (j).

## Truy vấn MDX

| File | Nội dung |
|---|---|
| [`MDX/Query_US_Accident.mdx`](MDX/Query_US_Accident.mdx) | Bản tổng hợp 15 câu: a–g và 8–15 (câu 8 có 2 phần) |
| [`MDX/MDXQuery1.mdx`](MDX/MDXQuery1.mdx) | Bản viết riêng câu a–g, có chú thích từng bước |
| [`MDX/b_cap_nhat.mdx`](MDX/b_cap_nhat.mdx) | Câu b: Severity 4, quý 2/2021, giữ mọi thành phố đồng hạng |
| [`MDX/e_cap_nhat.mdx`](MDX/e_cap_nhat.mdx) | Câu e: tháng, quý, năm trong một kết quả, tách ngày/đêm và cuối tuần |
| [`MDX/f1_cap_nhat.mdx`](MDX/f1_cap_nhat.mdx), [`MDX/f2_cap_nhat.mdx`](MDX/f2_cap_nhat.mdx) | Câu f: tai nạn ban đêm có đèn tín hiệu theo bang, rồi drill-down bang cao nhất |

Chạy trong SSMS: kết nối **Analysis Services** → chọn database `SSAS` → **New Query → MDX** → chọn cube `US Accidents DW` → dán truy vấn → Execute (F5).

## Deploy và Process

1. Mở `SSAS.slnx` bằng Visual Studio có extension **Microsoft Analysis Services Projects**. Nếu Visual Studio không mở được `.slnx`, mở `SSAS/SSAS.dwproj`.
2. Sửa kết nối trong `US Accidents DW.ds` theo SQL Server của bạn. Kho `US_Accidents_DW` phải được nạp xong bằng [SSIS](../SSIS/README.md) trước.
3. Chuột phải project → **Properties → Deployment**: đặt `Server` (máy của nhóm dùng `localhost\SSASMD`) và `Database` = `SSAS`.
4. Chuột phải project → **Deploy**. Sau khi thêm hoặc sửa calculated member chỉ cần Deploy lại với Processing Option `Default`. Khi đổi dimension hoặc khóa thì chọn **Process Full**.
5. Trong SSMS, chuột phải database → **Refresh**. Mở cửa sổ MDX mới thì calculated member và named set mới mới hiện trong Metadata. Trong Cube Browser bấm **Reconnect**; trong Excel bấm **Refresh**.

Có thể deploy bằng PowerShell: [`tools/deploy_ssas_bef.ps1`](../tools/deploy_ssas_bef.ps1). Sau đó chạy [`tools/verify_ssas_bef.ps1`](../tools/verify_ssas_bef.ps1) để đối chiếu câu b, e, f; kết quả ghi vào `backups/bef_verification.json`.

Deploy ghi đè cube trên server bằng bản trong project. Nếu ai đó đã sửa trực tiếp trên server bằng SSMS, hãy **Back Up** database trước khi deploy.

[Về trang chính](../README.md)
