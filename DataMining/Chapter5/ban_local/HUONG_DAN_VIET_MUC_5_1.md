*Bản thảo Markdown để duyệt riêng mục 5.1.*

> **Cách sử dụng:** Nội dung từ tiêu đề “CHƯƠNG 5” đến hết đoạn nhận xét cuối mục 5.1.2 là bản thảo báo cáo. Các khối **📸 Vị trí chèn hình** là hướng dẫn biên tập, cần thay bằng ảnh thật khi đưa vào tài liệu. Mỗi vị trí cần thể hiện **code thực thi rồi đến output của cùng cell**; có thể tách thành hình `5.xa` và `5.xb` nếu một ảnh không đọc rõ. Bảng mô tả 46 cột là bảng văn bản, không cần chụp toàn bộ output schema.
>
> **Định dạng khi chuyển vào báo cáo:** Times New Roman 13, giãn dòng 1,5; tiêu đề dùng style xanh đang có. Hệ thống đề mục theo cấp **5.1 → 5.1.1 → 5.1.2**, tương ứng dạng đánh số `1.1 → 1.1.1` của các chương khác. Bố cục dựa trên mục 5.1 ở trang in 365–366 của PDF mẫu. Bản thảo này nằm trong Markdown để duyệt; báo cáo gốc và Google Docs TMP không được chỉnh sửa.

# CHƯƠNG 5: QUÁ TRÌNH KHAI THÁC DỮ LIỆU (DATA MINING)

## 5.1 Mô tả bộ dữ liệu

### 5.1.1 Tổng quan dữ liệu

- **U.S. Accidents (Dữ liệu tai nạn giao thông tại Mỹ):** File thực nghiệm `Accidents_500.csv` gồm **500.000 bản ghi và 46 thuộc tính**. Mỗi dòng ghi nhận một sự cố giao thông với thông tin thời gian, vị trí, thời tiết, đặc điểm đường, ánh sáng và nhãn `Severity`. Bài toán khai phá dữ liệu là phân loại bốn mức Severity 1–4 bằng XGBoost, WCFR–XGBoost, FT-Transformer và TabM. Severity thể hiện mức ảnh hưởng đến giao thông theo nhãn dữ liệu, không biểu thị số người chết hoặc bị thương.

