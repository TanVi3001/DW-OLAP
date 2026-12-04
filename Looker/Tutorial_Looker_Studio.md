# Hướng dẫn tạo báo cáo Looker Studio cho đề tài US Accidents

Tài liệu hướng dẫn phần Looker Studio **tiếp nối phần Power BI** trong báo cáo của nhóm. Bố cục và cách ghi nhận ảnh tham khảo Chương 4.2 của PDF mẫu: sau bước quan trọng, chụp màn hình, chèn ảnh cùng chú thích rồi mới tiếp tục.

> **Phạm vi:** Báo cáo Google Docs của nhóm đã được đọc ở chế độ chỉ đọc; không chỉnh sửa tài liệu gốc. Tutorial này tái hiện ba report Power BI hiện có bằng Looker Studio, không tạo câu hỏi nghiệp vụ mới.

---

## 1. Phạm vi và ba report cần làm

| Looker Studio report | Câu truy vấn/Report Power BI trong báo cáo nhóm | Thành phần chính |
|---|---|---|
| **Report 1 — Tai nạn theo Severity** | Số vụ theo mức độ nghiêm trọng từ năm 2019–2022 | Stacked column, clustered column, line; Start_Time theo năm, Severity; controls State, IS_WEEKEND, SUNRISE_SUNSET, Severity |
| **Report 2 — Top 5 bang theo Distance** | Top 5 bang theo tổng DISTANCE năm 2021, kèm số vụ và Distance trung bình | Horizontal bar, funnel, matrix/table; STATE → CITY drill-down |
| **Report 3 — Hạ tầng giao thông** | Theo năm: Junction, Traffic Signal, Railway, Roundabout; đối chiếu toàn quốc và California | Area chart, 100% stacked column, bảng đối chiếu; YEAR và STATE controls |

> Looker Studio dùng các **cột thô của CSV**, không tự nhận các tên dimension/measure của SSAS. Ví dụ trong CSV là `Start_Time`, `Severity`, `Distance(mi)`, `State`, `Junction`. Ta sẽ dựng lại biểu đồ từ các cột đó mà không thay đổi câu hỏi hay nội dung Google Docs report.

## 2. Chuẩn bị toàn bộ dataset CSV

Theo PDF mẫu, dùng connector **CSV File Upload** và tải dữ liệu CSV vào Looker Studio. Trong repository, file thực hành đầy đủ là `archive/Accidents_500.csv` với 500.000 bản ghi (khoảng 188 MB); file `archive/Accidents(16-23).csv` có dung lượng khoảng 1.09 GB.

### 2.1. Chọn và kiểm tra file nguồn

1. Dùng `archive/Accidents_500.csv` làm dữ liệu đầy đủ cho các report, không dùng sample hoặc vài dòng minh họa.
2. Mở CSV kiểm tra header và các trường cần dùng: `ID`, `Start_Time`, `Severity`, `Distance(mi)`, `City`, `State`, `Weather_Condition`, `Junction`, `Railway`, `Roundabout`, `Traffic_Signal`, `Sunrise_Sunset`, `IS_WEEKEND` (nếu có trong file nguồn).
3. Ghi nhận số dòng nguồn (500.000 bản ghi) để đối chiếu sau khi tải.

**Chụp và chèn ngay tại đây:** chụp thư mục `archive` và file `Accidents_500.csv`. Chú thích **Hình 4.2.1. Chọn dataset US Accidents đầy đủ 500.000 bản ghi**.

### 2.2. Lưu ý dung lượng CSV File Upload

File `Accidents_500.csv` khoảng 188 MB, nên có thể vượt giới hạn upload của CSV connector/tài khoản. Hãy thử upload toàn bộ file và kiểm tra thông báo giới hạn thực tế trong Looker Studio.

- Nếu upload thành công và preview cho thấy dataset đầy đủ: tiếp tục bước 3.
- Nếu connector từ chối vì kích thước: không thay bằng sample và không tự chia nhỏ nếu không có cách append được hỗ trợ. Đưa toàn bộ CSV vào một nguồn staging đầy đủ (ví dụ BigQuery, nếu được phép) rồi chọn connector BigQuery trong Looker Studio. Báo cáo phải ghi đúng nguồn thực tế sử dụng.
- Không khẳng định CSV Upload đã nạp toàn bộ dữ liệu khi UI báo lỗi hoặc không xác nhận được.

