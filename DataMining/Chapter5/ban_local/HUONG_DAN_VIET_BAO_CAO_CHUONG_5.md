# Hướng dẫn viết báo cáo Chương 5 từ bốn output FULL trên Kaggle

> Cập nhật ngày 11/11/2026 cho đồ án **Phân tích dữ liệu về các vụ tai nạn giao thông tại Mỹ (US)** của Huỳnh Châu Anh Khoa — 24520814 và Lê Tấn Vĩ — 24521985. Nguồn thực nghiệm chính là bốn notebook đã có output trong `D:\OLAP\Pro\DataMining\Output`. Các bảng dưới đây đã điền kết quả của chính bốn file này.

## Cách sử dụng tutorial

Đọc phần hướng dẫn định dạng trước, sau đó dùng phần nằm giữa hai dòng **BẮT ĐẦU NỘI DUNG CHƯƠNG 5** và **KẾT THÚC NỘI DUNG CHƯƠNG 5** để biên soạn báo cáo. Phần phụ lục ở cuối giúp kiểm tra nguồn số liệu, mở đúng cell và lấy ảnh minh họa. Các đoạn nhận xét trong nội dung chương đã được viết theo kết quả thực tế; có thể chỉnh văn phong để thống nhất với nhóm.

Bộ kết quả dùng ở đây là **FULL trên file `Accidents_500.csv` có 500.000 dòng**, gồm 319.993 dòng train, 80.045 dòng validation và 99.962 dòng test. FULL có nghĩa là sử dụng toàn bộ CSV để hình thành các tập này; số dòng trực tiếp dùng để fit classifier là 319.993. Các kết quả local DEMO trong `outputs/local_notebook_runs/` thuộc thí nghiệm khác.

**Bốn nguồn đầu vào đã xác nhận:**

| Model | File đã chạy có output | Trạng thái |
| --- | --- | --- |
| XGBoost | [xgboost.ipynb](../Pro/DataMining/Output/xgboost.ipynb) | FULL — success |
| WCFR-XGBoost | [wcfr-xgboost1.ipynb](../Pro/DataMining/Output/wcfr-xgboost1.ipynb) | FULL — success |
| FT-Transformer | [chapter5-ft-transformer-kaggle.ipynb](../Pro/DataMining/Output/chapter5-ft-transformer-kaggle.ipynb) | FULL — success |
| TabM | [tabm-project.ipynb](../Pro/DataMining/Output/tabm-project.ipynb) | FULL — success |

### Quy ước chụp màn hình dùng xuyên suốt tutorial

**Ảnh biểu đồ đã được trích và chèn sẵn trong bản này.** Mở Markdown Preview để xem ảnh cùng nội dung; bản DOCX nhúng ảnh trực tiếp nên mở Word sẽ thấy đầy đủ. Các chỉ dẫn chụp code/log vẫn nằm tại từng bước để bổ sung minh họa thao tác khi cần.

Các khối **📸 Chụp màn hình** ngay dưới từng bước là chỉ dẫn cho người soạn báo cáo. Khi chuyển sang Google Docs, thay khối chỉ dẫn bằng ảnh thực tế và caption tương ứng; phần giải thích học thuật xung quanh vẫn dùng làm nội dung chương.

1. Mở đúng **bốn file đã có output trong `D:\OLAP\Pro\DataMining\Output`**, hoặc bản Kaggle cùng run ID. Chụp lại output đã lưu; việc lấy ảnh không cần huấn luyện lại.
2. **Cell N** trong tutorial là vị trí từ đầu file, tính cả Markdown. Dấu `In [n]`/execution count là một số khác; dùng bảng tra ở phụ lục để tìm đúng cell và tìm thêm chuỗi code được chỉ dẫn.
3. Với ảnh code, mở đúng cell, cuộn tới đoạn được nêu và chụp khoảng 15–30 dòng đọc được. Với ảnh kết quả, chụp phần output, giữ tên model, mode FULL, nhãn lớp, các cột và đơn vị liên quan. Có thể chia một nội dung thành hai khung thay vì thu nhỏ toàn cell dài.
4. Phần dữ liệu dùng `xgboost.ipynb` làm ví dụ chung; phần riêng từng model dùng chính notebook của model đó. Cell 9 có dòng log đặt tên `DEMO class counts` dùng chung; khung ảnh nên giữ dòng **`MODE: FULL | rows: 500000 | features: 41`** để xác định chế độ thực chạy.
5. Caption gợi ý bên dưới mới là tên nội dung. Khi thêm ảnh chụp code/log vào Google Docs, đánh số lại **toàn bộ Hình 5.x theo thứ tự xuất hiện**, gồm cả 10 hình PNG trong nội dung chương, rồi cập nhật các tham chiếu. Số Hình 5.1–5.10 hiện tại dùng để chỉ vị trí của các PNG trong bản tutorial trước khi thêm ảnh.

### Bố cục lấy từ PDF mẫu

Chương 5 của [PDF mẫu](<../Pro/[6]_IS217Q11_23520009_23520753.pdf>) bắt đầu ở trang PDF 366, số trang in 365; phần đánh giá kết thúc ở trang PDF 388, số trang in 387. Giữ khung sau:

| Mục trong mẫu | Nội dung áp dụng cho nhóm |
|---|---|
| 5.1 Mô tả bộ dữ liệu | U.S. Accidents, 500.000 dòng, Severity 1–4 |
| 5.2 Kiểm tra và tiền xử lý dữ liệu | Kiểm tra dữ liệu, feature hợp lệ, thời tiết, encoding và class weights |
| 5.3 Chuẩn bị dữ liệu để bắt đầu huấn luyện mô hình | Chia train/validation/test theo nhóm, cấu hình và môi trường thực nghiệm |
| 5.4.1 Đánh giá mô hình | Macro-F1 chính; các metric bổ sung và confusion matrix |
| 5.4.2 đến 5.4.5 | Lần lượt XGBoost, WCFR–XGBoost, FT-Transformer và TabM |
| Bốn tiểu mục của mỗi model | Cơ sở lý thuyết → Xây dựng mô hình → Kết quả → Biểu đồ kết quả |
| 5.4.6 So sánh kết quả | Bảng điểm, bảng thời gian, biểu đồ so sánh |
| 5.4.7 Đánh giá kết quả mô hình | Nhận xét tổng hợp, hạn chế và kết luận chương |

PDF mẫu dùng bài toán nhị phân, chia 80/20 và báo F1 theo cách riêng của mẫu. Project này cần validation riêng và Macro-F1 cho bốn lớp, vì vậy dùng giao thức đã thực sự chạy trong notebook. Phần lý thuyết và số liệu dưới đây thuộc bốn phương pháp của nhóm.

### Định dạng theo báo cáo Google Docs hiện tại

