# CHƯƠNG 5: QUÁ TRÌNH KHAI THÁC DỮ LIỆU (DATA MINING)

Ở các chương trước, nhóm đã xây dựng kho dữ liệu, tích hợp dữ liệu bằng SSIS, phân tích đa chiều bằng SSAS và lập báo biểu cho dữ liệu tai nạn giao thông tại Mỹ. Chương này tiếp nối project bằng bài toán phân loại mức ảnh hưởng của tai nạn tới giao thông trên file `Accidents_500.csv`, sử dụng bốn phương pháp XGBoost, WCFR–XGBoost, FT-Transformer và TabM.

Các số liệu kết quả được chép từ output `FULL`, trạng thái `success` trong bốn notebook Kaggle được liệt kê tại Bảng 5.7. Các run local trong workspace là những lượt chạy riêng (gồm một số run FULL lỗi, một run TabM FULL thành công và các run DEMO); chúng không được dùng để thay thế hay trộn vào bảng so sánh Kaggle FULL.

Severity là mức độ ảnh hưởng của sự cố tới giao thông theo nhãn trong dữ liệu. Trong chương này, Severity không được diễn giải thành số người chết hoặc bị thương.

## 5.1 Mô tả bộ dữ liệu

### 5.1.1 Tổng quan dữ liệu

Dữ liệu sử dụng là file `Accidents_500.csv` thuộc bộ U.S. Accidents trên Kaggle [6]. File khảo sát có 500.000 dòng và 46 cột. Mỗi dòng là một bản ghi sự cố với nhãn Severity và các trường về thời gian, vị trí, thời tiết, điều kiện đường và ánh sáng. Cột `Start_Time` trong file có giá trị từ `2016-01-14 20:18:33` đến `2023-03-31 22:46:13`.

Kiểm tra file cho thấy không có dòng trùng toàn bộ; `ID` có 500.000 giá trị duy nhất. Hash SHA-256 của file là `419a4ed17cd7318a40d6060c22d82c3ee6cc483c18423f6f1985f8ac8e2c077f`, trùng với checksum được ghi trong output của bốn notebook.

**Bảng 5.1. Phân bố nhãn Severity trong 500.000 dòng.**

| Severity | Số bản ghi | Tỷ lệ |
|---|---:|---:|
| 1 | 4.274 | 0,8548% |
| 2 | 398.142 | 79,6284% |
| 3 | 84.520 | 16,9040% |
| 4 | 13.064 | 2,6128% |
| Tổng | 500.000 | 100,0000% |

Severity 2 chiếm phần lớn dữ liệu, trong khi Severity 1 và 4 có ít bản ghi hơn. Vì vậy, phần đánh giá báo cáo Macro-F1 cùng các chỉ số theo từng lớp, không chỉ báo cáo Accuracy.

![Phân bố nhãn Severity trong CSV](outputs/report_chapter5_kaggle/anh_goc_notebook/xgboost_cell7_label_distribution.png)

*Hình 5.1. Phân bố Severity trong CSV, ảnh trích từ output cell 7 của `xgboost.ipynb`; chỉ cắt lề trắng quanh biểu đồ.*

### 5.1.2 Mô tả chi tiết bộ dữ liệu

Bảng 5.2 nhóm 46 cột theo kiểu dữ liệu quan sát trong CSV. Việc nhóm chỉ giúp đọc schema; quyết định đưa cột vào mô hình được trình bày riêng ở mục 5.2.

**Bảng 5.2. Schema CSV theo nhóm trường và kiểu dữ liệu.**

| Nhóm trường | Thuộc tính trong file | Kiểu dữ liệu trong CSV |
|---|---|---|
| Định danh và nhãn | `ID`, `Source`, `Severity` | Chuỗi, chuỗi, số nguyên |
| Thời gian | `Start_Time`, `End_Time`, `Weather_Timestamp` | Chuỗi thời gian |
| Tọa độ và khoảng cách | `Start_Lat`, `Start_Lng`, `End_Lat`, `End_Lng`, `Distance(mi)` | Số thực |
| Địa chỉ và mô tả | `Description`, `Street`, `City`, `County`, `State`, `Zipcode`, `Country`, `Timezone`, `Airport_Code` | Chuỗi |
| Thời tiết dạng số | `Temperature(F)`, `Wind_Chill(F)`, `Humidity(%)`, `Pressure(in)`, `Visibility(mi)`, `Wind_Speed(mph)`, `Precipitation(in)` | Số thực |
| Thời tiết dạng danh mục | `Wind_Direction`, `Weather_Condition` | Chuỗi |
| Cờ hạ tầng đường | `Amenity`, `Bump`, `Crossing`, `Give_Way`, `Junction`, `No_Exit`, `Railway`, `Roundabout`, `Station`, `Stop`, `Traffic_Calming`, `Traffic_Signal`, `Turning_Loop` | Boolean |
| Ánh sáng và chạng vạng | `Sunrise_Sunset`, `Civil_Twilight`, `Nautical_Twilight`, `Astronomical_Twilight` | Chuỗi danh mục |

## 5.2 Kiểm tra và tiền xử lý dữ liệu

### Bước 1: Kiểm tra chất lượng

Notebook đọc CSV, kiểm tra schema, checksum, nhãn, dòng trùng và khoảng thời gian. Bảng 5.3 ghi các cột có số giá trị thiếu lớn nhất trong file trước khi tiền xử lý. Số liệu được tính trực tiếp trên CSV 500.000 dòng.

**Bảng 5.3. Một số cột có giá trị thiếu trong CSV gốc.**