**Giới hạn connector (tài liệu Google):** CSV File Upload giới hạn mỗi file ở **100 MB** và có giới hạn số dòng mỗi dataset. File `Accidents_500.csv` trong repository khoảng **188 MB**, nên dự kiến **không thể upload nguyên file** bằng connector này. PDF mẫu dùng CSV File Upload cho dataset của họ; dataset của nhóm mình lớn hơn giới hạn. Để đưa **toàn bộ 500.000 dòng** vào Looker Studio, nên tải nguyên file lên **BigQuery** rồi kết nối qua connector BigQuery (hoặc xin giảng viên chấp thuận nguồn phù hợp). Không chia thành file nhỏ nếu chưa xác minh Looker Studio có thể append các phần thành cùng một nguồn với đầy đủ, không trùng/thiếu dòng.

**Chụp và chèn ngay tại đây:** chụp upload thành công/preview; nếu bị từ chối, chụp thông báo giới hạn. Chú thích **Hình 4.2.2. Upload toàn bộ dataset hoặc ghi nhận giới hạn của CSV connector**.

### 2.3. Kiểm tra schema sau khi nạp

Trong panel data source, xác nhận:
- `Start_Time`: Date & Time (dùng để chọn Year và trục thời gian)
- `ID`: Text (dùng làm mã vụ; đếm distinct ID để đếm vụ)
- `Severity`, `Distance(mi)`, `Temperature(F)`, `Visibility(mi)`: Number
- `State`, `City`, `Weather_Condition`, `Sunrise_Sunset`: Text
- Cờ `Junction`, `Traffic_Signal`, `Railway`, `Roundabout`: Boolean hoặc giá trị text True/False

Nếu type tự nhận dạng không đúng, chỉnh schema. Không loại bỏ bản ghi hoặc các cột cần cho ba report.

**Chụp và chèn ngay tại đây:** chụp danh sách field/type và kiểm tra preview. Chú thích **Hình 4.2.3. Kiểm tra schema của dataset đầy đủ**.

---

## 3. Tạo report mới và thêm nguồn dữ liệu

### Bước 1: Tạo Blank Report

1. Mở Looker Studio và đăng nhập tài khoản Google.
2. Tại trang chính, chọn **Create → Report** hoặc **Blank Report**.
3. Looker Studio mở report mới và yêu cầu chọn data source.

**Chụp và chèn ngay tại đây:** chụp trang chính và thao tác tạo report trống. Chú thích **Hình 4.2.5. Khởi tạo báo cáo Looker Studio**.

### Bước 2: Chọn CSV File Upload và nạp dataset đầy đủ

1. Trong danh sách Google Connectors, tìm **CSV File Upload**.
2. Chọn connector, chọn hoặc tải lên **toàn bộ** `archive/Accidents_500.csv`.
3. Kiểm tra delimiter, encoding và preview; xác nhận file/preview tương ứng với dataset đầy đủ, không phải sample.
4. Nhấn **Add**, sau đó **Add to report** nếu Looker Studio yêu cầu.
5. Tạo các trang Report 1–3 trong cùng report và dùng chung data source khi có thể.

**Chụp và chèn ngay tại đây:** chụp connector CSV File Upload và tên file dataset đầy đủ. Chú thích **Hình 4.2.6. Chọn CSV File Upload và dataset đầy đủ**.

**Chụp và chèn ngay tại đây:** chụp preview CSV và nút Add. Chú thích **Hình 4.2.7. Kiểm tra dữ liệu trước khi thêm vào report**.

### Bước 3: Kiểm tra schema

1. Trong panel **Data** bên phải, xác nhận các trường đã xuất hiện.
2. Đảm bảo YEAR và các measure có kiểu Number; nhãn có kiểu Text.
3. Nếu phát hiện kiểu dữ liệu sai, chỉnh trong schema/data source trước khi thêm biểu đồ.