- **Nguồn dữ liệu:** [Accidents in US trên Kaggle, file `Accidents_500.csv`](https://www.kaggle.com/datasets/dybuao/accidents-in-us?select=Accidents_500.csv). Các notebook thực nghiệm đọc trực tiếp CSV được gắn vào Kaggle. Chương 1 của báo cáo trình bày dữ liệu đã xử lý còn 31 thuộc tính để xây dựng kho dữ liệu; mục này mô tả **CSV đầu vào 46 cột** của thực nghiệm Data Mining. Không đồng nhất hai biểu diễn dữ liệu này.

📸 **Vị trí chèn hình 5.1 — ngay sau đoạn “Nguồn dữ liệu”.**

1. Upload và chạy lại [`Chapter5_XGBoost_Kaggle.ipynb`](notebooks/Chapter5_XGBoost_Kaggle.ipynb) từ trên xuống. Các ảnh đã chụp từ lượt chạy cũ vẫn phản ánh cùng code và dữ liệu; số cell dưới đây áp dụng cho **bản notebook mới đã tách cell**.
2. Chụp **code ở cell 14 tính từ đầu file, dòng 1–6**. Khung hình phải thấy `DATA_FILE = find_data_file(...)`, `df_raw = pd.read_csv(...)`, `print("CSV:", ...)` và `print("Shape:", ...)`.
3. Chụp **output của chính cell 14** với hai dòng `CSV: /kaggle/input/.../Accidents_500.csv` và `Shape: (500000, 46)`. Ảnh chỉ có hai dòng này là **ảnh output**, cần đặt sau ảnh code ở bước 2.
4. Nếu cần thể hiện rõ chế độ FULL, chụp thêm **cell 6, dòng 1–4**, có `"MODE": "FULL"`, và đặt trước ảnh code đọc CSV.

*Caption:* **Hình 5.1a. Code đọc file `Accidents_500.csv`.** **Hình 5.1b. Đường dẫn và kích thước file sau khi đọc.**

Thời điểm bắt đầu sự cố (`Start_Time`) trải từ **14/01/2016 20:18:33** đến **31/03/2023 22:46:13**. Kiểm tra trên CSV cho kết quả **0 dòng trùng hoàn toàn** và **0 mã `ID` trùng**. SHA-256 của file là `419a4ed17cd7318a40d6060c22d82c3ee6cc483c18423f6f1985f8ac8e2c077f`; checksum này trùng trong output của bốn notebook FULL.

📸 **Vị trí chèn hình 5.2 — sau đoạn kiểm tra trùng và thời gian.**

1. Trong **`Chapter5_XGBoost_Kaggle.ipynb`, cell 18, dòng 1–10**, chụp toàn bộ code kiểm tra `df_raw.duplicated()`, `ID` và khoảng thời gian. Đây là một cell ngắn, không cần cắt từ code khảo sát schema.
2. Chụp **output ngay dưới cell 18** có `Exact duplicate rows: 0`, `Duplicate ID: 0` và `Start_Time range: 2016-01-14 20:18:33 to 2023-03-31 22:46:13`.

*Caption:* **Hình 5.2a. Code kiểm tra bản ghi trùng và khoảng thời gian.** **Hình 5.2b. Kết quả kiểm tra trên CSV.**

### 5.1.2 Mô tả chi tiết bộ dữ liệu

Bảng 5.1 trình bày **đủ 46 thuộc tính theo thứ tự cột trong file CSV**, với bốn trường STT, tên thuộc tính, kiểu dữ liệu và ý nghĩa như cách trình bày ở PDF mẫu. Kiểu dữ liệu là kiểu do pandas nhận diện khi đọc CSV: các trường thời gian ban đầu là `object` và chỉ được chuyển sang thời gian trong bước xử lý. Bảng mô tả dữ liệu gốc; các đặc trưng thực sự đưa vào mô hình được xác định ở mục 5.2.

**Bảng 5.1. Mô tả các thuộc tính của `Accidents_500.csv`.**

| STT | Tên thuộc tính | Kiểu dữ liệu | Ý nghĩa |
|---:|---|---|---|
| 1 | `ID` | String (`object`) | Mã định danh bản ghi sự cố. |
| 2 | `Source` | String (`object`) | Nguồn cung cấp bản ghi. |
| 3 | `Severity` | Numerical (`int64`) | Mức ảnh hưởng đến giao thông, nhận giá trị 1–4. |
| 4 | `Start_Time` | String thời gian (`object`) | Thời điểm bắt đầu được ghi nhận. |
| 5 | `End_Time` | String thời gian (`object`) | Thời điểm kết thúc được ghi nhận. |
| 6 | `Start_Lat` | Numerical (`float64`) | Vĩ độ vị trí bắt đầu. |
| 7 | `Start_Lng` | Numerical (`float64`) | Kinh độ vị trí bắt đầu. |
| 8 | `End_Lat` | Numerical (`float64`) | Vĩ độ vị trí kết thúc đoạn ảnh hưởng. |
| 9 | `End_Lng` | Numerical (`float64`) | Kinh độ vị trí kết thúc đoạn ảnh hưởng. |
| 10 | `Distance(mi)` | Numerical (`float64`) | Độ dài đoạn ảnh hưởng, đơn vị dặm. |
| 11 | `Description` | String (`object`) | Văn bản mô tả sự cố. |
| 12 | `Street` | String (`object`) | Tên đường. |
| 13 | `City` | String (`object`) | Thành phố. |
| 14 | `County` | String (`object`) | Quận/hạt (`county`). |
| 15 | `State` | String (`object`) | Bang. |
| 16 | `Zipcode` | String (`object`) | Mã bưu chính. |
| 17 | `Country` | String (`object`) | Quốc gia. |
| 18 | `Timezone` | String (`object`) | Múi giờ tại vị trí sự cố. |
| 19 | `Airport_Code` | String (`object`) | Mã trạm thời tiết/sân bay liên quan. |
| 20 | `Weather_Timestamp` | String thời gian (`object`) | Thời điểm ghi nhận quan sát thời tiết. |
| 21 | `Temperature(F)` | Numerical (`float64`) | Nhiệt độ, đơn vị °F. |
| 22 | `Wind_Chill(F)` | Numerical (`float64`) | Nhiệt độ cảm nhận do gió, đơn vị °F. |
| 23 | `Humidity(%)` | Numerical (`float64`) | Độ ẩm tương đối, đơn vị %. |
| 24 | `Pressure(in)` | Numerical (`float64`) | Áp suất khí quyển, đơn vị inch thủy ngân. |
| 25 | `Visibility(mi)` | Numerical (`float64`) | Tầm nhìn, đơn vị dặm. |
| 26 | `Wind_Direction` | String (`object`) | Hướng gió. |
| 27 | `Wind_Speed(mph)` | Numerical (`float64`) | Tốc độ gió, đơn vị dặm/giờ. |
| 28 | `Precipitation(in)` | Numerical (`float64`) | Lượng giáng thủy, đơn vị inch. |
| 29 | `Weather_Condition` | String (`object`) | Điều kiện thời tiết được mô tả. |
| 30 | `Amenity` | Boolean (`bool`) | Cờ cho biết có tiện ích ven đường gần vị trí sự cố. |
| 31 | `Bump` | Boolean (`bool`) | Cờ cho biết có gờ giảm tốc. |
| 32 | `Crossing` | Boolean (`bool`) | Cờ cho biết có điểm băng qua đường. |
| 33 | `Give_Way` | Boolean (`bool`) | Cờ cho biết có biển nhường đường. |
| 34 | `Junction` | Boolean (`bool`) | Cờ cho biết có nút giao. |
| 35 | `No_Exit` | Boolean (`bool`) | Cờ cho biết có đường không có lối ra. |
| 36 | `Railway` | Boolean (`bool`) | Cờ cho biết có đường sắt gần vị trí sự cố. |
| 37 | `Roundabout` | Boolean (`bool`) | Cờ cho biết có vòng xuyến. |
| 38 | `Station` | Boolean (`bool`) | Cờ cho biết có trạm gần vị trí sự cố. |
| 39 | `Stop` | Boolean (`bool`) | Cờ cho biết có biển dừng. |
| 40 | `Traffic_Calming` | Boolean (`bool`) | Cờ cho biết có công trình làm chậm giao thông. |
| 41 | `Traffic_Signal` | Boolean (`bool`) | Cờ cho biết có đèn tín hiệu giao thông. |
| 42 | `Turning_Loop` | Boolean (`bool`) | Cờ cho biết có điểm/vòng quay đầu. |
| 43 | `Sunrise_Sunset` | String (`object`) | Trạng thái ngày/đêm theo thời điểm mặt trời mọc/lặn. |
| 44 | `Civil_Twilight` | String (`object`) | Trạng thái ngày/đêm theo chạng vạng dân dụng. |
| 45 | `Nautical_Twilight` | String (`object`) | Trạng thái ngày/đêm theo chạng vạng hàng hải. |
| 46 | `Astronomical_Twilight` | String (`object`) | Trạng thái ngày/đêm theo chạng vạng thiên văn. |

📸 **Vị trí chèn hình 5.3 — sau Bảng 5.1.**

1. Chụp **toàn bộ code trong `Chapter5_XGBoost_Kaggle.ipynb`, cell 16, dòng 1–9**: phải thấy `schema = pd.DataFrame(...)` và `display(schema.sort_values(...))`.
2. Chụp **8–12 dòng đầu của output schema** cùng tiêu đề các cột `column`, `dtype`, `missing`, `missing_pct`, `unique`. Có thể chụp thêm vài dòng cuối nếu cần minh họa kiểu `bool`. Output được sắp theo `missing_pct` giảm dần, nên thứ tự của ảnh khác thứ tự cột trong Bảng 5.1. Không cần chụp toàn bộ 46 dòng.

*Caption:* **Hình 5.3a. Code khảo sát schema và giá trị thiếu.** **Hình 5.3b. Một phần output schema của CSV gốc.**

Biến mục tiêu `Severity` gồm bốn giá trị 1, 2, 3 và 4. Bảng 5.2 thể hiện phân bố nhãn trên toàn bộ 500.000 bản ghi.

**Bảng 5.2. Phân bố nhãn Severity trong `Accidents_500.csv`.**

| Severity | Số bản ghi | Tỷ lệ |
|---:|---:|---:|
| 1 | 4.274 | 0,8548% |
| 2 | 398.142 | 79,6284% |
| 3 | 84.520 | 16,9040% |
| 4 | 13.064 | 2,6128% |
| **Tổng** | **500.000** | **100,0000%** |

📸 **Vị trí chèn hình 5.4 — sau Bảng 5.2.**

1. Chụp **toàn bộ code trong `Chapter5_XGBoost_Kaggle.ipynb`, cell 20, dòng 1–9**: code đếm nhãn và vẽ biểu đồ đã nằm chung một cell ngắn.
2. Chụp **output ngay dưới cell 20** có `Severity counts: {1: 4274, 2: 398142, 3: 84520, 4: 13064}` và biểu đồ **“Phân bố Severity trong CSV”**.

*Caption:* **Hình 5.4a. Code thống kê và vẽ phân bố Severity.** **Hình 5.4b. Phân bố bốn mức Severity trong dữ liệu.**

Severity 2 chiếm **79,6284%**, trong khi Severity 1 chỉ chiếm **0,8548%**. Phân bố nhãn mất cân bằng, vì vậy phần đánh giá mô hình cần trình bày kết quả theo từng lớp và Macro-F1 bên cạnh Accuracy. Nhận xét này chỉ áp dụng cho file 500.000 bản ghi được sử dụng, không suy rộng ra toàn bộ tai nạn tại Mỹ.