| Thuộc tính | Số giá trị thiếu | Tỷ lệ thiếu |
|---|---:|---:|
| `End_Lat` | 220.377 | 44,0754% |
| `End_Lng` | 220.377 | 44,0754% |
| `Precipitation(in)` | 142.616 | 28,5232% |
| `Wind_Chill(F)` | 129.017 | 25,8034% |
| `Wind_Speed(mph)` | 36.987 | 7,3974% |
| `Visibility(mi)` | 11.291 | 2,2582% |
| `Wind_Direction` | 11.197 | 2,2394% |

### Bước 2: Chọn thuộc tính và loại cột không dùng làm đầu vào

`Severity` được dùng làm biến mục tiêu. `ID` phục vụ đối chiếu bản ghi trong pipeline nhưng không được đưa vào ma trận đặc trưng. Danh sách `FEATURE_NAMES` trong notebook gồm 18 biến số và 23 biến danh mục. Các cột không có trong danh sách đầu vào gồm `Source`, `End_Time`, tọa độ kết thúc, `Distance(mi)`, `Description` và các trường định danh/địa chỉ còn lại như `Street`, `Zipcode`, `Country`, `Airport_Code`.

**Bảng 5.4. Quy tắc đầu vào được thể hiện trong code notebook.**

| Thuộc tính/nhóm | Xử lý trong pipeline | Căn cứ trong code |
|---|---|---|
| `Severity` | Dùng làm `y`; mã hóa 1–4 thành 0–3 khi train và đổi lại khi xuất | `TARGET_TO_CODE`, `CODE_TO_TARGET` |
| `ID` | Không nằm trong `FEATURE_NAMES`; được giữ trong thông tin split/prediction | Danh sách đặc trưng và output prediction |
| `Start_Time` | Chuyển thành năm, giờ, thứ, tháng và cờ cuối tuần | `make_safe_features` |
| `Weather_Timestamp` | Dùng tính độ lệch thời gian so với `Start_Time`, không dùng trực tiếp làm cột đầu vào | `weather_age_minutes` |
| Thời tiết | Giữ các giá trị thời tiết theo điều kiện tuổi quan sát tối đa 120 phút | `weather_ok` trong `make_safe_features` |
| `End_Time`, `End_Lat`, `End_Lng`, `Distance(mi)`, `Description` | Không nằm trong danh sách feature | `FEATURE_NAMES` |
| `Source`, `Street`, `Zipcode`, `Country`, `Airport_Code` | Không nằm trong danh sách feature | `FEATURE_NAMES` |

### Bước 3: Tạo đặc trưng thời gian và kiểm soát thời điểm quan sát thời tiết

Từ `Start_Time`, notebook tạo `start_year`, các thành phần sin/cos của giờ, thứ trong tuần và tháng, cùng `is_weekend`. Tuổi quan sát thời tiết được tính bằng `Start_Time - Weather_Timestamp`. Các trường thời tiết chỉ được giữ khi thời điểm quan sát không sau thời điểm bắt đầu và độ lệch không quá 120 phút. Những giá trị không đạt điều kiện được chuyển thành missing trước khi đi qua bộ xử lý.

**Bảng 5.5. Nhóm đặc trưng mô hình lấy từ 46 cột gốc.**

| Nhóm | Số đặc trưng | Ví dụ tên trong code |
|---|---:|---|
| Số | 18 | `start_lat`, `start_lng`, `start_year`, `hour_sin`, `weekday_cos`, `month_sin`, `weather_age_minutes`, `temperature_f`, `wind_chill_f` |
| Danh mục | 23 | `city`, `county`, `state`, `weather_condition`, các cờ hạ tầng và trường twilight |
| Tổng | 41 | `FEATURE_NAMES` |

### Bước 4: Xử lý giá trị thiếu và danh mục

Median cho đặc trưng số, vocabulary cho danh mục, scaler/encoder và class weights được fit từ train theo code. Với 18 cột số, pipeline tạo 18 giá trị đã điền median và 18 missing indicators. Với danh mục, code 0 dành cho category không có trong vocabulary hoặc hiếm/unseen; số category mỗi feature được giới hạn theo cấu hình notebook.

Pipeline XGBoost one-hot các mã danh mục rồi ghép vào ma trận sparse CSR. Hai mô hình neural nhận ma trận số và mã danh mục riêng. Do đó, cách mã hóa phù hợp với kiến trúc từng mô hình nhưng vẫn xuất phát từ cùng 41 feature đã khai báo.

## 5.3 Chuẩn bị dữ liệu để bắt đầu huấn luyện mô hình

### Bước 1: Chia train, validation và test

Bốn notebook dùng cùng checksum dữ liệu, seed 217, danh sách feature và mã nguồn chia tập. Code tạo nhóm gần đúng từ `Start_Time` cùng `Start_Lat`/`Start_Lng` làm tròn 5 chữ số, sau đó dùng `StratifiedGroupKFold` hai lượt: khoảng 20% cho test, khoảng 16% cho validation và phần còn lại cho train. Đây là nhóm gần đúng từ thời gian/tọa độ, không phải một mã sự kiện riêng do nhà cung cấp dữ liệu xác nhận.

**Bảng 5.6. Kích thước và phân bố Severity của các tập trong output FULL.**

| Tập | Số dòng | Severity 1 | Severity 2 | Severity 3 | Severity 4 |
|---|---:|---:|---:|---:|---:|
| Train | 319.993 | 2.726 | 254.727 | 54.196 | 8.344 |
| Validation | 80.045 | 674 | 63.768 | 13.524 | 2.079 |
| Test | 99.962 | 874 | 79.647 | 16.800 | 2.641 |