**Chụp và chèn ngay tại đây:** chụp panel Data với tên trường và kiểu dữ liệu. Chú thích **Hình 4.2.8. Kiểm tra schema nguồn dữ liệu**.

---

## 4. Looker Studio Report 1 — Tai nạn theo Severity, 2019–2022

### Bước 1: Tạo trang và thêm ba biểu đồ trống

1. Đổi tên trang thành **Tai nạn theo mức độ nghiêm trọng**.
2. Nhấn **Add a chart** trên toolbar.
3. Thêm **Stacked column chart**, **Clustered column chart** và **Line chart**.
4. Sắp xếp ba khung biểu đồ gọn trên trang, chừa chỗ cho dropdown controls.

**Chụp và chèn ngay tại đây:** chụp ba biểu đồ trống trên trang Report 1. Chú thích **Hình 4.2.9. Thêm ba biểu đồ cho Report 1**.

### Bước 2: Cấu hình Stacked column chart

1. Chọn biểu đồ cột xếp chồng.
2. Trong tab **Setup**, đặt:
   - **Dimension**: `Start_Time`, chọn granularity **Year**.
   - **Breakdown dimension**: `Severity` (giá trị 1–4 trong nguồn; dùng nhãn nếu đã tạo và xác minh calculated field tương ứng).
   - **Metric**: `ID` với aggregation **Count Distinct** để đếm các vụ tai nạn duy nhất.
3. Thêm filter `Start_Time`/Year, chỉ giữ 2019–2022.

**Chụp và chèn ngay tại đây:** chụp cấu hình fields và biểu đồ. Chú thích **Hình 4.2.10. Tai nạn theo YEAR và SEVERITY_DESC — stacked column**.

### Bước 3: Cấu hình Clustered column chart

1. Chọn biểu đồ cột nhóm.
2. **Dimension**: `Start_Time` (granularity Year).
3. **Breakdown dimension**: `Severity`.
4. **Metric**: `ID` (Count Distinct).
5. Giữ filter năm = 2019–2022.

**Chụp và chèn ngay tại đây:** chụp biểu đồ cột nhóm và panel Setup. Chú thích **Hình 4.2.11. Tai nạn theo YEAR và SEVERITY_DESC — clustered column**.

### Bước 4: Cấu hình Line chart

1. Chọn Line chart.
2. **Dimension**: `Start_Time` (granularity Year).
3. **Breakdown dimension**: `Severity`.
4. **Metric**: `ID` (Count Distinct).
5. Sắp xếp Year tăng dần và giữ filter 2019–2022.

**Chụp và chèn ngay tại đây:** chụp biểu đồ đường sau khi cấu hình. Chú thích **Hình 4.2.12. Xu hướng tai nạn theo năm và severity**.

### Bước 5: Thêm controls và hoàn thiện trang

1. Chọn **Add a control → Drop-down list**.
2. Tạo dropdown cho `State`, `IS_WEEKEND` (nếu có cột này trong file nguồn), `Sunrise_Sunset` và `Severity`.
3. Đặt tiêu đề từng control bằng tiếng Việt; đặt Style thành Dropdown nếu tùy chọn có sẵn.
4. Đặt tiêu đề trang và bật legend/nhãn dữ liệu khi phù hợp.

**Chụp và chèn ngay tại đây:** chụp toàn trang Report 1 với ba charts và controls. Chú thích **Hình 4.2.13. Report 1 hoàn chỉnh — tai nạn theo mức độ nghiêm trọng**.

---

## 5. Looker Studio Report 2 — Top 5 bang theo tổng Distance năm 2021

### Bước 1: Tạo trang mới và thêm nguồn dữ liệu

1. Tạo trang mới, đặt tên **Top 5 bang theo tổng Distance năm 2021**.
2. Chọn **Resource → Manage added data sources → Add a data source**.
3. Chọn data source toàn dataset `Accidents_500.csv` đã thêm ở Mục 3. Nếu connector yêu cầu source riêng theo trang, chọn lại cùng file đầy đủ (không tạo file tổng hợp riêng).

**Chụp và chèn ngay tại đây:** chụp trang Report 2 và data source vừa thêm. Chú thích **Hình 4.2.14. Tạo trang Report 2 và thêm dữ liệu Distance**.