Đã đọc [báo cáo nhóm — `24520814_24521985_v5.docx`](https://docs.google.com/document/d/1bUMDX4sEpxA-H9lH4VqxCt-eGHKi4VE9/edit). Tài liệu hiện có đến Chương 4; thêm Chương 5 sau phần Chương 4, rồi cập nhật mục lục và danh mục hình/bảng.

| Thành phần | Cách trình bày |
|---|---|
| Khổ trang và lề | Giữ A4; metadata hiện tại: trên/dưới 2 cm, trái 3,5 cm, phải khoảng 1,76 cm |
| Thân bài | Times New Roman 13, giãn dòng 1,5 theo style hiện hành |
| Tên chương | Heading 1; style hiện tại Times New Roman 15, đậm, xanh `#2984C7`, căn giữa và gạch chân |
| `5.1`, `5.2`, `5.3`, `5.4` | Heading 2; giữ style xanh, đậm của báo cáo |
| `5.1.1`, `5.4.2`... | Heading 3 |
| `5.4.2.1` đến `5.4.2.4`... | Heading 4 |
| Bước 1, Bước 2 và nhận xét | Nội dung thường; bôi đậm nhãn bước thay vì nâng mọi câu thành heading |
| Bảng | Tạo bảng thật trong Docs; hàng tiêu đề xanh nhạt có thể theo PDF mẫu; giữ cột và số đọc được |
| Hình | Chèn PNG vào tài liệu; ghi caption có `FULL`, tên model và nguồn run; không kéo méo ảnh |

Nên sao chép style của tiêu đề Chương 4 và các mục ngang cấp để giữ định dạng. Nếu hệ thống đánh số nhiều cấp đang tự thêm số, bỏ phần số gõ tay tương ứng khi dán tiêu đề. Tách bảng metric và bảng thời gian như bên dưới để tránh bảng quá rộng. Các công thức có thể nhập lại bằng công cụ phương trình của Docs; ký hiệu LaTeX trong Markdown là nội dung để đối chiếu.

---

**BẮT ĐẦU NỘI DUNG CHƯƠNG 5**

# CHƯƠNG 5: QUÁ TRÌNH KHAI THÁC DỮ LIỆU (DATA MINING)

## 5.1 Mô tả bộ dữ liệu

### 5.1.1 Tổng quan dữ liệu

Ở các chương trước, nhóm thực hiện xây dựng kho dữ liệu, tích hợp bằng SSIS, phân tích đa chiều bằng SSAS và lập báo biểu cho dữ liệu tai nạn giao thông tại Mỹ. Chương này mở rộng phân tích sang bài toán phân loại mức ảnh hưởng của tai nạn tới giao thông bằng các mô hình học máy và học sâu trên dữ liệu bảng.

Nhóm sử dụng file `Accidents_500.csv` thuộc bộ [Accidents in US trên Kaggle](https://www.kaggle.com/datasets/dybuao/accidents-in-us?select=Accidents_500.csv). File thực nghiệm có **500.000 bản ghi và 46 thuộc tính**, mỗi dòng mô tả một bản ghi tai nạn. Thời gian bắt đầu tai nạn trong file trải từ **14/01/2016 20:18:33 đến 31/03/2023 22:46:13**. Kết quả khảo sát của bốn notebook cho thấy không có dòng trùng hoàn toàn và không có ID trùng.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 7.** Mở output của cell bắt đầu bằng `def find_data_file(data_path):`. Chụp khung có đường dẫn CSV, `Shape: (500000, 46)`, checksum; chụp thêm khung `Severity counts`, `Exact duplicate rows`, `Duplicate ID` và `Start_Time range` nếu không vừa một ảnh. **Chèn:** sau đoạn mô tả quy mô/thời gian ở mục 5.1.1. **Caption gợi ý:** “Khảo sát quy mô, tính duy nhất và thời gian của dữ liệu U.S. Accidents”.

Biến mục tiêu là `Severity`, gồm các mức 1, 2, 3 và 4, thể hiện mức ảnh hưởng tới giao thông theo thứ tự tăng dần. Đây là bài toán phân loại đa lớp. Phạm vi FULL của chương là toàn bộ **file 500.000 dòng này**; kết quả không đại diện cho toàn bộ mọi tai nạn tại Mỹ.

Input trực tiếp của các notebook là CSV được thêm vào Kaggle tại `/kaggle/input/datasets/tvi3001/accidents-500/Accidents_500.csv`. Luồng thực nghiệm này chưa có SQL export để chứng minh CSV được trích lại từ kho dữ liệu đã xây dựng ở các chương trước; báo cáo trình bày đúng nguồn input trực tiếp này.

### 5.1.2 Mô tả chi tiết bộ dữ liệu

Các thuộc tính chi tiết đã được mô tả ở Chương 1. Bảng 5.1 hệ thống lại theo nhóm thông tin phục vụ bài toán Data Mining.

**Bảng 5.1. Các nhóm thuộc tính của dữ liệu đầu vào.**

| Nhóm | Thuộc tính tiêu biểu | Kiểu dữ liệu | Vai trò |
|---|---|---|---|
| Định danh và nguồn | `ID`, `Source` | Chuỗi | Đối chiếu bản ghi và nguồn thu thập |
| Nhãn đích | `Severity` | Số nguyên 1–4 | Mức ảnh hưởng giao thông cần phân loại |
| Thời gian | `Start_Time`, `End_Time` | Thời gian | Mốc bắt đầu/kết thúc; dùng mốc bắt đầu để tạo feature |
| Tọa độ | `Start_Lat`, `Start_Lng`, `End_Lat`, `End_Lng` | Số thực | Vị trí bắt đầu và đoạn ảnh hưởng |
| Phạm vi và mô tả | `Distance(mi)`, `Description` | Số/chuỗi | Phạm vi ảnh hưởng và mô tả sự cố |
| Địa danh | `Street`, `City`, `County`, `State`, `Zipcode`, `Country` | Chuỗi | Thông tin địa lý |
| Trạm và thời điểm thời tiết | `Timezone`, `Airport_Code`, `Weather_Timestamp` | Chuỗi/thời gian | Múi giờ, trạm đo và thời điểm quan sát |
| Điều kiện khí tượng | Nhiệt độ, nhiệt độ cảm nhận, độ ẩm, áp suất, tầm nhìn, hướng/tốc độ gió, lượng mưa, tình trạng thời tiết | Số/chuỗi | Điều kiện môi trường quan sát gần sự cố |
| Hạ tầng đường bộ | 13 cờ từ `Amenity` đến `Turning_Loop` | Boolean | Đặc điểm hạ tầng tại vị trí xảy ra tai nạn |
| Ánh sáng | `Sunrise_Sunset`, `Civil_Twilight`, `Nautical_Twilight`, `Astronomical_Twilight` | Danh mục | Trạng thái ngày/đêm theo các quy ước |

**Bảng 5.2. Phân bố nhãn trên toàn bộ CSV.**

| Severity | Số bản ghi | Tỷ lệ |
| --- | --- | --- |
| 1 | 4.274 | 0,8548% |
| 2 | 398.142 | 79,6284% |
| 3 | 84.520 | 16,9040% |
| 4 | 13.064 | 2,6128% |
| Tổng | 500.000 | 100% |

Phân bố nhãn mất cân bằng rõ rệt: Severity 2 chiếm khoảng 79,63%, trong khi Severity 1 chỉ khoảng 0,85%. Vì vậy, việc đánh giá cần xem xét đồng thời chất lượng trên từng lớp và chỉ số trung bình cho các lớp, thay vì chỉ dựa vào tỷ lệ dự đoán đúng tổng thể.

> **Ảnh đã chèn:** biểu đồ phân bố Severity ngay bên dưới được trích từ output cell 7 của `xgboost.ipynb`, chỉ cắt lề trắng. Có thể dùng trực tiếp hình và caption này trong báo cáo; chỉ chụp lại cell nếu cần ảnh giao diện Kaggle làm bằng chứng chạy.

![Phân bố Severity trên dữ liệu FULL](outputs/report_chapter5_kaggle/anh_goc_notebook/xgboost_cell7_label_distribution.png)

*Hình 5.1. Phân bố Severity trên 500.000 bản ghi, trích trực tiếp từ output cell 7 của `xgboost.ipynb`; chỉ cắt lề trắng ngoài biểu đồ.*

## 5.2 Kiểm tra và tiền xử lý dữ liệu

**Bước 1: Đọc dữ liệu và kiểm tra chất lượng.** Các notebook kiểm tra tên file, kích thước, checksum SHA-256, schema, dữ liệu thiếu, nhãn, bản ghi trùng và thời gian. Bốn file output đều ghi cùng checksum dữ liệu. Một số cột có tỷ lệ thiếu đáng kể được thể hiện ở Bảng 5.3.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 7.** Chụp đoạn code từ `DATA_FILE = find_data_file(...)` đến `df_raw = pd.read_csv(...)` và phần tạo `schema`; sau đó chụp phần đầu bảng schema trong output có `End_Lat`, `End_Lng`, `Precipitation(in)`, `Wind_Chill(F)`. Nếu cần minh họa import, chụp riêng phần import ở cell 5. **Chèn:** sau mô tả Bước 1, trước Bảng 5.3. **Caption gợi ý:** “Đọc CSV và kiểm tra dữ liệu thiếu”.

**Bảng 5.3. Một số thuộc tính có dữ liệu thiếu trước xử lý.**

| Thuộc tính | Số giá trị thiếu | Tỷ lệ thiếu |
| --- | --- | --- |
| End_Lat | 220.377 | 44,0754% |
| End_Lng | 220.377 | 44,0754% |
| Precipitation(in) | 142.616 | 28,5232% |
| Wind_Chill(F) | 129.017 | 25,8034% |
| Wind_Speed(mph) | 36.987 | 7,3974% |
| Weather_Timestamp | 7.674 | 1,5348% |

Tỷ lệ thiếu trong bảng là trên CSV gốc. Sau khi áp dụng điều kiện thời điểm quan sát thời tiết, một số giá trị thời tiết có thể tiếp tục được chuyển thành missing. `Turning_Loop` chỉ có một giá trị trong file khảo sát; thuộc tính này không cung cấp khả năng phân biệt trong dữ liệu đã quan sát.

**Bước 2: Xác định thời điểm dự đoán và lựa chọn thông tin hợp lệ.** Nhóm đặt bài toán phân loại tại thời điểm bắt đầu ghi nhận sự cố. Chỉ dùng các thuộc tính có thể quan sát tại thời điểm này. Danh sách feature hợp lệ được chốt trước khi đánh giá test.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 9.** Chụp hai đoạn trong cùng cell: (a) `NUMERIC_FEATURES`, `CATEGORICAL_FEATURES`, `FEATURE_NAMES`; (b) trong `make_safe_features`, phần tính `age`, `weather_ok`, các biến sin/cos và `.where(weather_ok)`. Chụp thêm dòng output `MODE: FULL | rows: 500000 | features: 41` để chứng minh kích thước sau tạo feature. **Chèn:** sau Bảng 5.4. **Caption gợi ý:** “Lựa chọn feature và kiểm soát thời điểm quan sát thời tiết”.

**Bảng 5.4. Quy tắc sử dụng thuộc tính.**

| Thuộc tính/nhóm | Xử lý | Lý do |
|---|---|---|
| `Severity` | Chỉ dùng làm y | Tránh đưa đáp án vào X |
| `ID` | Giữ để đối chiếu split, loại khỏi X | Là định danh |
| `End_Time`, `End_Lat`, `End_Lng`, duration | Loại khỏi X | Chứa thông tin hậu nghiệm hoặc dẫn xuất sau sự cố |
| `Distance(mi)`, `Description` | Loại khỏi X | Có thể phản ánh phạm vi/diễn biến đã được ghi nhận sau sự cố |
| `Source`, `Street`, `Zipcode`, `Country`, `Airport_Code` | Loại theo danh sách feature đã chốt | Hạn chế định danh/proxy và biến có độ phân biệt không phù hợp với giao thức |
| `Start_Lat`, `Start_Lng` | Giữ | Vị trí bắt đầu |
| `Start_Time` | Tạo năm, sin/cos giờ, thứ, tháng và cờ cuối tuần | Biểu diễn thông tin thời gian và tính chu kỳ |
| Thời tiết | Chỉ giữ quan sát không sau `Start_Time`, tuổi quan sát không quá 120 phút | Hạn chế sử dụng thông tin tương lai |
| Địa danh được chọn, hạ tầng và ánh sáng | Giữ theo danh sách 41 feature | Mô tả vị trí và bối cảnh sự cố |

Sau bước xây dựng đặc trưng, có **41 feature trước encoding**, gồm 18 feature số và 23 feature danh mục. Ngưỡng 120 phút và danh sách feature là lựa chọn thực nghiệm của nhóm. Các biến này mô tả tương quan phục vụ dự đoán; kết quả mô hình không chứng minh quan hệ nhân quả.

**Bước 3: Mã hóa nhãn.** Nhãn gốc 1, 2, 3, 4 được ánh xạ thành 0, 1, 2, 3 để phù hợp với bộ phân loại đa lớp và hàm loss. Khi xuất bảng hoặc hình, notebook đổi lại nhãn gốc Severity 1–4.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 9.** Tìm và chụp `TARGET_TO_CODE = {1: 0, 2: 1, 3: 2, 4: 3}`, `CODE_TO_TARGET` và đoạn tạo `y`. **Chèn:** ngay sau Bước 3. **Caption gợi ý:** “Ánh xạ nhãn Severity 1–4 sang mã 0–3”.

**Bước 4: Chia dữ liệu trước khi fit các phép tiền xử lý.** Giao thức chia tập được trình bày ở mục 5.3. Median, scaler, vocabulary, one-hot encoder, class weights và bộ chọn WCFR đều chỉ học từ train. Phép tạo feature thời gian và kiểm tra tuổi quan sát là các quy tắc xác định, không cần học từ test.

> **📸 Vị trí chụp cho Bước 4:** dùng bộ ảnh chia tập tại **mục 5.3.1 — `xgboost.ipynb`, cell 11** bên dưới. Đặt ảnh chi tiết ở mục đó; tại đây dẫn chiếu sang mục 5.3.1 để trình tự báo cáo gọn. Phần chứng minh fit trên train sẽ chụp trong cell 13 ở Bước 5.

**Bước 5: Xử lý missing và categorical theo kiến trúc.** Với dữ liệu số, nhóm điền median tính trên train và thêm cờ missing cho từng feature, tạo thành 36 cột số. Với categorical, vocabulary được học trên train, giới hạn số category theo cấu hình và có mã dành cho giá trị chưa gặp. XGBoost dùng sparse one-hot; FT-Transformer và TabM dùng mã category qua embedding cùng các biến số đã chuẩn hóa. Các mã category trong mạng neural là chỉ số tra embedding, không được diễn giải thành thứ tự lớn nhỏ của địa danh.

Ma trận sparse train của nhánh XGBoost có kích thước **319.993 × 505**. Hai mạng neural nhận khối số **319.993 × 36** và khối category **319.993 × 23**. Số 41 là số feature trước encoding; số cột sau encoding phụ thuộc cách biểu diễn của mô hình.

> **📸 Chụp màn hình — tiền xử lý theo hai kiến trúc.** (a) Mở **`xgboost.ipynb`, cell 13**: chụp `numeric_medians`, `numeric_block`, vocabulary/`OneHotEncoder` và output `Sparse CSR train: (319993, 505)`. (b) Mở **`chapter5-ft-transformer-kaggle.ipynb`, cell 13**: chụp `scaler = StandardScaler().fit(num_train)` và output `Neural numerical/categorical: (319993, 36) (319993, 23)`. Có thể chia code và output thành hai ảnh cho mỗi nhánh. **Chèn:** cuối Bước 5. **Caption gợi ý:** “Tiền xử lý sparse cho XGBoost” và “Chuẩn hóa, mã hóa input cho mô hình neural”.

**Bước 6: Xử lý mất cân bằng bằng trọng số lớp.** Trọng số được tính từ train:

$$w_c = \frac{N_{train}}{4n_c}$$

Trong đó $n_c$ là số mẫu của lớp $c$ trong train. Bốn mô hình sử dụng cùng cách tính trọng số, áp dụng qua sample weights của XGBoost hoặc weighted Cross-Entropy của mạng neural. Thực nghiệm hiện tại không dùng SMOTE.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 13.** Cuộn tới cuối code cell 13, chụp `class_counts`, công thức `class_weights = len(y_train) / (4.0 * ...)` và output `Class weights train`. **Chèn:** sau Bảng 5.5. **Caption gợi ý:** “Tính class weights từ tập train”.

**Bảng 5.5. Trọng số lớp được tính từ train.**

| Severity | Số mẫu train | Trọng số |
| --- | --- | --- |
| 1 | 2.726 | 29,3464 |
| 2 | 254.727 | 0,3141 |
| 3 | 54.196 | 1,4761 |
| 4 | 8.344 | 9,5875 |

## 5.3 Chuẩn bị dữ liệu để bắt đầu huấn luyện mô hình

### 5.3.1 Phân chia train, validation và test

Do dữ liệu không cung cấp event ID riêng, nhóm tạo chữ ký sự kiện gần đúng từ `Start_Time` và tọa độ bắt đầu làm tròn 5 chữ số. Những bản ghi cùng chữ ký được giữ trong cùng một tập. `StratifiedGroupKFold` với seed 217 được dùng để tách test khoảng 20%; phần train/validation tiếp tục được chia theo nhóm với seed 218, tạo tỷ lệ xấp xỉ 64/16/20 trên tổng dữ liệu.

Đây là một lần holdout lấy từ các phép chia có nhóm, không phải chạy đủ cross-validation 5 lần để lấy điểm trung bình. Notebook ghi nhận **2.976 chữ ký lặp**, trong đó **260 nhóm có nhiều hơn một nhãn Severity**. Chữ ký chỉ là phép ghép gần đúng: các sự cố khác nhau có thể cùng chữ ký hoặc cùng sự kiện có thể chưa được nhận diện đầy đủ.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 11.** Chụp phần tạo chữ ký trong `event_groups`, hai lời gọi `StratifiedGroupKFold` và đoạn kiểm tra các tập nhóm không giao nhau. Sau đó chụp output có đủ ba dòng `Train n = 319993`, `Validation n = 80045`, `Test n = 99962` cùng số lượng từng lớp. **Chèn:** sau Bảng 5.6, trước đoạn giải thích vai trò train/validation/test. **Caption gợi ý:** “Chia dữ liệu theo nhóm và kiểm tra phân bố Severity ở ba tập”.

**Bảng 5.6. Kích thước và phân bố nhãn của các tập, giống nhau trong log của bốn notebook.**

| Tập | Tổng dòng | Severity 1 | Severity 2 | Severity 3 | Severity 4 |
| --- | --- | --- | --- | --- | --- |
| Train | 319.993 | 2.726 | 254.727 | 54.196 | 8.344 |
| Validation | 80.045 | 674 | 63.768 | 13.524 | 2.079 |
| Test | 99.962 | 874 | 79.647 | 16.800 | 2.641 |

Train dùng để học tham số và fit preprocessing; validation dùng cho early stopping/chọn checkpoint; test chỉ dùng để đánh giá sau khi chọn checkpoint. Quy mô thực tế lệch nhẹ tỷ lệ 64/16/20 do cần giữ nhóm nguyên vẹn. Bốn notebook có cùng mã chia tập, seed, checksum, số dòng và support theo lớp. Việc so sánh chính xác danh sách ID cần đối chiếu thêm bốn file `split_ids.csv` từ ZIP output khi lưu phụ lục tái lập.

### 5.3.2 Môi trường và cấu hình thực nghiệm

**Bảng 5.7. Môi trường được quan sát trực tiếp trong output.**

| Thành phần | XGBoost | WCFR–XGBoost | FT-Transformer | TabM |
|---|---|---|---|---|
| Nền tảng | Kaggle | Kaggle | Kaggle | Kaggle |
| Python | 3.12.13 | 3.13.18 | 3.13.18 | 3.13.18 |
| pandas | 2.3.3 | 2.3.3 | 2.3.3 | 2.3.3 |
| NumPy | 2.0.2 | 2.1.3 | 2.1.3 | 2.1.3 |
| scikit-learn | 1.6.1 | 1.6.1 | 1.6.1 | 1.6.1 |
| Số CPU logic được log | 4 | 4 | 4 | 4 |
| Thiết bị train | CUDA | CPU | CPU | CPU |
| Thiết bị inference | CPU | CPU | CPU | CPU |
| Phiên bản model được log | XGBoost 3.2.0 | XGBoost 3.4.1 | Log cài `rtdl_revisiting_models==0.0.2` | Log cài `tabm==0.0.3` |

Các notebook đã tải về chưa hiển thị đầy đủ `environment.json`, nên chưa xác nhận tên CPU/GPU và phiên bản PyTorch thực tế. Thời gian được báo theo từng phiên chạy đã lưu. Đặc biệt, XGBoost train bằng CUDA, trong khi ba nhánh còn lại train CPU; phiên bản XGBoost giữa hai nhánh cũng khác nhau. Đây là các yếu tố phải được giữ trong phần nhận xét về tốc độ và độ kiểm soát của phép so sánh.

> **📸 Chụp môi trường — cần cả bốn notebook.** Ở **cell 5 của mỗi file**, chụp CONFIG có `MODE="FULL"`, `SEED=217` và output Python/pandas/NumPy/scikit-learn, `Kaggle: True`, CPU cores. Để chứng minh thiết bị thực chạy, chụp thêm: **`xgboost.ipynb` cell 17** có `training device cuda`, **`wcfr-xgboost1.ipynb` cell 18** có `training device cpu`, **FT và TabM cell 20** có `device cpu`. **Chèn:** sau Bảng 5.7; có thể ghép bốn ảnh nhỏ thành một hình nhiều phần. **Caption gợi ý:** “Môi trường và thiết bị thực thi của bốn lượt chạy Kaggle”. Tên GPU/CPU cụ thể cần `environment.json`; các dòng log này chỉ chứng minh thông tin đã hiển thị.

Cấu hình chung gồm seed 217, 41 feature hợp lệ trước encoding và class weights tính từ train. XGBoost và classifier phía sau WCFR có cùng các hyperparameter chính; WCFR chọn Top-10 cố định trên tối đa 10.000 mẫu thuộc train. Hai mạng neural đặt tối đa 8 epoch, patience 3, batch size 512, AdamW với learning rate 0,0005 và weight decay 0,0001. Nhóm chưa chạy một chiến dịch tuning với ngân sách bằng nhau cho cả bốn phương pháp.

## 5.4 Ứng dụng mô hình thuật toán

### 5.4.1 Đánh giá mô hình

Nhóm dùng **Macro-F1 làm metric chính** nhằm coi trọng ngang nhau bốn mức Severity. Với mỗi lớp $c$, xem lớp đó là positive và các lớp còn lại là negative:

$$Precision_c = \frac{TP_c}{TP_c+FP_c},\qquad Recall_c = \frac{TP_c}{TP_c+FN_c}$$

$$F1_c = \frac{2Precision_c Recall_c}{Precision_c+Recall_c},\qquad MacroF1=\frac{1}{4}\sum_{c=1}^{4}F1_c$$

Những metric bổ sung gồm Accuracy, Weighted-F1 theo support, Balanced Accuracy bằng trung bình recall của bốn lớp, và Quadratic Weighted Kappa (QWK). QWK xem Severity có thứ tự, phạt nhầm xa hơn theo bình phương khoảng cách giữa các mức; chỉ số này phụ thuộc giả định thứ tự và không đo thương vong.

Các mô hình đều xuất xác suất bốn lớp và dự đoán bằng `argmax`. Confusion matrix có thứ tự nhãn cố định 1–4, hàng là Severity thực tế, cột là Severity dự đoán. Bảng precision/recall/F1/support giúp giải thích các ô ngoài đường chéo. Training loss dùng để tối ưu tham số; validation dùng để chọn checkpoint; các metric trong bảng kết quả là điểm **test sau khi chọn checkpoint**. Metric test được tính trên các bản ghi test, không áp dụng lại class weights của training loss.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 15.** Tìm `add_success`, chụp khối tính `macro_f1`, `accuracy`, `weighted_f1`, `balanced_accuracy`, `qwk` và `precision_recall_fscore_support`. Chụp tiếp đoạn `confusion_matrix` và đổi lại nhãn nếu cần minh họa thứ tự lớp. **Chèn:** cuối mục 5.4.1. **Caption gợi ý:** “Hàm đánh giá chung cho phân loại Severity”.

### 5.4.2 XGBoost

#### 5.4.2.1 Cơ sở lý thuyết

XGBoost là phương pháp boosting cây do Chen và Guestrin trình bày tại KDD 2016 [1]. Mô hình cộng dần các cây qua các vòng boosting; ở mỗi vòng, gradient và Hessian của loss được sử dụng để tìm các phép chia giúp cải thiện objective có regularization:

$$\mathcal{L}^{(t)}=\sum_i w_{y_i}\ell(y_i,\hat y_i^{(t-1)}+f_t(x_i))+\Omega(f_t)$$

Trong đó $f_t$ là cây bổ sung ở vòng $t$, $w_{y_i}$ là trọng số mẫu theo lớp và $\Omega$ kiểm soát độ phức tạp của cây. Với bài toán này, `multi:softprob` tạo xác suất cho bốn lớp. Cây có thể học các điểm chia và tương tác phi tuyến giữa biến vị trí, thời gian, thời tiết và hạ tầng. Mức hiệu quả cần được xác định bằng kết quả trên tập test cụ thể.

#### 5.4.2.2 Xây dựng mô hình

**Bước 1: Khởi tạo cấu hình.** Dùng tối đa 250 vòng boosting, `max_depth=6`, `learning_rate=0.08`, `subsample=0.8`, `colsample_bytree=0.8`, `reg_lambda=2.0`, `tree_method="hist"`, objective đa lớp và seed 217. `n_estimators` ở đây là số vòng boosting; không đồng nhất nó với tổng số cây vật lý của mọi lớp.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 17.** Trong `run_xgb`, mở phần `def build(gpu)` và chụp dictionary `params`, nhánh `device="cuda"` cùng thiết lập early stopping. Cell 5 có `XGB_TREES=250` nếu cần kèm cấu hình ngân sách. **Chèn:** ngay sau Bước 1. **Caption gợi ý:** “Khởi tạo classifier XGBoost đa lớp”.

**Bước 2: Huấn luyện.** Fit trên 319.993 dòng train dưới dạng sparse matrix, có sample weights. Log xác nhận XGBoost 3.2.0 và thiết bị CUDA.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 17.** Chụp `fit_args` có sample weights, validation set và lệnh `model.fit(...)`; chụp kèm phần đầu output `XGBoost fit rows 319993 trees max 250 device cuda`. **Chèn:** ngay sau Bước 2. **Caption gợi ý:** “Huấn luyện XGBoost trên train và theo dõi validation”.

**Bước 3: Theo dõi validation.** Weighted validation `mlogloss` giảm từ **1,33992 ở vòng đầu** xuống **0,75105 ở vòng 250** theo các mốc log. Run thực hiện đủ 250 vòng; `best_iteration=249` là chỉ số đếm từ 0, tương ứng vòng 250. Điều kiện early stopping được đặt nhưng không làm dừng sớm trong run này.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 17.** Ở output, chụp các mốc `[0]` đến `[249]`, `Saved validation curve: 250 rounds` và dòng cuối `best iteration 249`. Nếu confusion matrix nằm giữa log và dòng cuối, chụp thành hai khung. **Chèn:** ngay sau Bước 3. **Caption gợi ý:** “Tiến trình validation và vòng boosting được chọn của XGBoost”.

**Bước 4: Dự đoán và đánh giá.** Notebook chuyển bộ dự đoán sang CPU cho sparse input trên host, tạo xác suất và chấm 99.962 dòng test. Thời gian train ghi nhận **6,64 giây**, inference **1,21 giây**.

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 17.** Chụp đoạn chuyển predictor sang CPU, `predict_proba(test_matrix)` và `add_success(...)`. Các con số điểm/thời gian nằm ở output **cell 19**, được chụp tại mục kết quả kế tiếp. **Chèn:** sau Bước 4. **Caption gợi ý:** “Dự đoán xác suất test và ghi kết quả XGBoost”.

#### 5.4.2.3 Kết quả

> **📸 Chụp màn hình — `xgboost.ipynb`, cell 19.** Chụp bảng metric tổng hợp và đủ bốn hàng của bảng `Severity / precision / recall / f1 / support`. Khung metric cần thấy tên model, `FULL`, `n_test=99962`, Macro-F1 và Accuracy; chụp thêm khung cột thời gian khi cuộn ngang nếu cần. **Chèn:** cuối mục 5.4.2.3, sau các bảng/nhận xét. **Caption gợi ý:** “Output đánh giá XGBoost trên tập test FULL”.

**Bảng 5.8. Kết quả test XGBoost — FULL.**

| Metric | Giá trị test |
| --- | --- |
| Macro-F1 | 0,3998 |
| Accuracy | 0,6022 |
| Weighted-F1 | 0,6675 |
| Balanced Accuracy | 0,6894 |
| QWK | 0,2360 |

**Bảng 5.9. Kết quả từng lớp của XGBoost — FULL.**

| Severity | Precision | Recall | F1 | Support |
| --- | --- | --- | --- | --- |
| 1 | 0,1144 | 0,9096 | 0,2032 | 874 |
| 2 | 0,9455 | 0,5856 | 0,7233 | 79.647 |
| 3 | 0,4085 | 0,6654 | 0,5062 | 16.800 |
| 4 | 0,0967 | 0,5971 | 0,1664 | 2.641 |

XGBoost đạt Macro-F1 **0,3998** và Accuracy **60,22%**. Lớp Severity 2 có F1 0,7233, trong khi F1 của Severity 1 và 4 chỉ lần lượt là 0,2032 và 0,1664. Chênh lệch này thể hiện mô hình vẫn gặp khó khăn với các lớp ít mẫu.

Mô hình nhận đúng **795/874** mẫu Severity 1, cho recall 90,96%. Tuy nhiên, tổng số dự đoán mang nhãn 1 là **6.950**, nên precision chỉ 11,44%. Trong số đó, có **5.345** mẫu Severity 2 bị chuyển thành 1. Recall cao ở lớp hiếm cần được đọc cùng số false positive, thay vì được diễn giải thành độ tin cậy cao của mọi dự đoán lớp đó.

#### 5.4.2.4 Biểu đồ kết quả mô hình XGBoost

> **Ảnh đã chèn:** confusion matrix FULL trích từ output cell 17 nằm ngay bên dưới. Dùng trực tiếp hình này trong báo cáo; chỉ chụp lại cell nếu cần bằng chứng giao diện Kaggle.

![Confusion matrix XGBoost FULL](outputs/report_chapter5_kaggle/anh_goc_notebook/xgboost_cell17_confusion.png)

*Hình 5.2. Confusion matrix XGBoost — FULL, test 99.962 dòng. Nguồn: `xgboost.ipynb`, run `20261111T105341Z_xgboost_seed217`.*

Hàng Severity 2 cho thấy mô hình nhận đúng 46.642 mẫu, đồng thời nhầm 15.622 mẫu sang Severity 3 và 12.038 mẫu sang Severity 4. Các số này giải thích vì sao Accuracy chưa cao dù precision của lớp 2 đạt 0,9455.

### 5.4.3 WCFR–XGBoost

#### 5.4.3.1 Cơ sở lý thuyết

WCFR là phương pháp **chọn đặc trưng**, kết hợp với XGBoost làm classifier phía sau. Notebook triển khai tiêu chí WCFR gốc của Zhou và cộng sự, Eq. (13) [2], rồi tham khảo bài ứng dụng U.S. Accidents [3] cho bối cảnh và lựa chọn Top-k. WCFR gốc có trước bài ứng dụng năm 2026.

Với feature ứng viên $f$, nhãn $Y$ và tập feature đã chọn $S$, tiêu chí được ghi trong notebook là:

$$J(f;S)=(1-\delta_1)\sum_{s\in S}I(f;Y\mid s)-(1-\delta_2)\sum_{s\in S}\left[I(f;s)-I(f;s\mid Y)\right]$$

$I$ là mutual information hoặc conditional mutual information tương ứng. $\delta_1$ và $\delta_2$ là độ lệch chuẩn của các dãy số hạng relevance và redundancy theo tập $S$. Tiêu chí cân nhắc độ liên quan tới nhãn đồng thời với thông tin trùng lặp giữa feature. Tập rỗng được khởi tạo bằng feature có MI với nhãn lớn nhất; sau đó chọn tham lam đến Top-10.

Nhóm dùng estimator plug-in từ tần suất rời rạc: tối đa 5 quantile bins cho biến số, xử lý category hiếm theo cấu hình và bỏ feature hằng trên mẫu selector. Các quy tắc này chỉ fit trên mẫu thuộc train. Đây là lựa chọn triển khai của nhóm cho CSV dị thể, không phải tuyên bố tái lập đầy đủ benchmark trong paper. Công thức của bài ứng dụng [3] và tiêu chí WCFR gốc không được coi là tương đương; notebook này chọn phiên bản gốc nêu trên.

#### 5.4.3.2 Xây dựng mô hình

**Bước 1: Fit selector trên train.** Lấy 10.000 dòng phân tầng từ 319.993 dòng train với seed 217. FULL vẫn dùng toàn bộ CSV để chia tập; giới hạn 10.000 chỉ áp dụng cho bước ước lượng WCFR.

> **📸 Chụp màn hình — `wcfr-xgboost1.ipynb`, cell 18.** Trong phần `if "WCFR-XGBoost" ...`, chụp đoạn tạo `positions`, lấy mẫu bằng `StratifiedShuffleSplit` và lời gọi selector dùng `y_train[positions]`. **Chèn:** sau Bước 1. **Caption gợi ý:** “Lấy mẫu thuộc train để ước lượng WCFR”.

**Bước 2: Chọn Top-10 feature.** `WCFR_TOP_K=10`, `WCFR_NUMERIC_BINS=5`, `WCFR_MAX_CATEGORIES=40`. Top-k được đặt cố định, chưa được chọn bằng một thí nghiệm validation so sánh nhiều giá trị k.

> **📸 Chụp màn hình — `wcfr-xgboost1.ipynb`, cell 18.** Chụp phần tiêu chí trong `wcfr_select` để minh họa cách chọn. Ở output cùng cell, chụp **đủ 10 hàng** của bảng `rank / feature / selection_score / fit_rows`, kèm dòng `WCFR selected order ... fit rows: 10000`. Giữ hàng cuối `pressure_in`. **Chèn:** sau Bảng 5.10. **Caption gợi ý:** “Danh sách Top-10 feature do WCFR lựa chọn trên train”.

**Bảng 5.10. Thứ tự chọn feature của WCFR trong run FULL.**

| Thứ tự | Feature | Score tại bước chọn |
| --- | --- | --- |
| 1 | `start_year` | 0,052186 |
| 2 | `state` | 0,082615 |
| 3 | `wind_direction` | 0,153225 |
| 4 | `county` | 0,229130 |
| 5 | `weather_condition` | 0,255357 |
| 6 | `city` | 0,263361 |
| 7 | `month_cos` | 0,198349 |
| 8 | `hour_sin` | 0,193050 |
| 9 | `wind_chill_f` | 0,203952 |
| 10 | `pressure_in` | 0,224331 |

Score ở bước khởi tạo là MI; những bước sau dùng tiêu chí WCFR với tập đã chọn khác nhau. Không diễn giải các score này thành phần trăm đóng góp hoặc độ quan trọng nhân quả. Top-10 là 10 feature trước encoding, không có nghĩa classifier nhận đúng 10 cột số sau one-hot.

**Bước 3: Fit XGBoost trên subset feature.** Giữ các cột encoding tương ứng rồi huấn luyện classifier bằng toàn bộ train. Các hyperparameter chính giống XGBoost ở mục 5.4.2. Run này dùng **XGBoost 3.4.1 trên CPU**.

> **📸 Chụp màn hình — `wcfr-xgboost1.ipynb`, cell 18.** Chụp đoạn `indices=...` và `run_xgb("WCFR-XGBoost", X_train_xgb[:,indices], ...)` ở cuối cell 18. Nếu minh họa cấu hình classifier, chụp `params` trong **cell 17** của chính file này. **Chèn:** sau Bước 3. **Caption gợi ý:** “Đưa subset feature đã chọn vào XGBoost”.

**Bước 4: Chọn checkpoint và đánh giá.** Weighted validation `mlogloss` giảm từ **1,36274** xuống **0,83452** theo log; mô hình thực hiện đủ 250 vòng và chọn `best_iteration=249`. Thời gian chọn feature là **135,45 giây**; thời gian fit classifier là **105,88 giây**; inference là **1,35 giây**.

> **📸 Chụp màn hình — `wcfr-xgboost1.ipynb`, cell 18.** Chụp output huấn luyện có `device cpu`, các mốc `[0]` đến `[249]`, `Saved validation curve: 250 rounds` và dòng `xgboost 3.4.1 ... best iteration 249`. Chọn đúng log của `wcfr-xgboost1.ipynb`. **Chèn:** sau Bước 4. **Caption gợi ý:** “Tiến trình huấn luyện WCFR–XGBoost và checkpoint được chọn”.

#### 5.4.3.3 Kết quả

> **📸 Chụp màn hình — `wcfr-xgboost1.ipynb`, cell 20.** Chụp bảng metric và classification report đủ bốn lớp. Chụp riêng phần thời gian có **cả `feature_selection_seconds` và `training_seconds`** để không bỏ chi phí WCFR. **Chèn:** cuối mục 5.4.3.3. **Caption gợi ý:** “Output đánh giá và thời gian WCFR–XGBoost trên test FULL”.

**Bảng 5.11. Kết quả test WCFR–XGBoost — FULL.**

| Metric | Giá trị test |
| --- | --- |
| Macro-F1 | 0,3524 |
| Accuracy | 0,5307 |
| Weighted-F1 | 0,6055 |
| Balanced Accuracy | 0,6541 |
| QWK | 0,1971 |

**Bảng 5.12. Kết quả từng lớp của WCFR–XGBoost — FULL.**

| Severity | Precision | Recall | F1 | Support |
| --- | --- | --- | --- | --- |
| 1 | 0,0815 | 0,8970 | 0,1495 | 874 |
| 2 | 0,9364 | 0,5071 | 0,6579 | 79.647 |
| 3 | 0,3586 | 0,6129 | 0,4525 | 16.800 |
| 4 | 0,0856 | 0,5994 | 0,1497 | 2.641 |

Macro-F1 của WCFR–XGBoost là **0,3524**, thấp hơn XGBoost **0,0474** trên thang điểm 0–1 trong bộ kết quả này. Recall Severity 4 nhỉnh hơn XGBoost (0,5994 so với 0,5971), nhưng precision thấp hơn (0,0856 so với 0,0967), nên F1 của lớp này vẫn thấp hơn. Đây là ví dụ cho thấy tăng recall riêng lẻ chưa đảm bảo F1 tăng.

**Vì sao kết quả thấp hơn XGBoost?** Dữ liệu cho thấy nhánh dùng Top-10 có F1 thấp hơn ở cả bốn lớp. Tập Top-10 tập trung vào năm/thời gian, địa danh và thời tiết, đồng thời bỏ nhiều feature vị trí và hạ tầng. Mất các tương tác hữu ích là một cách giải thích có thể xảy ra. Việc ước lượng MI/CMI trên mẫu 10.000 dòng, rời rạc hóa và cố định k=10 cũng có thể ảnh hưởng chất lượng subset. Tuy nhiên, các run còn khác phiên bản XGBoost và thiết bị train; nhóm chưa có ablation giữ mọi yếu tố này giống nhau để tách riêng tác động của selector. Vì vậy, kết luận phù hợp là **cấu hình WCFR–XGBoost hiện tại chưa cải thiện điểm test của XGBoost trong bộ thực nghiệm này**.

Log validation của run Kaggle này giảm qua các mốc in và mô hình sử dụng đủ 250 vòng. Các bằng chứng này cho thấy mô hình có tiến trình tối ưu loss; chúng chưa chứng minh Top-10 là subset tối ưu.

#### 5.4.3.4 Biểu đồ kết quả WCFR–XGBoost

> **Ảnh đã chèn:** confusion matrix WCFR–XGBoost trích từ output cell 18 và biểu đồ validation hai nhánh boosting đã được đặt bên dưới. Biểu đồ validation nối các mốc ghi trong log; dùng trực tiếp hai hình cùng caption trong báo cáo. Hai hình không cần chụp lại từ Kaggle.

![Confusion matrix WCFR XGBoost FULL](outputs/report_chapter5_kaggle/anh_goc_notebook/wcfr_xgboost_cell18_confusion.png)

*Hình 5.3. Confusion matrix WCFR–XGBoost — FULL. Nguồn: `wcfr-xgboost1.ipynb`, run `20261111T053509Z_wcfr_xgboost_seed217`.*

Ở Severity 2, số dự đoán đúng giảm từ 46.642 của XGBoost xuống 40.388; số nhầm sang Severity 1 tăng từ 5.345 lên 7.700. Hai thay đổi này phù hợp với việc Accuracy và F1 lớp 2 thấp hơn.

![Validation boosting FULL](outputs/report_chapter5_kaggle/validation_boosting_full.png)

*Hình 5.4. Weighted validation mlogloss của hai nhánh boosting — FULL. Hình nối các mốc log đã in, không phải bản xuất CSV chứa đủ 250 giá trị. Trục vòng được đổi từ chỉ số 0–249 trong log thành 1–250.*

### 5.4.4 FT-Transformer

#### 5.4.4.1 Cơ sở lý thuyết

FT-Transformer được trình bày trong *Revisiting Deep Learning Models for Tabular Data*, NeurIPS 2021 [4]. Mỗi feature được biến đổi thành token: biến số có phép chiếu theo từng feature, categorical có embedding. Các token đi qua Transformer blocks để học tương tác giữa những thuộc tính của cùng một bản ghi; token CLS được dùng cho prediction head.

Trong pipeline này, input gồm khối số $B\times36$ và khối category $B\times23$, tương ứng 59 feature sau xử lý trước tokenizer, cộng token CLS. Head trả logits $B\times4$. Weighted Cross-Entropy nhận trực tiếp logits; softmax được dùng khi tạo xác suất dự đoán. Timestamp được biểu diễn thành feature thời gian của từng bản ghi, không tạo sliding windows.

#### 5.4.4.2 Xây dựng mô hình

**Bước 1: Khởi tạo.** Dùng implementation `rtdl_revisiting_models` được repository của tác giả khuyến nghị. Cấu hình gồm 2 Transformer blocks, token width 64, 4 attention heads, attention dropout 0,1, FFN dropout 0,1 và residual dropout 0. Forward check yêu cầu output bốn logits hữu hạn cho mỗi mẫu.

> **📸 Chụp màn hình — `chapter5-ft-transformer-kaggle.ipynb`, cell 20.** Chụp khối `FTTransformer(...)` có số blocks, token width, attention heads/dropout và đoạn forward check shape `(3,4)`. **Chèn:** sau Bước 1. **Caption gợi ý:** “Khởi tạo FT-Transformer và kiểm tra đầu ra bốn lớp”.

**Bước 2: Huấn luyện.** Dùng AdamW, learning rate 0,0005, weight decay 0,0001, batch size 512, tối đa 8 epoch và patience 3. Log xác nhận **CPU**, 319.993 dòng train và 625 batch/epoch.

> **📸 Chụp màn hình — `chapter5-ft-transformer-kaggle.ipynb`, cell 18.** Chụp code `DataLoader`, nhánh AdamW cho FT và `F.cross_entropy(logits,yy,weight=weights,...)` ở cell 18. **Log train nằm ở cell 20**, không phải cell helper 18: chụp dòng `train rows 319993 batch size 512 batches/epoch 625 device cpu` và một vài mốc batch của epoch 1. **Chèn:** sau Bước 2. **Caption gợi ý:** “Training loop và tiến trình train FT-Transformer”.

**Bước 3: Chọn checkpoint.** Sau mỗi epoch, đánh giá Macro-F1 trên validation. Mô hình tốt nhất ở **epoch 3, validation Macro-F1 khoảng 0,4042**. Ba epoch tiếp theo không vượt mốc này nên dừng sau epoch 6 và nạp lại checkpoint epoch 3 trước khi chấm test.

> **📸 Chụp màn hình — `chapter5-ft-transformer-kaggle.ipynb`, cell 20.** Chụp dòng tổng kết epoch 3 (`val macro-F1 0.4042`), dòng tổng kết epoch 6 và `FT-Transformer best epoch 3 ... device cpu` ở cuối output cell 20. Có thể dùng hai ảnh nhỏ do log batch xen giữa. Muốn minh họa code nạp lại checkpoint, chụp `model.load_state_dict(best_state)` trong **cell 18**. **Chèn:** sau Bảng 5.13 và đoạn giải thích checkpoint. **Caption gợi ý:** “Early stopping và checkpoint epoch 3 của FT-Transformer”.

**Bảng 5.13. Quá trình train FT-Transformer, trích log đã làm tròn.**

| Epoch | Weighted train CE | Validation Macro-F1 | Checkpoint |
| --- | --- | --- | --- |
| 1 | 1,0091 | 0,3637 | — |
| 2 | 0,8597 | 0,3666 | — |
| 3 | 0,8245 | 0,4042 | Được chọn |
| 4 | 0,8097 | 0,4025 | — |
| 5 | 0,7939 | 0,3736 | — |
| 6 | 0,7900 | 0,3857 | — |

Training CE giảm từ 1,0091 xuống 0,7900 trong sáu epoch đã chạy. Tuy nhiên, validation Macro-F1 không giảm/tăng đơn điệu cùng loss: nó đạt đỉnh ở epoch 3 rồi dao động. Do đó, loss train thấp nhất ở epoch cuối không đồng nghĩa checkpoint test phải là epoch cuối. Các CE theo epoch trong notebook là trung bình các weighted loss theo batch.

**Bước 4: Dự đoán và đánh giá.** Chạy inference theo batch trên CPU cho test 99.962 dòng. Training ghi nhận **1.643,85 giây**, khoảng 27,40 phút, gồm quá trình theo dõi validation/chọn checkpoint; inference **29,82 giây**.

> **📸 Chụp màn hình — `chapter5-ft-transformer-kaggle.ipynb`, cell 18.** Chụp helper `predict_neural` với softmax cho FT và phần đo test inference trong `fit_neural_and_score`. **Output kết quả nằm ở cell 22**. **Chèn:** sau Bước 4. **Caption gợi ý:** “Inference theo batch và đánh giá test FT-Transformer”.

#### 5.4.4.3 Kết quả

> **📸 Chụp màn hình — `chapter5-ft-transformer-kaggle.ipynb`, cell 22.** Chụp bảng metric có `FULL`, `n_test=99962`, Macro-F1 khoảng `0.405247`, cùng bốn dòng metric theo Severity. Phần `training_seconds` và `inference_seconds` có thể chụp ở khung cuộn ngang riêng. **Chèn:** cuối mục 5.4.4.3. **Caption gợi ý:** “Output đánh giá FT-Transformer sau khi nạp checkpoint tốt nhất”.

**Bảng 5.14. Kết quả test FT-Transformer — FULL.**

| Metric | Giá trị test |
| --- | --- |
| Macro-F1 | 0,4052 |
| Accuracy | 0,6406 |
| Weighted-F1 | 0,6959 |
| Balanced Accuracy | 0,6620 |
| QWK | 0,2730 |

**Bảng 5.15. Kết quả từng lớp của FT-Transformer — FULL.**

| Severity | Precision | Recall | F1 | Support |
| --- | --- | --- | --- | --- |
| 1 | 0,1035 | 0,9188 | 0,1860 | 874 |
| 2 | 0,9224 | 0,6479 | 0,7612 | 79.647 |
| 3 | 0,4113 | 0,6193 | 0,4943 | 16.800 |
| 4 | 0,1114 | 0,4619 | 0,1795 | 2.641 |

FT-Transformer đạt Macro-F1 **0,4052**, Accuracy **64,06%** và Weighted-F1 **0,6959**. Đây là Macro-F1 cao nhất trong bốn output đã cung cấp, nhỉnh hơn XGBoost khoảng **0,0055**. Chênh lệch này là điểm quan sát trong một split/seed; chưa có khoảng tin cậy hoặc lặp nhiều seed để kết luận khác biệt ổn định.

So với XGBoost, FT-Transformer có F1 cao hơn ở Severity 2 (0,7612 so với 0,7233) và Severity 4 (0,1795 so với 0,1664), nhưng thấp hơn ở Severity 1 và 3. Ở Severity 4, FT-Transformer chỉ nhận đúng 1.220/2.641 mẫu, ít hơn 1.577 của XGBoost; đồng thời tổng dự đoán lớp 4 cũng giảm từ 16.315 xuống 10.955, làm precision tăng. Nhờ vậy, F1 lớp 4 cao hơn dù recall thấp hơn.

#### 5.4.4.4 Biểu đồ kết quả FT-Transformer

> **Ảnh đã chèn:** confusion matrix từ output cell 20 và hai learning curve từ output cell 22 đã có ngay bên dưới. Dùng trực tiếp các hình này cùng caption trong báo cáo; không cần chụp lại biểu đồ.

![Confusion matrix FT Transformer FULL](outputs/report_chapter5_kaggle/anh_goc_notebook/ft_transformer_cell20_confusion.png)

*Hình 5.5. Confusion matrix FT-Transformer — FULL. Nguồn: `chapter5-ft-transformer-kaggle.ipynb`, run `20261111T095148Z_ft_transformer_seed217`.*

![Learning curves FT Transformer](outputs/report_chapter5_kaggle/anh_goc_notebook/ft_transformer_cell22_learning_curves.png)

*Hình 5.6. Training CE và validation Macro-F1 của FT-Transformer, trích nguyên ảnh nhúng trong output notebook. Điểm test dùng checkpoint epoch 3; đường train thể hiện sáu epoch đã thực hiện.*

### 5.4.5 TabM

#### 5.4.5.1 Cơ sở lý thuyết

TabM được trình bày tại ICLR 2025 [5], sử dụng cơ chế nhiều nhánh mạng bảng với phần trọng số được chia sẻ và các tham số riêng cho từng nhánh, nhằm tạo hiệu ứng ensemble với số tham số hiệu quả hơn việc tạo nhiều mạng hoàn toàn độc lập.

Nhóm dùng variant chuẩn `arch_type="tabm"` từ package chính thức. Với $k=8$, model trả logits $B\times8\times4$. Training tính weighted Cross-Entropy riêng từng nhánh rồi lấy trung bình:

$$\mathcal L_{TabM}=\frac{1}{8}\sum_{j=1}^{8} CE_w(z_j,y)$$

Ở mỗi nhánh, `reduction="mean"` của weighted CE chuẩn hóa theo tổng trọng số nhãn của batch. Khi inference, softmax được áp dụng riêng từng nhánh trước khi trung bình xác suất:

$$p(y=c\mid x)=\frac{1}{8}\sum_{j=1}^{8}softmax(z_j)_c$$

Việc lấy trung bình xác suất lúc inference khác với tính training loss trên logits đã trung bình. Notebook thực hiện hai bước này theo đúng thứ tự nêu trên.

#### 5.4.5.2 Xây dựng mô hình

**Bước 1: Khởi tạo.** Dùng `tabm==0.0.3` theo log cài package, `arch_type="tabm"`, 8 nhánh, 2 blocks, chiều ẩn 128 và dropout 0,1. Input tiền xử lý giống giao thức neural ở mục 5.2; forward check xác nhận ba mẫu trả shape `3 × 8 × 4`.

> **📸 Chụp màn hình — `tabm-project.ipynb`, cell 20.** Chụp `TabM.make(...)` có `arch_type="tabm"`, `k`, số blocks, chiều ẩn/dropout và forward check `expected=(3, ..., 4)`. Giá trị `TABM_K=8` nằm ở cell 5. **Chèn:** sau Bước 1. **Caption gợi ý:** “Khởi tạo TabM tám nhánh và kiểm tra tensor đầu ra”.

**Bước 2: Huấn luyện.** Dùng CPU, batch size 512, AdamW với learning rate 0,0005 và weight decay 0,0001. Cấu hình tối đa 8 epoch, patience 3; mỗi epoch có 625 batch.

> **📸 Chụp màn hình — `tabm-project.ipynb`, cell 18.** Chụp nhánh `if tabm:` với `F.cross_entropy(logits[:,j,:],...)`, vòng `for j` và `.mean()` để thấy loss tính riêng từng nhánh. **Log thực chạy ở cell 20**: chụp dòng input/batch/`device cpu` và vài dòng batch epoch 1. **Chèn:** sau Bước 2. **Caption gợi ý:** “Training TabM bằng trung bình loss của từng nhánh”.

**Bước 3: Chọn checkpoint.** Run hoàn thành đủ 8 epoch. Validation Macro-F1 cao nhất khoảng **0,3729 tại epoch 8**; notebook sử dụng checkpoint này để đánh giá test.

> **📸 Chụp màn hình — `tabm-project.ipynb`, cell 20.** Chụp dòng cuối epoch 8 có train CE khoảng `0.8045`, validation Macro-F1 `0.3729` và dòng `TabM best epoch 8 ... device cpu`. Nếu bị ngăn bởi ảnh confusion, dùng hai khung. **Chèn:** sau Bảng 5.16 và đoạn nhận xét tiến trình. **Caption gợi ý:** “Kết thúc tám epoch và chọn checkpoint TabM”.

**Bảng 5.16. Quá trình train TabM, trích log đã làm tròn.**

| Epoch | Weighted train CE | Validation Macro-F1 | Checkpoint |
| --- | --- | --- | --- |
| 1 | 1,0592 | 0,3132 | — |
| 2 | 0,9212 | 0,3277 | — |
| 3 | 0,8809 | 0,3538 | — |
| 4 | 0,8570 | 0,3587 | — |
| 5 | 0,8401 | 0,3567 | — |
| 6 | 0,8261 | 0,3633 | — |
| 7 | 0,8148 | 0,3722 | — |
| 8 | 0,8045 | 0,3729 | Được chọn |

Weighted train CE giảm từ 1,0592 xuống 0,8045. Validation nhìn chung tăng nhưng vẫn có dao động, ví dụ epoch 5 thấp hơn epoch 4. Điểm validation tốt nhất xuất hiện ở epoch cuối ngân sách hiện tại; kết quả chưa cho biết model sẽ còn cải thiện hay bắt đầu suy giảm nếu tăng epoch.

**Bước 4: Dự đoán và đánh giá.** Tính trung bình xác suất của 8 nhánh và lấy `argmax` để tạo nhãn Severity. Training ghi nhận **265,38 giây**, khoảng 4,42 phút; inference **2,22 giây**.

> **📸 Chụp màn hình — `tabm-project.ipynb`, cell 18.** Trong `predict_neural`, chụp dòng softmax theo lớp rồi `.mean(dim=1)` để minh họa trung bình xác suất tám nhánh. Chụp kèm đoạn gọi inference trên test nếu cần. **Bảng điểm nằm ở cell 22**. **Chèn:** sau Bước 4. **Caption gợi ý:** “Trung bình xác suất các nhánh TabM khi inference”.

#### 5.4.5.3 Kết quả

> **📸 Chụp màn hình — `tabm-project.ipynb`, cell 22.** Chụp bảng metric có `FULL`, `n_test=99962`, Macro-F1 khoảng `0.374560` và classification report đủ bốn Severity. **Chèn:** cuối mục 5.4.5.3. **Caption gợi ý:** “Output đánh giá TabM trên test FULL”.

**Bảng 5.17. Kết quả test TabM — FULL.**

| Metric | Giá trị test |
| --- | --- |
| Macro-F1 | 0,3746 |
| Accuracy | 0,5569 |
| Weighted-F1 | 0,6269 |
| Balanced Accuracy | 0,6765 |
| QWK | 0,2140 |

**Bảng 5.18. Kết quả từng lớp của TabM — FULL.**

| Severity | Precision | Recall | F1 | Support |
| --- | --- | --- | --- | --- |
| 1 | 0,1023 | 0,8993 | 0,1836 | 874 |
| 2 | 0,9457 | 0,5290 | 0,6785 | 79.647 |
| 3 | 0,3755 | 0,6624 | 0,4793 | 16.800 |
| 4 | 0,0898 | 0,6153 | 0,1568 | 2.641 |

TabM đạt Macro-F1 **0,3746**, Accuracy **55,69%** và Balanced Accuracy **0,6765**. Recall Severity 4 là **0,6153**, cao nhất trong bốn output, nhưng precision chỉ **0,0898**. Mô hình dự đoán Severity 4 cho 18.087 dòng, trong đó 1.625 dòng đúng. Số false positive lớn làm F1 của lớp này chỉ đạt 0,1568.

Trong hàng Severity 2, TabM nhận đúng 42.133 mẫu, đồng thời chuyển 17.887 mẫu sang Severity 3 và 13.505 mẫu sang Severity 4. Điều này góp phần làm Accuracy thấp hơn XGBoost và FT-Transformer trong lần thực nghiệm hiện tại.

#### 5.4.5.4 Biểu đồ kết quả TabM

> **Ảnh đã chèn:** confusion matrix từ output cell 20 và hai learning curve từ output cell 22 đã có ngay bên dưới. Dùng trực tiếp các hình này cùng caption trong báo cáo; không cần chụp lại biểu đồ.

![Confusion matrix TabM FULL](outputs/report_chapter5_kaggle/anh_goc_notebook/tabm_cell20_confusion.png)

*Hình 5.7. Confusion matrix TabM — FULL. Nguồn: `tabm-project.ipynb`, run `20261111T103101Z_tabm_seed217`.*

![Learning curves TabM](outputs/report_chapter5_kaggle/anh_goc_notebook/tabm_cell22_learning_curves.png)

*Hình 5.8. Training CE và validation Macro-F1 của TabM, trích nguyên ảnh nhúng trong output notebook. Checkpoint được chọn tại epoch 8.*

### 5.4.6 So sánh kết quả

> **Ảnh đã chèn:** Bảng 5.19 và hai biểu đồ Hình 5.9–5.10 bên dưới là phần tổng hợp từ bốn output; chúng không thuộc một cell riêng trong notebook nào. Có thể dùng trực tiếp bảng, biểu đồ và caption đã có trong tutorial khi chuyển nội dung sang báo cáo nhóm.

**Bảng 5.19. So sánh metric test của bốn mô hình — FULL, 99.962 mẫu.**

| Model | Macro-F1 | Accuracy | Weighted-F1 | Balanced Acc. | QWK |
| --- | --- | --- | --- | --- | --- |
| FT-Transformer | 0,4052 | 0,6406 | 0,6959 | 0,6620 | 0,2730 |
| XGBoost | 0,3998 | 0,6022 | 0,6675 | 0,6894 | 0,2360 |
| TabM | 0,3746 | 0,5569 | 0,6269 | 0,6765 | 0,2140 |
| WCFR-XGBoost | 0,3524 | 0,5307 | 0,6055 | 0,6541 | 0,1971 |

Thứ tự Macro-F1 quan sát được là **FT-Transformer → XGBoost → TabM → WCFR–XGBoost**. FT-Transformer cao nhất về Macro-F1, Accuracy, Weighted-F1 và QWK; XGBoost cao nhất về Balanced Accuracy. Chỉ số xếp hạng khác nhau phản ánh các cách cân nhắc precision/recall và phân bố lớp khác nhau, không phải mâu thuẫn trong cách chấm điểm.

![Comparison FULL](outputs/report_chapter5_kaggle/comparison_full.png)

*Hình 5.9. So sánh Macro-F1 và Accuracy của bốn mô hình — FULL. Nguồn: các bảng metric trong bốn notebook output, đã đối chiếu lại từ confusion matrix.*

![Class F1 FULL](outputs/report_chapter5_kaggle/class_f1_full.png)

*Hình 5.10. F1 theo từng mức Severity — FULL. Support theo thứ tự 1–4 là 874 / 79.647 / 16.800 / 2.641.*

Biểu đồ theo lớp cho thấy XGBoost có F1 cao nhất ở Severity 1 và 3, còn FT-Transformer ở Severity 2 và 4. Cả bốn phương pháp đều có khoảng cách lớn giữa F1 lớp 2 và F1 các lớp 1, 4. Khó khăn chung này cần được giữ trong nhận xét, ngay cả khi một mô hình có điểm trung bình cao nhất.

**Bảng 5.20. Thời gian các giai đoạn đã được đo, đơn vị giây.**

| Model | Tiền xử lý | Chọn feature | Training | Inference | Tổng các pha |
| --- | --- | --- | --- | --- | --- |
| FT-Transformer | 2,44 | 0,00 | 1643,85 | 29,82 | 1676,11 |
| XGBoost | 2,98 | 0,00 | 6,64 | 1,21 | 10,84 |
| TabM | 2,41 | 0,00 | 265,38 | 2,22 | 270,00 |
| WCFR-XGBoost | 3,56 | 135,45 | 105,88 | 1,35 | 246,23 |

Cột tổng là tổng bốn pha được ghi trong bảng, không phải toàn bộ thời gian phiên notebook, cài package, đọc CSV hoặc tạo ZIP. Training neural bao gồm các epoch, validation và chọn checkpoint. Inference đo trên cả tập test, sau bước warm-up theo code.

XGBoost có thời gian train được ghi nhận ngắn nhất trong bộ output này và sử dụng CUDA. Ba nhánh còn lại dùng CPU, nên không dùng tỷ số thời gian để kết luận ưu thế tốc độ thuần túy của thuật toán. Riêng WCFR, ngoài 105,88 giây fit classifier còn có 135,45 giây chọn feature. Bốn run hiện tại chưa chứng minh chọn Top-10 giúp giảm tổng thời gian pipeline.

### 5.4.7 Đánh giá kết quả mô hình

> **📸 Ở mục nhận xét:** dùng các bảng kết quả và hình đã chèn ở những mục trước để dẫn chứng; phần này không có thêm thao tác/cell cần chụp. Khi đánh số lại hình, sửa các tham chiếu theo số cuối cùng trong báo cáo.

**1. Phân bố lớp giải thích một phần chênh lệch giữa các metric.** Test có 79.647/99.962 mẫu thuộc Severity 2, khoảng **79,68%**. Về mặt số học, một quy tắc luôn dự đoán lớp 2 sẽ đạt Accuracy khoảng 79,68%, nhưng Macro-F1 chỉ khoảng **0,2217**. Đây là mốc đối chiếu tính từ nhãn test, không phải một thuật toán thứ năm được huấn luyện. Cả bốn mô hình có Accuracy thấp hơn mốc này nhưng Macro-F1 cao hơn, thể hiện đánh đổi để nhận diện thêm các lớp khác. Vì vậy, không mô tả Accuracy 64,06% của mô hình đứng đầu là chất lượng cao chỉ dựa vào con số tổng thể.

**2. Recall cao ở lớp hiếm đi kèm precision thấp.** Cả bốn model có recall Severity 1 gần hoặc vượt 0,90, nhưng precision chỉ khoảng 0,08–0,11. Các lỗi từ lớp phổ biến sang lớp hiếm tạo nhiều false positive. Hành vi này phù hợp với mục tiêu khuyến khích lớp hiếm của weighted loss; chưa có thí nghiệm bỏ class weights để kết luận trọng số là nguyên nhân duy nhất.

**3. FT-Transformer nhỉnh hơn về điểm chính, XGBoost vẫn cạnh tranh.** Chênh lệch Macro-F1 khoảng 0,0055 nhỏ hơn nhiều so với khoảng cách giữa F1 lớp phổ biến và lớp hiếm. Một seed/split chưa cho phép khẳng định thứ hạng ổn định ở dữ liệu mới. Kết quả nên được trình bày như một phép so sánh baseline có cấu hình và phạm vi cụ thể.

**4. WCFR chưa đem lại cải thiện trong cấu hình đã chạy.** Top-10 cố định cho Macro-F1 thấp hơn nhánh đầy đủ feature. Các hướng kiểm tra tiếp theo gồm chọn k bằng validation, đánh giá độ ổn định selector, và chạy lại hai classifier cùng phiên bản/thiết bị để kiểm soát yếu tố gây nhiễu. Không thay đổi kết quả đã có để phù hợp kỳ vọng paper hoặc kỳ vọng mô hình mới hơn phải tốt hơn.

**5. Giới hạn về dữ liệu, môi trường và bằng chứng tái lập.** Dữ liệu chỉ là file 500.000 bản ghi. Split theo nhóm gần đúng không phải temporal holdout và chưa chứng minh khả năng dự đoán ở tương lai hoặc bang chưa gặp. Các phiên Kaggle khác Python/NumPy, hai nhánh boosting khác phiên bản XGBoost và thiết bị train. Bốn file notebook có đủ bảng điểm và ảnh, nhưng chưa có các CSV `split_ids.csv`, `predictions.csv`, cùng `environment.json` trong thư mục nguồn để kiểm tra chi tiết từng bản ghi, xác suất và toàn bộ phần cứng.

**Kết luận chương.** Nhóm đã xây dựng và thực thi thành công bốn pipeline XGBoost, WCFR–XGBoost, FT-Transformer và TabM ở chế độ FULL trên `Accidents_500.csv`, sử dụng giao thức feature, trọng số lớp và chia tập được mô tả trong chương. Trên test 99.962 mẫu, FT-Transformer đạt Macro-F1 cao nhất 0,4052, tiếp theo là XGBoost 0,3998, TabM 0,3746 và WCFR–XGBoost 0,3524. Tuy nhiên, chất lượng của các lớp ít mẫu vẫn hạn chế; việc chuẩn hóa môi trường, lặp thực nghiệm và kiểm tra temporal holdout là những bước cần thiết để đánh giá mức ổn định của kết quả.

**KẾT THÚC NỘI DUNG CHƯƠNG 5**

---

## Phụ lục hướng dẫn: lấy ảnh và đối chiếu output

### 1. Nguồn số liệu và mức độ đã kiểm tra

Các bảng metric/classification report được trích từ HTML nhúng trong bốn notebook, thường đã làm tròn 6 chữ số thập phân. Confusion matrix được đọc từ ảnh gốc; 16 ô của mỗi model được đối chiếu bằng cách tính lại Accuracy, Macro-F1, Weighted-F1, Balanced Accuracy, QWK và precision/recall/F1 từng lớp. Tất cả khớp trong sai số làm tròn 6 chữ số. Các bảng trong nội dung chương dùng 4 chữ số cho score và 2 chữ số cho thời gian.

Quá trình biên soạn chỉ đọc kết quả đã lưu, không huấn luyện lại model. Đã kiểm tra cùng SHA-256 dữ liệu, code feature, code split, seed và thống kê chia tập giữa bốn notebook. Chưa so sánh ID chính xác hoặc kiểm tra từng xác suất dự đoán vì các file CSV gốc không nằm trong thư mục `DataMining/Output` hiện tại. Không coi việc tính lại metric từ confusion matrix là đã kiểm tra `predictions.csv`.

| File đối chiếu đã xuất | Nội dung |
|---|---|
| [comparison_full_from_notebooks.csv](outputs/report_chapter5_kaggle/comparison_full_from_notebooks.csv) | Bảng metric trích nguyên giá trị đã hiển thị trong notebook |
| [class_metrics_full_from_notebooks.csv](outputs/report_chapter5_kaggle/class_metrics_full_from_notebooks.csv) | 16 dòng metric theo lớp từ notebook |
| [comparison_full_verified.csv](outputs/report_chapter5_kaggle/comparison_full_verified.csv) | Score tính lại từ confusion counts và thời gian trích từ notebook |
| [class_metrics_full_verified.csv](outputs/report_chapter5_kaggle/class_metrics_full_verified.csv) | Precision/recall/F1/support tính lại từ confusion counts |
| [confusion_counts_full.csv](outputs/report_chapter5_kaggle/confusion_counts_full.csv) | 64 ô đếm, kèm tên model và nhãn hàng/cột |
| [source_manifest.json](outputs/report_chapter5_kaggle/source_manifest.json) | Tên/hash notebook, checksum dữ liệu, code feature/split và nguồn từng hình |
| [confusion_crosscheck.json](outputs/report_chapter5_kaggle/confusion_crosscheck.json) | Phương pháp đối chiếu confusion matrix và giới hạn làm tròn |

### 2. Bảng tra nhanh notebook, cell và ảnh cần chụp

Đếm cell từ 1, tính cả Markdown. Các execution count dưới đây đọc từ đúng bốn file output hiện tại; nếu chạy lại hoặc thêm cell, số hiển thị có thể thay đổi. Ưu tiên tên file và chuỗi nhận diện code.

| Mục báo cáo / nội dung | Notebook | Cell | Chuỗi/vùng cần tìm và chụp |
|---|---|---:|---|
| 5.1.1 — quy mô, khoảng thời gian | `xgboost.ipynb` | 7 | Output `Shape`, checksum, duplicate và `Start_Time range` |
| 5.1.2 — phân bố Severity | `xgboost.ipynb` | 7 | Biểu đồ phân bố nhãn cuối output |
| 5.2 Bước 1 — import và đọc CSV | `xgboost.ipynb` | 5, 7 | Import thư viện; `pd.read_csv`; bảng schema/missing |
| 5.2 Bước 2 — feature/thời tiết | `xgboost.ipynb` | 9 | Danh sách feature; `make_safe_features`, `weather_ok`; output 41 feature |
| 5.2 Bước 3 — mapping nhãn | `xgboost.ipynb` | 9 | `TARGET_TO_CODE`, `CODE_TO_TARGET`, tạo `y` |
| 5.2 Bước 4 và 5.3.1 — chia tập | `xgboost.ipynb` | 11 | `event_groups`, hai `StratifiedGroupKFold`; output ba tập |
| 5.2 Bước 5 — sparse encoding | `xgboost.ipynb` | 13 | Median, vocabulary, one-hot; shape `(319993, 505)` |
| 5.2 Bước 5 — neural encoding | `chapter5-ft-transformer-kaggle.ipynb` | 13 | `StandardScaler().fit(num_train)`; shape số/category |
| 5.2 Bước 6 — class weights | `xgboost.ipynb` | 13 | Công thức và dòng `Class weights train` |
| 5.3.2 — cấu hình/môi trường | Cả bốn notebook | 5 | CONFIG và output version; thiết bị lấy ở cell train của từng model |
| 5.4.1 — metric chung | `xgboost.ipynb` | 15 | `add_success`, các metric và confusion matrix |
| 5.4.2 — XGBoost | `xgboost.ipynb` | 17 | Params → fit → validation log → predict; confusion trong output cùng cell |
| 5.4.2.3 — kết quả XGBoost | `xgboost.ipynb` | 19 | Hai bảng điểm/từng lớp; cột thời gian; status ở cuối |
| 5.4.3 Bước 1–2 — WCFR | `wcfr-xgboost1.ipynb` | 18 | Sample train, `wcfr_select`; bảng Top-10 đầy đủ |
| 5.4.3 Bước 3–4 — classifier | `wcfr-xgboost1.ipynb` | 17, 18 | Params helper ở 17; subset indices, lời gọi fit và log ở 18 |
| 5.4.3.3 — kết quả WCFR | `wcfr-xgboost1.ipynb` | 20 | Hai bảng điểm, thời gian selector/classifier và status |
| 5.4.4 Bước 1 — FT architecture | `chapter5-ft-transformer-kaggle.ipynb` | 20 | `FTTransformer(...)` và forward check |
| 5.4.4 Bước 2–4 — FT training/inference | `chapter5-ft-transformer-kaggle.ipynb` | 18, 20 | Helper ở 18; log batch/epoch, best epoch 3, confusion ở 20 |
| 5.4.4.3–4 — kết quả/curves FT | `chapter5-ft-transformer-kaggle.ipynb` | 22 | Hai bảng điểm; ảnh hai learning curves; status cuối output |
| 5.4.5 Bước 1 — TabM architecture | `tabm-project.ipynb` | 20 | `TabM.make(...)`, `k=8` từ CONFIG và forward check |
| 5.4.5 Bước 2–4 — TabM train/inference | `tabm-project.ipynb` | 18, 20 | Loss từng nhánh và mean softmax ở 18; log/best epoch 8/confusion ở 20 |
| 5.4.5.3–4 — kết quả/curves TabM | `tabm-project.ipynb` | 22 | Hai bảng điểm; learning curves; status cuối output |
| 5.4.6 — so sánh bốn model | Tutorial và PNG đã tổng hợp | — | Bảng ở Markdown Preview; `comparison_full.png`, `class_f1_full.png` |
| Hồ sơ kết quả — ZIP | XGBoost / WCFR / FT / TabM | 21 / 22 / 24 / 24 | Output directory, tên ZIP và link tải đúng run ID |

**Các cell chính và execution count trong bản đã tải:**

| Notebook | Khởi tạo / log train / confusion | Bảng kết quả / status | Learning curves | Tạo ZIP |
|---|---|---|---|---|
| `xgboost.ipynb` | Cell 17, In [7] | Cell 19, In [8] | — | Cell 21, In [9] |
| `wcfr-xgboost1.ipynb` | Cell 18, In [18] | Cell 20, In [19] | — | Cell 22, In [20] |
| `chapter5-ft-transformer-kaggle.ipynb` | Cell 20, In [10] | Cell 22, In [11] | Cell 22, In [11] | Cell 24, In [12] |
| `tabm-project.ipynb` | Cell 20, In [8] | Cell 22, In [9] | Cell 22, In [9] | Cell 24, In [10] |

Một ảnh code nên cho thấy câu lệnh và các tham số liên quan; một ảnh output nên cho thấy kết quả thực tế. Đoạn helper dài có thể tách thành ảnh code train và ảnh code inference. Các bảng chính trong chương vẫn được trình bày dạng bảng thật để đọc số; ảnh output bổ sung bằng chứng chạy.

### 3. Danh sách hình đã chèn và file PNG nguồn

| Caption | File PNG |
|---|---|
| Hình 5.1 — Phân bố Severity FULL | [PNG gốc](outputs/report_chapter5_kaggle/anh_goc_notebook/xgboost_cell7_label_distribution.png) |
| Hình 5.2 — XGBoost confusion FULL | [PNG](outputs/report_chapter5_kaggle/anh_goc_notebook/xgboost_cell17_confusion.png) |
| Hình 5.3 — WCFR–XGBoost confusion FULL | [PNG](outputs/report_chapter5_kaggle/anh_goc_notebook/wcfr_xgboost_cell18_confusion.png) |
| Hình 5.4 — Validation hai nhánh boosting | [PNG](outputs/report_chapter5_kaggle/validation_boosting_full.png) |
| Hình 5.5 — FT-Transformer confusion FULL | [PNG](outputs/report_chapter5_kaggle/anh_goc_notebook/ft_transformer_cell20_confusion.png) |
| Hình 5.6 — FT-Transformer learning curves | [PNG gốc](outputs/report_chapter5_kaggle/anh_goc_notebook/ft_transformer_cell22_learning_curves.png) |
| Hình 5.7 — TabM confusion FULL | [PNG](outputs/report_chapter5_kaggle/anh_goc_notebook/tabm_cell20_confusion.png) |
| Hình 5.8 — TabM learning curves | [PNG gốc](outputs/report_chapter5_kaggle/anh_goc_notebook/tabm_cell22_learning_curves.png) |
| Hình 5.9 — So sánh Macro-F1 và Accuracy | [PNG](outputs/report_chapter5_kaggle/comparison_full.png) |
| Hình 5.10 — F1 theo từng Severity | [PNG](outputs/report_chapter5_kaggle/class_f1_full.png) |

Các ảnh trong `outputs/report_chapter5_kaggle/anh_goc_notebook/` được trích trực tiếp từ PNG nhúng của bốn notebook, chỉ cắt lề trắng ngoài ảnh và giữ nguyên tiêu đề, trục, số liệu, thanh màu. Bốn confusion matrix và hai learning curves đang chèn trong tutorial dùng các ảnh gốc này. Những file `confusion_*_full.png` dựng lại trước đó được giữ riêng để đối chiếu. Hình validation boosting vẫn là hình nối các điểm đã in trong log; không nhận là CSV đầy đủ mọi vòng. File `anh_goc_notebook/nguon_anh.json` ghi notebook, cell và vùng cắt của từng ảnh.

Các hình đã được đặt đúng vị trí trong tutorial Markdown và bản DOCX này; bảng liệt kê trên dùng để truy xuất PNG nguồn khi đưa chương vào báo cáo nhóm. Giữ tỷ lệ ảnh, căn giữa và đặt caption bên dưới. Nếu muốn bổ sung ảnh chụp code như PDF mẫu, đánh số hình bổ sung rồi cập nhật các tham chiếu.

### 4. Hồ sơ run để lưu cùng báo cáo

| Model | Run ID trên Kaggle |
| --- | --- |
| XGBoost | `20261111T105341Z_xgboost_seed217` |
| WCFR-XGBoost | `20261111T053509Z_wcfr_xgboost_seed217` |
| FT-Transformer | `20261111T095148Z_ft_transformer_seed217` |
| TabM | `20261111T103101Z_tabm_seed217` |

Từ phần Output của mỗi notebook Kaggle, tải thêm ZIP có đúng run ID tương ứng. Bổ sung `config.json`, `environment.json`, `split_ids.csv`, `predictions.csv`, `metrics.csv`, `class_metrics.csv`, learning curves và danh sách WCFR vào hồ sơ nhóm. Các file `*_config_from_source.json` trong thư mục tài liệu này chỉ là CONFIG đọc từ code cell, không thay thế toàn bộ `config.json` đã xuất ở runtime.

> **📸 Chụp thao tác lưu kết quả:** mở **`xgboost.ipynb` cell 21**, **`wcfr-xgboost1.ipynb` cell 22**, **FT cell 24**, **TabM cell 24**. Chụp output có `Output directory`, `ZIP` và link tải tương ứng. Nếu minh họa thao tác trên Kaggle, chụp file ZIP đúng tên run đang xuất hiện trong khu vực file output. **Chèn:** phần phụ lục/hồ sơ thực nghiệm, sau bảng run ID. **Caption gợi ý:** “Lưu và tải bộ kết quả của bốn mô hình trên Kaggle”.

Checksum dữ liệu ghi trong cả bốn output:

```text
419a4ed17cd7318a40d6060c22d82c3ee6cc483c18423f6f1985f8ac8e2c077f
```

### 5. Checklist khi chuyển sang báo cáo chính

- [ ] Chèn sau Chương 4 và dùng đúng Heading 1–4 của báo cáo nhóm.
- [ ] Giữ nhãn FULL, 500.000 dòng tổng, 319.993 train, 80.045 validation, 99.962 test.
- [ ] Giữ cùng thứ tự Severity 1–4 trong bảng và confusion matrix.
- [ ] Dùng FT-Transformer 0,4052 là điểm Macro-F1 cao nhất của bộ Kaggle này.
- [ ] Giữ nhận xét lớp hiếm có recall cao nhưng precision thấp.
- [ ] Ghi XGBoost train CUDA; WCFR/FT/TabM train CPU và hai bản XGBoost khác version.
- [ ] Không sử dụng kết quả DEMO local hoặc nhận xét log lỗi của run local cho bộ FULL Kaggle.
- [ ] Ghi Top-10 đúng thứ tự; feature cuối là `pressure_in`.
- [ ] Ghi FT chọn epoch 3, dừng sau 6; TabM chọn epoch 8; hai nhánh boosting chạy 250 vòng.
- [ ] Ghi nguồn run cho bảng/hình; tải ZIP để bổ sung kiểm tra ID, xác suất và môi trường.
- [ ] Cập nhật mục lục, số bảng/hình, tài liệu tham khảo và kiểm tra trang bị ngắt giữa bảng.

### 6. Ảnh Macro-F1 test trích từ từng notebook

Mỗi notebook riêng đã xuất một biểu đồ Macro-F1 test cho chính model đó. Bốn ảnh dưới đây lấy trực tiếp từ output, có thể dùng làm phụ lục bằng chứng chạy; biểu đồ so sánh bốn model trong mục 5.4.6 vẫn dùng để nhận xét chung.

![Macro-F1 test XGBoost](outputs/report_chapter5_kaggle/anh_goc_notebook/xgboost_cell19_test_macro_f1.png)

*Hình phụ lục A.1. Macro-F1 test XGBoost — FULL; ảnh nhúng từ `xgboost.ipynb`, cell 19.*

![Macro-F1 test WCFR–XGBoost](outputs/report_chapter5_kaggle/anh_goc_notebook/wcfr_xgboost_cell20_test_macro_f1.png)

*Hình phụ lục A.2. Macro-F1 test WCFR–XGBoost — FULL; ảnh nhúng từ `wcfr-xgboost1.ipynb`, cell 20.*

![Macro-F1 test FT-Transformer](outputs/report_chapter5_kaggle/anh_goc_notebook/ft_transformer_cell22_test_macro_f1.png)

*Hình phụ lục A.3. Macro-F1 test FT-Transformer — FULL; ảnh nhúng từ `chapter5-ft-transformer-kaggle.ipynb`, cell 22.*

![Macro-F1 test TabM](outputs/report_chapter5_kaggle/anh_goc_notebook/tabm_cell22_test_macro_f1.png)

*Hình phụ lục A.4. Macro-F1 test TabM — FULL; ảnh nhúng từ `tabm-project.ipynb`, cell 22.*

## Tài liệu tham khảo và nguồn biên soạn

[1] T. Chen và C. Guestrin, *XGBoost: A Scalable Tree Boosting System*, KDD 2016. [DOI 10.1145/2939672.2939785](https://doi.org/10.1145/2939672.2939785). Code: [dmlc/xgboost](https://github.com/dmlc/xgboost).

[2] H. Zhou, X. Wang và Y. Zhang, *Feature selection based on weighted conditional mutual information*, Applied Computing and Informatics, 20(1/2), 55–68. Bản PDF mang thông tin issue 2024, kèm ghi chú của nhà xuất bản về ngày công bố gốc 07/01/2020. Dùng mục 3.1, Eq. (13), pseudo-code và các định nghĩa MI/CMI. [DOI 10.1016/j.aci.2019.12.003](https://doi.org/10.1016/j.aci.2019.12.003).

[3] Y. A. Alobidan, A. Li, B. Soh và Z. Almudayni, *Feature Selection for Accident Severity Modeling: A WCFR-Based Analysis on the U.S. Accidents Dataset*, Electronics 15(6), 1308, 2026. Dùng để tham khảo bối cảnh và Top-k; phiên bản tiêu chí triển khai là WCFR gốc đã ghi ở [2]. [DOI 10.3390/electronics15061308](https://doi.org/10.3390/electronics15061308).

[4] Y. Gorishniy và cộng sự, *Revisiting Deep Learning Models for Tabular Data*, NeurIPS 2021. [Paper](https://arxiv.org/abs/2106.11959), [repository](https://github.com/yandex-research/rtdl-revisiting-models).

[5] Y. Gorishniy và cộng sự, *TabM: Advancing Tabular Deep Learning With Parameter-Efficient Ensembling*, ICLR 2025. [Paper](https://arxiv.org/abs/2410.24210), [code chính thức](https://github.com/yandex-research/tabm).

[6] Dữ liệu [Accidents in US — Kaggle](https://www.kaggle.com/datasets/dybuao/accidents-in-us?select=Accidents_500.csv), file `Accidents_500.csv`. Các kết quả trong chương lấy từ bốn notebook output của nhóm, không phải điểm benchmark trong paper.

[7] [Đồ án mẫu `[6]_IS217Q11_23520009_23520753.pdf`](<../Pro/[6]_IS217Q11_23520009_23520753.pdf>), Chương 5, trang PDF 366–388. Dùng làm mẫu bố cục và cách trình bày lý thuyết → xây dựng → kết quả → hình → so sánh.

[8] [Báo cáo hiện tại của nhóm](https://docs.google.com/document/d/1bUMDX4sEpxA-H9lH4VqxCt-eGHKi4VE9/edit), tiêu đề `24520814_24521985_v5.docx`. Dùng để khớp tên đề tài, thành viên, mạch chương và style; tutorial được biên soạn ở file Markdown, chưa chèn vào Google Docs.

Ghi chú triển khai chi tiết: [PAPER_IMPLEMENTATION_NOTES.md](PAPER_IMPLEMENTATION_NOTES.md). Khi có khác biệt giữa ghi chú môi trường cũ và output mới, dùng log/metadata của đúng bốn run Kaggle nêu trong tutorial này.