Tỷ lệ trong output là train 64,00%, validation 16,01% và test 19,99%. Log của notebook ghi 2.976 nhóm gần đúng lặp lại, trong đó 260 nhóm có nhiều hơn một nhãn. Notebook kiểm tra các nhóm không giao nhau giữa ba tập. Vì file xuất Kaggle của bốn run chưa có trong workspace, các ID split của bốn run không được so sánh độc lập tại đây; bằng chứng hiện có là checksum, seed, mã nguồn chia tập và số dòng/nhãn được in trong notebook.

### Bước 2: Tạo biểu diễn đầu vào và trọng số lớp

Nhãn Severity 1–4 được ánh xạ thành mã 0–3 cho các thư viện huấn luyện. Class weight được tính trên train theo công thức:

$$w_c=\frac{N_{\text{train}}}{4n_c}$$

XGBoost sử dụng sample weight cho train và validation. FT-Transformer và TabM dùng weighted Cross-Entropy. Các bộ tiền xử lý được fit trên train rồi mới áp dụng lên validation/test. Trong các code cell của bốn notebook không có bước SMOTE.

### Bước 3: Giao thức so sánh

Macro-F1 là metric chính. Validation được dùng để chọn điểm dừng/checkpoint; test chỉ dùng cho kết quả báo cáo cuối. Bốn notebook ghi cùng kích thước train/validation/test, nhưng môi trường thực thi của XGBoost và WCFR–XGBoost khác nhau về phiên bản thư viện và thiết bị. Vì vậy, các kết quả được so sánh như bốn lượt chạy đã thực hiện, không xem đây là phép đo tốc độ hoặc ablation kiểm soát hoàn toàn mọi biến số.

## 5.4 Ứng dụng mô hình thuật toán

### 5.4.1 Đánh giá mô hình

Notebook báo cáo Accuracy, Macro-F1, Weighted-F1, Balanced Accuracy, QWK, Precision/Recall/F1 theo Severity và confusion matrix theo thứ tự nhãn 1–4.

$$Precision_c=\frac{TP_c}{TP_c+FP_c},\quad Recall_c=\frac{TP_c}{TP_c+FN_c}$$

$$F1_c=\frac{2Precision_c Recall_c}{Precision_c+Recall_c},\quad MacroF1=\frac{1}{4}\sum_{c=1}^{4}F1_c$$

Macro-F1 lấy trung bình F1 của bốn lớp với trọng số bằng nhau. Weighted-F1 lấy trung bình theo support; Balanced Accuracy là trung bình recall của các lớp. QWK trong code dùng trọng số bậc hai cho các nhãn có thứ tự. `mlogloss` và weighted Cross-Entropy là loss trong huấn luyện/validation, không phải các metric test ở Bảng 5.25.

**Bảng 5.7. Nguồn của từng kết quả FULL được trình bày trong chương.**

| Mô hình | Notebook nguồn | Run ID | Output |
|---|---|---|---|
| XGBoost | `xgboost.ipynb` | `20261111T105341Z_xgboost_seed217` | FULL, success |
| WCFR–XGBoost | `wcfr-xgboost1.ipynb` | `20261111T053509Z_wcfr_xgboost_seed217` | FULL, success |
| FT-Transformer | `chapter5-ft-transformer-kaggle.ipynb` | `20261111T095148Z_ft_transformer_seed217` | FULL, success |
| TabM | `tabm-project.ipynb` | `20261111T103101Z_tabm_seed217` | FULL, success |

**Bảng 5.8. Phiên bản và thiết bị được ghi trong output của bốn run.**

| Mô hình | Python / NumPy / scikit-learn | Phiên bản thư viện mô hình | Train / inference |
|---|---|---|---|
| XGBoost | 3.12.13 / 2.0.2 / 1.6.1 | XGBoost 3.2.0 | CUDA / CPU |
| WCFR–XGBoost | 3.13.18 / 2.1.3 / 1.6.1 | XGBoost 3.4.1 | CPU / CPU |
| FT-Transformer | 3.13.18 / 2.1.3 / 1.6.1 | `rtdl_revisiting_models` 0.0.2 | CPU / CPU |
| TabM | 3.13.18 / 2.1.3 / 1.6.1 | `tabm` 0.0.3 | CPU / CPU |

Pandas trong bốn output là 2.3.3. Nhật ký notebook ghi 4 CPU cores cùng thiết bị train/inference như Bảng 5.8. Trong workspace hiện không có các gói output đã tải về chứa `environment.json` của đúng bốn run Kaggle này, nên không ghi tên GPU cụ thể.

### 5.4.2 XGBoost

#### 5.4.2.1 Cơ sở lý thuyết

XGBoost xây dựng mô hình cộng dồn các cây. Ở vòng (t), cây mới (f_t) được cộng vào dự đoán trước đó. Objective có loss dữ liệu và regularization cho cấu trúc cây [1]:

$$\mathcal{L}^{(t)}=\sum_i\ell(y_i,\hat{y}_i^{(t-1)}+f_t(x_i))+\Omega(f_t)$$

XGBoost dùng xấp xỉ Taylor bậc hai để đánh giá đóng góp của cây mới qua gradient và Hessian. Trong notebook, bộ phân loại đa lớp dùng `multi:softprob` để sinh bốn xác suất lớp. Class weights lấy từ train; weighted validation `mlogloss` được ghi theo vòng boosting.

#### 5.4.2.2 Xây dựng mô hình

Notebook dùng tối đa 250 cây, `max_depth=6`, `learning_rate=0.08`, `subsample=0.8`, `colsample_bytree=0.8`, `reg_lambda=2.0`, objective `multi:softprob`, `num_class=4` và early stopping 20 vòng. Input là ma trận sparse CSR sau khi mã hóa danh mục. Lượt Kaggle này train bằng CUDA, sau đó inference bằng CPU.

**Bảng 5.9. Một số mốc weighted validation mlogloss được in trong output XGBoost.**