### Bước 2: Tạo biểu đồ thanh Top 5

1. Chọn **Add a chart → Bar → Horizontal bar chart**.
2. **Dimension**: `State`.
3. **Metric**: `Distance(mi)` (Sum).
4. Trong **Sort**, chọn `Distance(mi)` giảm dần.
5. Trong phần Filter, tạo Top N filter cho `STATE`:
   - Show: Top 5.
   - By value: `Distance(mi)` (Sum).
   - Nhấn Apply.
6. Bảo đảm dữ liệu giới hạn ở năm 2021.

**Chụp và chèn ngay tại đây:** chụp cấu hình Top N = 5 và biểu đồ thanh. Chú thích **Hình 4.2.15. Top 5 bang theo tổng Distance**.

### Bước 3: Thêm biểu đồ Funnel và bảng/ma trận

1. Thêm **Funnel chart**; Dimension = `State`, Metric = `Distance(mi)` (Sum). Áp dụng cùng Top 5 filter.
2. Thêm **Table** hoặc **Pivot table**:
   - Dimensions: `State`, `City`.
   - Metrics: `Distance(mi)` (Sum), `ID` (Count Distinct), và `Distance(mi)` lần thứ hai với aggregation **Average** (đổi nhãn thành Distance trung bình).
3. Nếu có CITY, kiểm tra thao tác drill-down từ bang xuống thành phố.

**Chụp và chèn ngay tại đây:** chụp Funnel và bảng/ma trận. Chú thích **Hình 4.2.16. Funnel và bảng chi tiết Top 5 bang**.

### Bước 4: Hoàn thiện Report 2

1. Đặt tiêu đề rõ ràng cho từng biểu đồ.
2. Kiểm tra thứ tự bang giảm dần theo tổng Distance.
3. Nhận xét dựa trên số liệu CSV thực tế, không dùng các giá trị ví dụ trong tutorial.

**Chụp và chèn ngay tại đây:** chụp toàn trang Report 2 đã hoàn thiện. Chú thích **Hình 4.2.17. Report 2 hoàn chỉnh — Top 5 bang theo tổng Distance**.

---

## 6. Looker Studio Report 3 — Hạ tầng giao thông US và California

### Bước 1: Tạo trang mới và thêm nguồn dữ liệu

1. Tạo trang **Hạ tầng giao thông: Toàn quốc và California**.
2. Dùng cùng data source toàn dataset `Accidents_500.csv`.
3. Kiểm tra `Start_Time`, các cờ `Junction`, `Traffic_Signal`, `Railway`, `Roundabout`, `State` và `ID` có đúng kiểu dữ liệu.

**Chụp và chèn ngay tại đây:** chụp schema data source. Chú thích **Hình 4.2.18. Nguồn dữ liệu hạ tầng giao thông US và CA**.

### Bước 2: Tạo calculated fields đếm vụ theo cờ hạ tầng

CSV gốc không có các measure SSAS như `US_JUNCTION`/`CA_JUNCTION`. Tạo các calculated fields trong data source bằng cách chọn **Add a field**. Ví dụ field `JUNCTION_COUNT`:

```text
CASE WHEN Junction = TRUE THEN 1 ELSE 0 END
```

Tạo tương tự các field `TRAFFIC_SIGNAL_COUNT`, `RAILWAY_COUNT`, `ROUNDABOUT_COUNT` bằng cách thay tên cột cờ trong điều kiện. Với mỗi field, đặt aggregation mặc định là **Sum** trong chart.

> Nếu Boolean trong schema được nhận là text, chọn giá trị đúng theo preview (ví dụ `"True"`) thay vì Boolean literal `TRUE`. Kiểm tra kết quả trước khi dùng.

**Chụp và chèn ngay tại đây:** chụp màn hình một calculated field đã tạo và danh sách các field hạ tầng. Chú thích **Hình 4.2.19. Tạo calculated fields đếm tai nạn theo cờ hạ tầng**.

### Bước 3: Area chart — xu hướng theo năm