| Iteration | 0 | 125 | 249 |
|---|---:|---:|---:|
| Weighted validation mlogloss | 1,33992 | 0,77657 | 0,75105 |

Log ghi `best iteration 249`, tức mô hình dùng đến vòng 250 theo cách đếm từ 1. Đây là số vòng tốt nhất trong giới hạn 250 cây của run này; không có bằng chứng early stopping đã dừng trước giới hạn.

#### 5.4.2.3 Kết quả

**Bảng 5.10. Metric test của XGBoost — FULL.**

| Metric | Giá trị |
|---|---:|
| Macro-F1 | 0,399768 |
| Accuracy | 0,602159 |
| Weighted-F1 | 0,667529 |
| Balanced Accuracy | 0,689440 |
| QWK | 0,236035 |
| Số dòng test | 99.962 |

**Bảng 5.11. Metric theo từng Severity của XGBoost — FULL.**

| Severity | Precision | Recall | F1 | Support |
|---|---:|---:|---:|---:|
| 1 | 0,114388 | 0,909611 | 0,203221 | 874 |
| 2 | 0,945548 | 0,585609 | 0,723272 | 79.647 |
| 3 | 0,408455 | 0,665417 | 0,506192 | 16.800 |
| 4 | 0,096660 | 0,597122 | 0,166385 | 2.641 |

#### 5.4.2.4 Biểu đồ kết quả mô hình XGBoost

![Confusion matrix XGBoost FULL](outputs/report_chapter5_kaggle/anh_goc_notebook/xgboost_cell17_confusion.png)

*Hình 5.2. Confusion matrix XGBoost trên test FULL. Ảnh trích từ output cell 17 của `xgboost.ipynb`, run `20261111T105341Z_xgboost_seed217`.*

Hàng Severity 2 trong hình cho thấy 46.642/79.647 trường hợp được dự đoán đúng; các trường hợp còn lại được chia sang ba nhãn dự đoán khác. Hình thể hiện số đếm trong confusion matrix, không phải số người bị thương/vong.

### 5.4.3 WCFR–XGBoost

#### 5.4.3.1 Cơ sở lý thuyết

WCFR là bước chọn đặc trưng; XGBoost là classifier phía sau. Công thức dưới đây là WCFR gốc của Zhou, Wang và Zhang, Eq. (13) [2]. Bài ứng dụng trên U.S. Accidents [3] được tham khảo về bối cảnh dữ liệu; công thức triển khai trong notebook không thay bằng công thức của bài ứng dụng.

$$J(f;S)=(1-\delta_1)\sum_{s\in S}I(f;Y\mid s)-(1-\delta_2)\sum_{s\in S}[I(f;s)-I(f;s\mid Y)]$$

Trong đó (f) là feature ứng viên, (Y) là Severity và (S) là tập feature đã chọn. Hai tổng thể hiện thành phần liên quan tới nhãn và thành phần dư thừa giữa các feature. Notebook khởi tạo bằng feature có MI với nhãn lớn nhất, sau đó chọn tham lam đến Top-10. MI/CMI được ước lượng từ tần suất của các biến rời rạc; biến số được chia tối đa 5 quantile bins.

#### 5.4.3.2 Xây dựng mô hình

Selector chỉ fit trên mẫu phân tầng tối đa 10.000 dòng lấy từ train, seed 217. Output ghi thực tế 10.000 dòng. Top-10 được cố định trong cấu hình run; notebook không báo cáo một phép chọn (k) qua nhiều giá trị validation. Classifier fit tiếp theo dùng toàn bộ 319.993 dòng train và cùng các hyperparameter XGBoost trong code. Lượt này chạy XGBoost 3.4.1 trên CPU.

**Bảng 5.12. Thứ tự feature được chọn trong output WCFR — FULL.**

| Thứ tự | Feature | Score in trong output |
|---:|---|---:|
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

Score đầu tiên là MI dùng khởi tạo; các score sau được in khi selector lần lượt thêm feature. Các giá trị này là score chọn feature, không phải phần trăm đóng góp.

**Bảng 5.13. Một số mốc weighted validation mlogloss được in trong output WCFR–XGBoost.**

| Iteration | 0 | 125 | 249 |
|---|---:|---:|---:|
| Weighted validation mlogloss | 1,36274 | 0,86070 | 0,83452 |

Run ghi `best iteration 249`, dùng 250 vòng trong giới hạn cấu hình. Thời gian selector và thời gian fit classifier được báo tách riêng ở Bảng 5.26.

#### 5.4.3.3 Kết quả

**Bảng 5.14. Metric test WCFR–XGBoost — FULL.**

| Metric | Giá trị |
|---|---:|
| Macro-F1 | 0,352404 |
| Accuracy | 0,530722 |
| Weighted-F1 | 0,605505 |
| Balanced Accuracy | 0,654106 |
| QWK | 0,197148 |
| Số dòng test | 99.962 |

**Bảng 5.15. Metric theo từng Severity của WCFR–XGBoost — FULL.**

| Severity | Precision | Recall | F1 | Support |
|---|---:|---:|---:|---:|
| 1 | 0,081539 | 0,897025 | 0,149490 | 874 |
| 2 | 0,936381 | 0,507088 | 0,657898 | 79.647 |
| 3 | 0,358618 | 0,612917 | 0,452486 | 16.800 |
| 4 | 0,085558 | 0,599394 | 0,149742 | 2.641 |

#### 5.4.3.4 Biểu đồ kết quả WCFR–XGBoost

![Confusion matrix WCFR-XGBoost FULL](outputs/report_chapter5_kaggle/anh_goc_notebook/wcfr_xgboost_cell18_confusion.png)

*Hình 5.3. Confusion matrix WCFR–XGBoost trên test FULL. Ảnh trích từ output cell 18 của `wcfr-xgboost1.ipynb`, run `20261111T053509Z_wcfr_xgboost_seed217`.*

Các con số trong bảng và hình là output của run này. Chênh lệch giữa run WCFR–XGBoost và run XGBoost được trình bày ở mục 5.4.6; do phiên bản XGBoost và thiết bị train khác nhau, không quy toàn bộ chênh lệch cho riêng bước chọn feature.

### 5.4.4 FT-Transformer

#### 5.4.4.1 Cơ sở lý thuyết

FT-Transformer là kiến trúc deep learning cho dữ liệu bảng; mỗi thuộc tính được biến thành token, các token đi qua Transformer blocks và token `[CLS]` được dùng cho prediction head [4]. Notebook sử dụng implementation `FTTransformer` từ package `rtdl_revisiting_models`.

Input của run gồm 36 giá trị số sau khi thêm missing indicators và 23 mã danh mục. Với `d_block=64`, output của prediction head có bốn logits tương ứng Severity code 0–3. Cross-Entropy nhận logits trực tiếp; softmax được dùng khi tạo xác suất dự đoán.

#### 5.4.4.2 Xây dựng mô hình

**Bảng 5.16. Cấu hình FT-Transformer trong run FULL.**

| Tham số | Giá trị trong code/output |
|---|---:|
| Package | `rtdl_revisiting_models` 0.0.2 |
| Transformer blocks | 2 |
| `d_block` | 64 |
| Attention heads | 4 |
| Attention dropout | 0,1 |
| FFN dropout | 0,1 |
| Residual dropout | 0 |
| Batch size | 512 |
| Optimizer | AdamW |
| Learning rate / weight decay | 0,0005 / 0,0001 |
| Thiết bị train | CPU |

Run huấn luyện trên 319.993 dòng train, 625 batch mỗi epoch. Tối đa 8 epoch và patience 3 được đặt trong config. Validation Macro-F1 dùng để chọn checkpoint tốt nhất; test được đánh giá sau khi checkpoint được khôi phục.

**Bảng 5.17. Tiến trình epoch FT-Transformer trích từ log in trong notebook.**

| Epoch | Weighted train CE | Validation Macro-F1 | Checkpoint |
|---:|---:|---:|---|
| 1 | 1,0091 | 0,3637 | — |
| 2 | 0,8597 | 0,3666 | — |
| 3 | 0,8245 | 0,4042 | Chọn |
| 4 | 0,8097 | 0,4025 | — |
| 5 | 0,7939 | 0,3736 | — |
| 6 | 0,7900 | 0,3857 | Dừng sau epoch 6 |

Output ghi checkpoint tốt nhất tại epoch 3, validation Macro-F1 0,4042; run kết thúc sau epoch 6. Weighted train CE tiếp tục giảm trong các epoch sau, còn validation Macro-F1 không tăng vượt mốc epoch 3.

#### 5.4.4.3 Kết quả

**Bảng 5.18. Metric test FT-Transformer — FULL.**

| Metric | Giá trị |
|---|---:|
| Macro-F1 | 0,405247 |
| Accuracy | 0,640593 |
| Weighted-F1 | 0,695937 |
| Balanced Accuracy | 0,662001 |
| QWK | 0,273033 |
| Số dòng test | 99.962 |

**Bảng 5.19. Metric theo từng Severity của FT-Transformer — FULL.**

| Severity | Precision | Recall | F1 | Support |
|---|---:|---:|---:|---:|
| 1 | 0,103479 | 0,918764 | 0,186009 | 874 |
| 2 | 0,922377 | 0,647947 | 0,761182 | 79.647 |
| 3 | 0,411314 | 0,619345 | 0,494335 | 16.800 |
| 4 | 0,111365 | 0,461946 | 0,179465 | 2.641 |

#### 5.4.4.4 Biểu đồ kết quả FT-Transformer

![Confusion matrix FT-Transformer FULL](outputs/report_chapter5_kaggle/anh_goc_notebook/ft_transformer_cell20_confusion.png)

*Hình 5.4. Confusion matrix FT-Transformer trên test FULL. Ảnh trích từ output cell 20 của `chapter5-ft-transformer-kaggle.ipynb`.*

![Learning curves FT-Transformer](outputs/report_chapter5_kaggle/anh_goc_notebook/ft_transformer_cell22_learning_curves.png)

*Hình 5.5. Weighted train CE và validation Macro-F1 FT-Transformer qua sáu epoch; ảnh trích từ output cell 22. Checkpoint test dùng epoch 3.*

### 5.4.5 TabM

#### 5.4.5.1 Cơ sở lý thuyết

TabM là phương pháp deep learning cho dữ liệu bảng với nhiều thành viên MLP song song, chia sẻ phần lớn tham số để tạo ensemble hiệu quả tham số [5]. Notebook gọi package `tabm` và variant `arch_type="tabm"`; không thay mô hình bằng MLP thông thường.

Với `K=8`, forward trả logits có shape `B × 8 × 4`. Khi huấn luyện, Cross-Entropy có trọng số được tính riêng cho từng member rồi lấy trung bình. Khi inference, notebook softmax từng member rồi trung bình xác suất:

$$\mathcal{L}_{TabM}=\frac{1}{8}\sum_{j=1}^{8}CE_w(z_j,y)$$

$$p(y=c\mid x)=\frac{1}{8}\sum_{j=1}^{8}softmax(z_j)_c$$

#### 5.4.5.2 Xây dựng mô hình

**Bảng 5.20. Cấu hình TabM trong run FULL.**