1. Thêm **Area chart**.
2. Dimension: `Start_Time` (đặt granularity theo Year).
3. Metrics: `JUNCTION_COUNT`, `TRAFFIC_SIGNAL_COUNT`, `RAILWAY_COUNT`, `ROUNDABOUT_COUNT` (Sum).
4. Sắp xếp năm tăng dần.
5. Đặt tiêu đề **Xu hướng tai nạn tại các vị trí hạ tầng toàn quốc theo năm**.

**Chụp và chèn ngay tại đây:** chụp Area chart và cấu hình. Chú thích **Hình 4.2.20. Xu hướng tai nạn hạ tầng toàn quốc theo năm**.

### Bước 4: 100% stacked column — tỷ trọng hạ tầng

1. Thêm **100% stacked column chart**.
2. Dimension: `Start_Time` (granularity Year).
3. Metrics: `TRAFFIC_SIGNAL_COUNT`, `JUNCTION_COUNT`, `RAILWAY_COUNT`, `ROUNDABOUT_COUNT` (Sum).
4. Đặt tiêu đề **Cơ cấu tỷ trọng các loại hạ tầng giao thông qua các năm**.
5. Xác nhận các cột thể hiện tỷ trọng phần trăm.

**Chụp và chèn ngay tại đây:** chụp biểu đồ 100% stacked column. Chú thích **Hình 4.2.21. Tỷ trọng tai nạn theo loại hạ tầng**.

### Bước 5: Table — đối chiếu toàn quốc và California

1. Thêm **Table** cho phạm vi toàn quốc; dimensions: `Start_Time` (Year), metrics là bốn calculated fields (Sum).
2. Tạo bản sao biểu đồ/bảng và thêm **chart-level filter** `State = CA` để hiển thị California.
3. Sắp xếp năm tăng dần.
4. Đổi tên field/tiêu đề sang tiếng Việt dễ đọc, ví dụ “Đèn tín hiệu — Toàn quốc” và “Đèn tín hiệu — California”.

> Cột raw có cờ True/False. Calculated fields đếm vụ có cờ True; bộ lọc chart-level `State = CA` tạo chuỗi California. Không tạo giá trị giả `US_*`/`CA_*` nếu không có trong CSV.

**Chụp và chèn ngay tại đây:** chụp bảng đối chiếu US/CA. Chú thích **Hình 4.2.22. Bảng so sánh số vụ hạ tầng toàn quốc và California**.

### Bước 6: Thêm controls và hoàn thiện Report 3

1. Thêm dropdown/date control dùng `Start_Time`, hoặc tạo field Year từ `Start_Time` nếu cần.
2. Thêm dropdown control `State` nếu cần lọc một bang cụ thể; để so sánh US và CA, dùng một biểu đồ toàn quốc và một biểu đồ với chart filter `State = CA`, hoặc dùng các series/chart riêng.
3. Định dạng màu sắc, legend và border nhất quán giữa các visuals.
4. Đặt tiêu đề cho trang và các biểu đồ.

**Chụp và chèn ngay tại đây:** chụp toàn trang Report 3 với visuals và controls. Chú thích **Hình 4.2.23. Report 3 hoàn chỉnh — hạ tầng giao thông US và California**.

---

## 7. Kết quả, nhận xét và chụp ảnh vào báo cáo

### 7.1. Đối chiếu với Power BI report

Sau khi hoàn thành Looker Studio, đối chiếu ba report với các trang Power BI đã có trong báo cáo nhóm:

| Looker Studio | Nội dung cần khớp với Power BI |
|---|---|
| Report 1 | Số vụ theo YEAR và SEVERITY_DESC trong giai đoạn 2019–2022; cùng các filter STATE, IS_WEEKEND, SUNRISE_SUNSET, severity |
| Report 2 | Top 5 bang theo tổng DISTANCE năm 2021; cùng số vụ, Distance trung bình và drill-down nếu nguồn có CITY |
| Report 3 | Xu hướng các measure hạ tầng theo năm và bảng đối chiếu US/CA |

Ghi nhận kết quả thực tế từ Looker Studio. Không copy số liệu ví dụ trong tài liệu này thành kết quả nếu chúng chưa được kiểm tra từ CSV/cube.