| Tham số | Giá trị trong code/output |
|---|---:|
| Package / variant | `tabm` 0.0.3 / `arch_type="tabm"` |
| Số member (K) | 8 |
| Blocks | 2 |
| `d_block` | 128 |
| Dropout | 0,1 |
| Batch size | 512 |
| Optimizer | AdamW |
| Learning rate / weight decay | 0,0005 / 0,0001 |
| Số epoch tối đa | 8 |
| Thiết bị train | CPU |

**Bảng 5.21. Tiến trình epoch TabM trích từ log in trong notebook.**

| Epoch | Weighted train CE | Validation Macro-F1 | Checkpoint |
|---:|---:|---:|---|
| 1 | 1,0592 | 0,3132 | — |
| 2 | 0,9212 | 0,3277 | — |
| 3 | 0,8809 | 0,3538 | — |
| 4 | 0,8570 | 0,3587 | — |
| 5 | 0,8401 | 0,3567 | — |
| 6 | 0,8261 | 0,3633 | — |
| 7 | 0,8148 | 0,3722 | — |
| 8 | 0,8045 | 0,3729 | Chọn |

Output ghi validation Macro-F1 cao nhất tại epoch 8 với giá trị 0,3729; run chạm giới hạn 8 epoch của cấu hình.

#### 5.4.5.3 Kết quả

**Bảng 5.22. Metric test TabM — FULL.**

| Metric | Giá trị |
|---|---:|
| Macro-F1 | 0,374560 |
| Accuracy | 0,556942 |
| Weighted-F1 | 0,626890 |
| Balanced Accuracy | 0,676512 |
| QWK | 0,214043 |
| Số dòng test | 99.962 |

**Bảng 5.23. Metric theo từng Severity của TabM — FULL.**

| Severity | Precision | Recall | F1 | Support |
|---|---:|---:|---:|---:|
| 1 | 0,102264 | 0,899314 | 0,183645 | 874 |
| 2 | 0,945661 | 0,528997 | 0,678465 | 79.647 |
| 3 | 0,375536 | 0,662440 | 0,479337 | 16.800 |
| 4 | 0,089844 | 0,615297 | 0,156793 | 2.641 |

#### 5.4.5.4 Biểu đồ kết quả TabM

![Confusion matrix TabM FULL](outputs/report_chapter5_kaggle/anh_goc_notebook/tabm_cell20_confusion.png)

*Hình 5.6. Confusion matrix TabM trên test FULL. Ảnh trích từ output cell 20 của `tabm-project.ipynb`.*

![Learning curves TabM](outputs/report_chapter5_kaggle/anh_goc_notebook/tabm_cell22_learning_curves.png)

*Hình 5.7. Weighted train CE và validation Macro-F1 TabM qua tám epoch; ảnh trích từ output cell 22. Checkpoint được chọn tại epoch 8.*

### 5.4.6 So sánh kết quả của các mô hình

Bảng 5.24 tổng hợp các metric test được in trong bốn notebook. Số được giữ sáu chữ số như output. Test có cùng số lượng mẫu và cùng phân bố nhãn được in ở Bảng 5.6.

**Bảng 5.24. So sánh metric test của bốn mô hình — FULL.**

| Mô hình | Macro-F1 | Accuracy | Weighted-F1 | Balanced Accuracy | QWK |
|---|---:|---:|---:|---:|---:|
| FT-Transformer | 0,405247 | 0,640593 | 0,695937 | 0,662001 | 0,273033 |
| XGBoost | 0,399768 | 0,602159 | 0,667529 | 0,689440 | 0,236035 |
| TabM | 0,374560 | 0,556942 | 0,626890 | 0,676512 | 0,214043 |
| WCFR–XGBoost | 0,352404 | 0,530722 | 0,605505 | 0,654106 | 0,197148 |

![So sánh Macro-F1 và Accuracy](outputs/report_chapter5_kaggle/comparison_full.png)

*Hình 5.8. So sánh Macro-F1 và Accuracy. Hình được tổng hợp từ các bảng metric trong bốn notebook, không phải output của một cell so sánh chung.*

![F1 theo từng Severity](outputs/report_chapter5_kaggle/class_f1_full.png)

*Hình 5.9. F1 theo từng Severity, tổng hợp từ classification report của bốn notebook. Support theo lớp là 874, 79.647, 16.800 và 2.641.*

FT-Transformer có Macro-F1 cao nhất trong bốn output; XGBoost có Balanced Accuracy cao nhất. Theo bảng F1 từng lớp, XGBoost có F1 cao nhất ở Severity 1 và 3; FT-Transformer có F1 cao nhất ở Severity 2 và 4. Đây là thứ hạng trong bốn run đang xét, không phải kết luận rằng một thuật toán luôn tốt hơn trên các dữ liệu hoặc split khác.

**Bảng 5.25. Thời gian các giai đoạn được ghi trong output, đơn vị giây.**

| Mô hình | Tiền xử lý | Chọn feature | Huấn luyện | Inference |
|---|---:|---:|---:|---:|
| XGBoost | 2,984535 | 0 | 6,640787 | 1,212256 |
| WCFR–XGBoost | 3,560003 | 135,445125 | 105,881401 | 1,348256 |
| FT-Transformer | 2,436904 | 0 | 1.643,848974 | 29,823995 |
| TabM | 2,409012 | 0 | 265,376354 | 2,218590 |

XGBoost được train trên CUDA, còn WCFR–XGBoost, FT-Transformer và TabM được train trên CPU; hai run boosting còn dùng hai phiên bản XGBoost khác nhau. Bảng thời gian mô tả các giá trị được ghi trong từng lượt chạy, không phải benchmark tốc độ thuần túy giữa các thuật toán.

**Bảng 5.26. Một số checkpoint validation mlogloss được in trong hai run boosting.**

| Iteration | XGBoost | WCFR–XGBoost |
|---:|---:|---:|
| 0 | 1,33992 | 1,36274 |
| 25 | 0,92648 | 0,98378 |
| 50 | 0,83911 | 0,91219 |
| 75 | 0,80594 | 0,88412 |
| 100 | 0,78865 | 0,86975 |
| 125 | 0,77657 | 0,86070 |
| 150 | 0,76888 | 0,85181 |
| 175 | 0,76317 | 0,84616 |
| 200 | 0,75834 | 0,84148 |
| 225 | 0,75374 | 0,83805 |
| 249 | 0,75105 | 0,83452 |

Các điểm trong Bảng 5.26 là những checkpoint được in ra trong log, không phải toàn bộ 250 giá trị validation. Biểu đồ ở Hình 5.10 chỉ nối các điểm log này.

![Validation mlogloss hai run boosting](outputs/report_chapter5_kaggle/validation_boosting_full.png)

*Hình 5.10. Weighted validation mlogloss tại các checkpoint được in trong log của hai run boosting; không biểu diễn đủ mọi vòng.*

### 5.4.7 Đánh giá kết quả mô hình

1. **FT-Transformer dẫn đầu về Macro-F1 trong bốn output.** Macro-F1 là 0,405247, cao hơn XGBoost 0,005479. Chênh lệch được tính từ hai giá trị output. Bốn notebook chỉ cung cấp một run cho mỗi phương pháp trong bảng này, nên chưa có kết quả nhiều seed để đánh giá độ ổn định của thứ hạng.

2. **Metric xếp hạng khác nhau theo cách tính.** FT-Transformer có Accuracy, Weighted-F1 và QWK cao nhất trong bảng; XGBoost có Balanced Accuracy cao nhất. Bảng theo Severity cho thấy F1 tốt nhất không thuộc cùng một mô hình ở cả bốn lớp.

3. **WCFR–XGBoost có Macro-F1 thấp hơn XGBoost trong hai run đang đối chiếu.** Chênh lệch quan sát được là 0,047364. Tuy nhiên, run XGBoost dùng phiên bản 3.2.0 và train CUDA; run WCFR–XGBoost dùng phiên bản 3.4.1 và train CPU. Vì vậy, output hiện tại chưa tách riêng được ảnh hưởng của WCFR khỏi khác biệt môi trường và phiên bản classifier.

4. **Kết quả theo lớp cần được trình bày cùng support.** Test có 79.647 mẫu Severity 2 nhưng 874 mẫu Severity 1 và 2.641 mẫu Severity 4. Các bảng class-level và confusion matrix cho thấy sự khác nhau về precision, recall và F1 giữa các lớp; không nên dùng Accuracy đơn lẻ để mô tả kết quả.

5. **Giới hạn phạm vi.** Kết quả dựa trên file 500.000 dòng, một quy trình chia tập nhóm gần đúng và seed 217; đây không phải temporal holdout. Bốn notebook output không kèm trong workspace các file ZIP tương ứng chứa `split_ids.csv`/`predictions.csv` của đúng bốn run trên, nên chưa đối chiếu độc lập từng ID test và xác suất dự đoán. Các run local trong `outputs/` là những lượt chạy riêng, gồm một số run FULL lỗi, một run TabM FULL thành công và các run DEMO; chúng không được dùng trong các bảng kết quả Kaggle FULL 5.10–5.26.

### Kết luận chương

Bốn notebook Kaggle đã ghi nhận trạng thái `success` ở chế độ FULL và chấm trên 99.962 mẫu test. Trong các output hiện có, FT-Transformer đạt Macro-F1 0,405247; tiếp theo là XGBoost 0,399768, TabM 0,374560 và WCFR–XGBoost 0,352404. XGBoost có Balanced Accuracy cao nhất, còn F1 theo từng lớp thay đổi giữa các mô hình. Do khác biệt phiên bản/thiết bị giữa một số run và chưa có phép lặp nhiều seed, kết luận của chương chỉ áp dụng cho bốn output Kaggle được dẫn trong bảng nguồn.

## Tài liệu tham khảo