### 7.2. Quy trình chụp và chèn ảnh

1. Chụp từng bước ngay sau khi hoàn tất, bằng **Win + Shift + S**.
2. Chụp đủ ngữ cảnh cần chứng minh: chart, Setup fields, filter/control hoặc kết quả.
3. Lưu PNG vào `Tai_lieu/Bao_cao/Hinh_Looker_Studio/` với tên `Hinh_4_2_01.png`, `Hinh_4_2_02.png`, ...
4. Trong **bản báo cáo đang soạn của nhóm**, chèn ảnh ngay sau phần mô tả bước tương ứng.
5. Dùng caption theo thứ tự Hình 4.2.1–4.2.22 (hoặc điều chỉnh prefix theo số chương thực tế).
6. Lưu bản báo cáo theo quy trình nhóm. **Không chỉnh sửa Google Docs report gốc trong quá trình làm tutorial này.**

### 7.3. Danh sách ảnh đề xuất

| Hình | Nội dung | Chèn sau |
|---|---|---|
| 4.2.1–4.2.4 | CSV đầu vào và kiểm tra schema | Phần chuẩn bị dữ liệu |
| 4.2.5–4.2.8 | Tạo report, chọn CSV connector, xem preview/schema | Mục 3 |
| 4.2.9–4.2.13 | Report 1: thêm và cấu hình 3 charts, controls, trang hoàn chỉnh | Mục 4 |
| 4.2.14–4.2.17 | Report 2: nguồn dữ liệu, Top 5 chart, funnel/table, trang hoàn chỉnh | Mục 5 |
| 4.2.18–4.2.23 | Report 3: nguồn, calculated fields, area, 100% stacked, bảng, trang hoàn chỉnh | Mục 6 |

### 7.4. Checklist trước khi hoàn tất

- [ ] Google Docs report gốc không bị chỉnh sửa
- [ ] Nguồn là toàn bộ dataset `Accidents_500.csv` (500.000 bản ghi), không phải sample hoặc CSV tổng hợp thay thế
- [ ] Report 1 dùng đúng YEAR 2019–2022 và SEVERITY_DESC
- [ ] Report 2 dùng đúng năm 2021, Top N = 5 theo TOTAL_DISTANCE
- [ ] Report 3 dùng calculated fields từ các cột cờ raw và có chart filter `State = CA` cho phần California
- [ ] Đã kiểm tra các số liệu Looker Studio với report Power BI tương ứng
- [ ] Các hình được chụp rõ, có caption và đặt ngay sau bước mô tả
- [ ] Đã thay mọi số liệu minh họa bằng số liệu thực tế trước khi nộp

---

## 8. Lưu ý và giới hạn

1. **Nguồn dữ liệu:** Quy trình trong PDF mẫu là CSV File Upload. Tutorial này dùng toàn bộ `Accidents_500.csv`; không dùng các CSV kết quả tổng hợp riêng.
2. **Giới hạn kích thước:** File dataset khoảng 188 MB. CSV File Upload có thể áp giới hạn khác nhau theo connector/tài khoản. Nếu bị từ chối, ghi nhận lỗi và dùng phương án staging toàn bộ dữ liệu (ví dụ BigQuery) được giảng viên chấp thuận; không chuyển sang sample.
3. **Làm mới dữ liệu:** Nếu dữ liệu thay đổi, cập nhật/tải lại toàn bộ CSV hoặc chọn connector có refresh phù hợp với môi trường.
4. **Đếm bản ghi:** Dùng `ID` với Count Distinct nếu mỗi ID là một tai nạn; nếu dataset đã bảo đảm một dòng/ID, Record Count cũng có thể dùng. Xác nhận không đếm trùng.
5. **Số liệu mẫu:** Lấy kết quả thực tế từ dataset; không dùng số minh họa.
6. **Không thay đổi câu hỏi:** Looker Studio chỉ dựng visualization cho ba chủ đề Power BI có sẵn; không sửa nội dung Google Docs report.

---

**Hoàn tất:** Tutorial này hướng dẫn ba Looker Studio reports theo report Power BI hiện có, với quy trình theo PDF mẫu và vị trí chụp/caption cụ thể.