[1] T. Chen và C. Guestrin, “XGBoost: A Scalable Tree Boosting System,” *Proceedings of the 22nd ACM SIGKDD International Conference on Knowledge Discovery and Data Mining*, 2016. DOI: [10.1145/2939672.2939785](https://doi.org/10.1145/2939672.2939785).

[2] H. Zhou, X. Wang và Y. Zhang, “Feature selection based on weighted conditional mutual information,” *Applied Computing and Informatics*, 20(1/2), tr. 55–68. DOI: [10.1016/j.aci.2019.12.003](https://doi.org/10.1016/j.aci.2019.12.003).

[3] Y. A. Alobidan và cộng sự, “Feature Selection for Accident Severity Modeling: A WCFR-Based Analysis on the U.S. Accidents Dataset,” *Electronics*, 15(6), 1308, 2026. DOI: [10.3390/electronics15061308](https://doi.org/10.3390/electronics15061308).

[4] Y. Gorishniy và cộng sự, “Revisiting Deep Learning Models for Tabular Data,” *Advances in Neural Information Processing Systems*, 2021. [Paper](https://arxiv.org/abs/2106.11959), [repository](https://github.com/yandex-research/rtdl-revisiting-models).

[5] Y. Gorishniy và cộng sự, “TabM: Advancing Tabular Deep Learning With Parameter-Efficient Ensembling,” *International Conference on Learning Representations*, 2025. [Paper](https://arxiv.org/abs/2410.24210), [repository](https://github.com/yandex-research/tabm).

[6] “Accidents in US,” Kaggle dataset, file `Accidents_500.csv`. [Dataset](https://www.kaggle.com/datasets/dybuao/accidents-in-us?select=Accidents_500.csv).

## Phụ lục 5A. Ghi chú vị trí chụp màn hình code

Các ghi chú dưới đây để nhóm chụp ảnh minh chứng từ đúng bốn notebook trong `DataMining/Output`. Số cell được tính từ đầu notebook, gồm cả Markdown cell; `In[n]` là execution count hiển thị trong output Kaggle. Số dòng tính bên trong code cell, bắt đầu từ dòng 1. Khi chụp, nên để thấy tên notebook, đoạn code được nêu và phần output liên quan. Các biểu đồ kết quả đã được chèn ở mục 5.4 được trích từ output của notebook.

| Nội dung cần chụp | Notebook và cell | Dòng code trong cell | Phần cần thấy trong ảnh |
|---|---|---|---|
| Cấu hình chế độ FULL, seed và model chạy | Từng notebook model: `xgboost.ipynb`, `wcfr-xgboost1.ipynb`, `chapter5-ft-transformer-kaggle.ipynb`, `tabm-project.ipynb`; cell 5 (`CONFIG`) | 1–24 | `MODE`, `SEED`, `RUN_MODELS` và các tham số tương ứng model trong notebook đó. |
| Đọc và kiểm tra CSV, phân bố nhãn | `xgboost.ipynb`; cell 7 (`In[2]`, bắt đầu `def find_data_file`) | 27–50 | Đường dẫn/checksum, shape, số nhãn Severity, số dòng trùng; có thể kéo xuống để thấy bảng schema ngay dưới cell. |
| Khai báo feature, mapping nhãn và kiểm soát leakage | `xgboost.ipynb`; cell 9 (`In[3]`, bắt đầu `NUMERIC_FEATURES`) | 1–16 và 54–99 | Danh sách feature, mapping Severity 1–4 ↔ code 0–3, tạo feature an toàn và assert loại `Severity`, `ID`, `End_Time`, `Description` khỏi X. Chụp hai vùng riêng nếu không vừa một ảnh. |
| Chia train/validation/test theo nhóm | `xgboost.ipynb`; cell 11 (`In[4]`, bắt đầu `def event_groups`) | 18–50 | Hai vòng `StratifiedGroupKFold`, kiểm tra nhóm không giao nhau, lưu `split_ids.csv`; output cell có số dòng và phân bố lớp của ba tập. |
| Tiền xử lý và trọng số lớp cho XGBoost | `xgboost.ipynb`; cell 13 (`In[5]`, bắt đầu `preprocessing_start`) | 6–56 | Fit median/vocabulary/encoder trên train, tạo CSR và tính class weight; output có kích thước ma trận và trọng số lớp. |
| Hàm đánh giá dùng chung | `xgboost.ipynb`; cell 15 (`In[6]`, bắt đầu `METRIC_COLS`) | 16–52 | Cách tính Macro-F1, Accuracy, Weighted-F1, Balanced Accuracy, QWK, metric theo lớp và confusion matrix. |
| Huấn luyện và kết quả XGBoost | `xgboost.ipynb`; cell 17 (`In[7]`, bắt đầu `def run_xgb`) | 11–35 và 42–65 | Tham số classifier, `model.fit`, validation curve và best iteration; output cùng cell có log train, đường validation và confusion matrix. Chụp code và output thành hai ảnh nếu cần. |
| WCFR discretization và chọn Top-k | `wcfr-xgboost1.ipynb`; cell 18 (`In[18]`, bắt đầu `def entropy_codes`) | 10–50 | Rời rạc hóa biến, MI/CMI và tiêu chí WCFR Eq. (13); output cùng cell có thứ hạng feature. |
| Fit WCFR trên train rồi đưa subset vào XGBoost | `wcfr-xgboost1.ipynb`; cell 17 (`In[17]`, `def run_xgb`) và cell 18 (`In[18]`) | cell 17: 11–35; cell 18: 59–86 | Cấu hình/fit classifier và đoạn lấy mẫu train, chọn feature, gọi XGBoost trên subset; chụp hai vùng riêng. Output ranking, log train và confusion matrix ở cell 18; bảng metric cuối ở cell 20 (`In[19]`). |
| Cấu hình và train FT-Transformer | `chapter5-ft-transformer-kaggle.ipynb`; cell 20 (`In[10]`) và cell 18 (`In[9]`) | cell 20: 1–16; cell 18: 14–76 | Kiến trúc FT-Transformer và vòng train, weighted Cross-Entropy, validation Macro-F1, early stopping/checkpoint. Output cell 20 có log train và confusion matrix; cell 22 (`In[11]`) có bảng metric và learning curves. |
| Cấu hình và train TabM | `tabm-project.ipynb`; cell 20 (`In[8]`) và cell 18 (`In[7]`) | cell 20: 1–16; cell 18: 9–12, 39–47 và 64–76 | Variant `tabm`, K=8, shape logits, loss trung bình theo member và checkpoint. Output cell 20 có log train/confusion matrix; cell 22 (`In[9]`) có bảng metric và learning curves. Chụp các vùng code riêng. |
| Bảng kết quả cuối của từng model để đối chiếu | `xgboost.ipynb` cell 19 (`In[8]`); `wcfr-xgboost1.ipynb` cell 20 (`In[19]`); `chapter5-ft-transformer-kaggle.ipynb` cell 22 (`In[11]`); `tabm-project.ipynb` cell 22 (`In[9]`) | Không cần chụp thêm code; chụp phần output của các cell này | Bảng metric tổng thể và bảng precision/recall/F1 theo Severity. Biểu đồ so sánh 4 model trong chương được tổng hợp từ các output này. |
