# Kết quả phân tích dữ liệu — Chương 5

Bài toán phân loại mức ảnh hưởng giao thông `Severity` 1–4 sử dụng bốn mô hình XGBoost, WCFR–XGBoost, FT-Transformer và TabM trên dữ liệu `Accidents_500.csv`. Các chỉ số dưới đây được trích từ output notebook trên tập test; **Macro-F1** là độ đo chính.

| Mô hình | Macro-F1 ban đầu | Macro-F1 sau fine-tune | Thay đổi |
|---|---:|---:|---:|
| XGBoost | 0,3998 | 0,5048 | +0,1050 |
| WCFR–XGBoost | 0,3524 | 0,5062 | +0,1538 |
| FT-Transformer | 0,4052 | 0,3707 | −0,0346 |
| TabM | 0,3746 | 0,3829 | +0,0084 |

Các thí nghiệm có ngân sách và cấu hình khác nhau; riêng WCFR còn thay đổi công thức triển khai, số đặc trưng và số dòng dùng để chọn đặc trưng. Trong phép đối chiếu cùng notebook, WCFR K=37 đạt Macro-F1 0,5062 và XGBoost full-feature đạt 0,5060; chênh lệch rất nhỏ và chưa chứng minh một phương pháp vượt trội ổn định.

**[Mở file báo cáo Chương 5](BAO_CAO_CHUONG_5.md)** · [Notebook đã chạy](Output/) · [Notebook fine-tune và output](FineTuneModel/)

---

# CHƯƠNG 5. KHAI PHÁ DỮ LIỆU VÀ DỰ ĐOÁN MỨC ĐỘ ẢNH HƯỞNG CỦA TAI NẠN GIAO THÔNG

## 5.1. Giới thiệu bài toán và phương pháp

### 5.1.1. Bài toán khai phá dữ liệu

Các nội dung trước tập trung tổ chức và phân tích dữ liệu tai nạn theo nhiều chiều. Trên cơ sở dữ liệu tai nạn dạng bảng, chương này thực hiện bài toán phân loại có giám sát: dự đoán nhãn `Severity` của một bản ghi dựa trên thông tin về thời gian, vị trí, thời tiết và đặc điểm hạ tầng giao thông.

Đầu vào là các thuộc tính được lựa chọn và tạo ra từ file `Accidents_500.csv`; đầu ra là một trong bốn nhãn Severity từ 1 đến 4. Trong phạm vi thực nghiệm, Severity được hiểu là mức độ ảnh hưởng của sự cố đối với giao thông, không phải số người bị thương hay tử vong. Một mô hình có thể xuất xác suất cho cả bốn lớp; nhãn dự đoán là lớp có xác suất lớn nhất.

Thực nghiệm sử dụng bốn hướng tiếp cận: XGBoost, WCFR–XGBoost, FT-Transformer và TabM. Việc lựa chọn các phương pháp này nhằm so sánh mô hình cây tăng cường, tác động của lựa chọn đặc trưng và hai kiến trúc học sâu dành cho dữ liệu bảng. Các cấu hình và kết quả dưới đây thuộc những lần chạy đã lưu, không phải kết quả tái lập benchmark trong paper.

### 5.1.2. Giới thiệu bốn phương pháp

| Phương pháp | Cơ chế chính | Lý do lựa chọn |
|---|---|---|
| XGBoost | Kết hợp nhiều cây quyết định theo cơ chế gradient boosting để cải thiện dự đoán. | Tạo mô hình cơ sở cho bài toán phân loại dữ liệu bảng, làm mốc đối chiếu với các phương pháp còn lại. |
| WCFR–XGBoost | WCFR xếp hạng và chọn đặc trưng; XGBoost được huấn luyện trên tập đặc trưng đã chọn. | Khảo sát liệu việc giảm đặc trưng dựa trên thông tin tương hỗ có giúp dự đoán tốt hơn hoặc giảm công việc huấn luyện hay không. WCFR là bước chọn đặc trưng, không phải bộ phân loại độc lập. |
| FT-Transformer | Biểu diễn các đặc trưng thành token và dùng self-attention để học tương tác giữa chúng. | Khảo sát một kiến trúc Transformer được thiết kế cho dữ liệu bảng có đặc trưng số và phân loại. |
| TabM | Tạo nhiều thành viên dự đoán song song với phần lớn tham số được chia sẻ; kết hợp kết quả các thành viên. | Khảo sát một cách tiếp cận ensemble bằng mạng nơ-ron cho dữ liệu bảng với cấu trúc chia sẻ tham số. |

Không giả định phương pháp mới hơn hoặc pipeline nhiều bước hơn sẽ đạt kết quả cao hơn. Chất lượng được đánh giá từ các output thực tế, trên những điều kiện chạy và độ đo được công bố.

## 5.2. Dữ liệu và chuẩn bị thực nghiệm

### 5.2.1. Khảo sát dữ liệu đầu vào

File `Accidents_500.csv` trong các lần chạy ghi nhận **500.000 dòng và 46 cột**. Kết quả khảo sát cho thấy không có bản ghi trùng hoàn toàn và không có ID trùng. `Start_Time` trải từ ngày 14/01/2016 đến ngày 31/03/2023. Các thống kê này mô tả file được dùng trong notebook, không mặc định đại diện cho toàn bộ dữ liệu tai nạn tại Hoa Kỳ.

| Severity | Số bản ghi | Tỷ lệ |
|---|---:|---:|
| 1 | 4.274 | 0,85% |
| 2 | 398.142 | 79,63% |
| 3 | 84.520 | 16,90% |
| 4 | 13.064 | 2,61% |
| **Tổng** | **500.000** | **100%** |

Severity 2 chiếm tỷ trọng lớn, trong khi Severity 1 và 4 có ít mẫu hơn. Do đó, một độ chính xác tổng thể cao chưa đủ để phản ánh chất lượng dự đoán trên các lớp thiểu số. Một số thuộc tính có giá trị thiếu, chẳng hạn `Precipitation(in)` và `Wind_Chill(F)`; bước tiền xử lý cần xử lý các giá trị này trước khi huấn luyện.

![Hình 5.1. Phân bố Severity trong file dữ liệu. Nguồn: output notebook XGBoost gốc.](Snapshots_Notebook/01_phan_bo_severity.png)

*Hình 5.1. Phân bố Severity trong file dữ liệu. Nguồn: output notebook XGBoost gốc.*

### 5.2.2. Lựa chọn và tạo đặc trưng

Thời điểm dự đoán được đặt gần thời điểm bắt đầu sự cố. Các notebook tạo tập 41 đặc trưng đầu vào, gồm 18 đặc trưng số và 23 đặc trưng phân loại. Các nhóm thông tin chính gồm:

- Vị trí bắt đầu và địa danh như tọa độ, thành phố, quận và tiểu bang.
- Thời gian bắt đầu, bao gồm năm và các biểu diễn chu kỳ của giờ, ngày trong tuần, tháng.
- Thời tiết, hướng gió và tình trạng ngày/đêm.
- Các thuộc tính hạ tầng như giao lộ, đường sắt và đèn tín hiệu.

Các cột như `End_Time`, `End_Lat`, `End_Lng`, `Distance(mi)` và `Description` không được đưa trực tiếp vào tập đặc trưng dự đoán vì có nguy cơ chứa thông tin sau thời điểm bắt đầu sự cố hoặc thông tin hậu nghiệm. ID dùng để nhận diện bản ghi, không dùng như đặc trưng dự đoán. Thời điểm quan sát thời tiết được kiểm tra để loại thông tin có timestamp sau thời điểm tai nạn hoặc cũ hơn giới hạn 120 phút theo cấu hình.

Các số liệu và lựa chọn này phản ánh cách triển khai của notebook. Trong môi trường ứng dụng thực tế vẫn cần xác minh thời điểm sẵn có của từng trường; việc lọc ở notebook chưa chứng minh mọi thuộc tính đều sẵn có tức thời khi tai nạn xảy ra.

### 5.2.3. Chia tập dữ liệu và tiền xử lý

Các lần chạy gốc ở chế độ `FULL`, seed 217, sử dụng dữ liệu từ toàn bộ file hợp lệ; **FULL không có nghĩa tất cả 500.000 dòng đều được dùng để huấn luyện**. Chia dữ liệu bằng `StratifiedGroupKFold`, với nhóm sự kiện gần đúng dựa trên thời gian bắt đầu và tọa độ làm tròn. Cách nhóm này giúp hạn chế đưa những bản ghi có cùng chữ ký sự kiện vào các tập khác nhau, nhưng không bảo đảm xác định chính xác mọi sự kiện thực tế.

| Tập trong các notebook gốc | Số dòng | Tỷ lệ xấp xỉ |
|---|---:|---:|
| Huấn luyện | 319.993 | 64% |
| Xác thực | 80.045 | 16% |
| Kiểm tra | 99.962 | 20% |

Trong các notebook fine-tune, khoảng 20% dữ liệu được giữ làm test; phần còn lại gồm 400.038 dòng development dùng cho kiểm định chéo 5 fold. Các bộ tiền xử lý, trọng số lớp và bước chọn đặc trưng được học lại từ phần training tương ứng; tập validation trong mỗi fold dùng để đánh giá cấu hình. Sau khi chọn cấu hình, mô hình cuối được huấn luyện lại trên development trước khi đánh giá test. Các output báo cùng kích thước và phân bố nhãn test; cần đối chiếu `split_ids` hoặc ID dự đoán để xác minh từng bản ghi test hoàn toàn trùng nhau giữa mọi notebook.

Đặc trưng số được điền giá trị thiếu theo trung vị và bổ sung cờ thiếu; đặc trưng phân loại được mã hóa theo tập huấn luyện. XGBoost sử dụng one-hot cho đặc trưng phân loại; FT-Transformer và TabM dùng mã phân loại cho đầu vào mạng. Các bước này được fit trên tập train hoặc training fold, không fit bằng test. Các mô hình sử dụng trọng số lớp tính từ dữ liệu huấn luyện để giảm ảnh hưởng của mất cân bằng lớp.

### 5.2.4. Độ đo đánh giá

Độ đo chính là **Macro-F1**, trung bình F1 của bốn lớp, trong đó mỗi lớp được tính ngang nhau. Các độ đo bổ sung gồm Accuracy, Weighted-F1, Balanced Accuracy và Quadratic Weighted Kappa (QWK). Ngoài bảng tổng hợp, precision, recall, F1 theo từng Severity và ma trận nhầm lẫn được dùng để xem mô hình dự đoán sai ở đâu.

Precision phản ánh mức chính xác trong các dự đoán thuộc một lớp; recall phản ánh tỷ lệ bản ghi thực tế của lớp được nhận diện. Balanced Accuracy là trung bình recall theo lớp. QWK có tính đến thứ tự nhãn và mức chênh lệch giữa nhãn dự đoán với nhãn thực tế; nó không đo thiệt hại hay thương vong.

## 5.3. Triển khai và kết quả từng phương pháp

### 5.3.1. XGBoost

![Pipeline XGBoost](Pipeline/Pipeline_XGBoost.png)

*Sơ đồ pipeline XGBoost theo cấu hình ban đầu và kết quả test đã lưu.*

#### 5.3.1.1. Cách triển khai ban đầu

XGBoost xây dựng các cây liên tiếp, mỗi cây góp phần điều chỉnh dự đoán của tổ hợp trước đó. Notebook sử dụng bài toán đa lớp `multi:softprob`, trả về xác suất bốn lớp. Dữ liệu đã mã hóa được đưa vào mô hình cùng trọng số mẫu tương ứng với lớp; validation theo dõi `mlogloss` để dừng sớm.

Cấu hình gốc giới hạn tối đa 250 cây, `max_depth=6`, learning rate 0,08, `subsample=0,8`, `colsample_bytree=0,8` và `reg_lambda=2`; dừng sớm có patience 20 vòng. Kết quả trên test đạt Macro-F1 **0,3998**, Accuracy **0,6022** và Balanced Accuracy **0,6894**.

![Hình 5.2. Ma trận nhầm lẫn XGBoost gốc trên tập test. Hàng là lớp thực tế, cột là lớp dự đoán.](Snapshots_Notebook/02_xgboost_goc_confusion.png)

*Hình 5.2. Ma trận nhầm lẫn XGBoost gốc trên tập test. Hàng là lớp thực tế, cột là lớp dự đoán.*

#### 5.3.1.2. Fine-tune

Notebook fine-tune lấy mẫu 20 tổ hợp siêu tham số và đánh giá mỗi tổ hợp bằng kiểm định chéo 5 fold theo nhóm trên development. Các tham số được khảo sát gồm độ sâu cây, learning rate, mức lấy mẫu hàng/cột, `min_child_weight`, `gamma`, các hệ số regularization và `max_bin`. Mỗi lượt giới hạn 1.500 vòng boosting và áp dụng early stopping theo cấu hình notebook. Cấu hình được chọn theo Macro-F1 validation trung bình, không dựa trên test.

Trial 5 được chọn với Macro-F1 CV **0,5073 ± 0,0037**. Các thông số chính gồm `max_depth=8`, `min_child_weight=5`, learning rate 0,08718, `subsample=0,85`, `colsample_bytree=0,75`, `gamma=0,15`, `reg_alpha=0,5` và `reg_lambda≈12,5312`. Số vòng cuối sử dụng trung vị từ các fold là 1.494. Sau khi huấn luyện lại, Macro-F1 test đạt **0,5048**, tăng khoảng **0,1050 điểm** so với bản gốc; Accuracy tăng từ 0,6022 lên 0,7324. Balanced Accuracy giảm từ 0,6894 xuống 0,6701, cho thấy mức cải thiện phụ thuộc vào độ đo.

Nguồn: [output XGBoost gốc](Output/xgboost.ipynb) và [output fine-tune XGBoost](FineTuneModel/Output/Chapter5_xgboost-finetune-final.ipynb).

![Hình 5.3. Ma trận nhầm lẫn XGBoost sau fine-tune trên tập test.](Snapshots_Notebook/03_xgboost_finetune_confusion.png)

*Hình 5.3. Ma trận nhầm lẫn XGBoost sau fine-tune trên tập test.*

### 5.3.2. WCFR–XGBoost

![Pipeline WCFR–XGBoost](Pipeline/Pipeline_WCFR_XGBoost.png)

*Sơ đồ pipeline WCFR–XGBoost theo cấu hình ban đầu K=10.*

#### 5.3.2.1. Cách triển khai ban đầu

WCFR đánh giá mức liên quan và dư thừa giữa các đặc trưng dựa trên thông tin tương hỗ và thông tin tương hỗ có điều kiện. Các đặc trưng được xếp hạng theo cách chọn lần lượt; XGBoost sau đó huấn luyện trên tập đặc trưng được giữ lại.

Trong output gốc, WCFR chọn **10 đặc trưng** và được fit trên mẫu **10.000 dòng** lấy từ train; sau đó XGBoost huấn luyện trên 319.993 dòng train. Mười đặc trưng được chọn theo thứ tự gồm `start_year`, `state`, `wind_direction`, `county`, `weather_condition`, `city`, `month_cos`, `hour_sin`, `wind_chill_f` và `pressure_in`. Cấu hình XGBoost giới hạn 250 cây như nhánh gốc. Kết quả test đạt Macro-F1 **0,3524** và Accuracy **0,5307**.

Notebook gốc dùng công thức WCFR gốc theo ghi chú trong output. Thí nghiệm CV/fine-tune sau dùng công thức ứng dụng theo notebook; vì vậy không nên diễn giải sự thay đổi kết quả chỉ do K hoặc kích thước mẫu selector.

![Hình 5.4. Ma trận nhầm lẫn WCFR–XGBoost gốc K=10 trên tập test.](Snapshots_Notebook/04_wcfr_goc_confusion.png)

*Hình 5.4. Ma trận nhầm lẫn WCFR–XGBoost gốc K=10 trên tập test.*

#### 5.3.2.2. Tìm K và fine-tune

Thí nghiệm [quét K](Output/1-39-wcfr-xgboost.ipynb) đánh giá các giá trị **K từ 1 đến 39** bằng 5-fold CV trên development; K là số đặc trưng gốc giữ lại, không phải số cột sau one-hot. Dù ban đầu có 41 đặc trưng, số đặc trưng biến thiên khả dụng đã giới hạn miền K trong lần chạy này. **K=37** có Macro-F1 CV cao nhất trong các giá trị được thử, đạt **0,4268 ± 0,0017**. Không thể kết luận K=37 là tối ưu trên mọi giá trị hoặc mọi cách chia dữ liệu.

![Hình 5.5. Macro-F1 validation trung bình theo K trong thí nghiệm chọn K bằng 5-fold CV; thanh sai số thể hiện độ lệch chuẩn giữa các fold.](Snapshots_Notebook/05_wcfr_chon_k_cv.png)

*Hình 5.5. Macro-F1 validation trung bình theo K trong thí nghiệm chọn K bằng 5-fold CV; thanh sai số thể hiện độ lệch chuẩn giữa các fold.*

Với K=37 đã chốt từ bước trên, notebook fine-tune đánh giá 20 tổ hợp cấu hình XGBoost bằng 5 fold cho cả hai nhánh WCFR và full-feature. Bộ chọn được fit lại trong từng training fold; tại lần huấn luyện cuối, WCFR được fit trên toàn bộ **400.038** dòng development. Thực nghiệm sử dụng phiên bản công thức WCFR ứng dụng; không khẳng định quy trình là bản sao đầy đủ của paper.

| Kết quả test trong cùng notebook fine-tune | Macro-F1 | Accuracy | Weighted-F1 | Balanced Accuracy | QWK |
|---|---:|---:|---:|---:|---:|
| XGBoost full-feature | 0,5060 | **0,7340** | **0,7659** | 0,6697 | 0,3527 |
| WCFR–XGBoost K=37 | **0,5062** | 0,7328 | 0,7652 | **0,6746** | **0,3531** |

Chênh lệch Macro-F1 giữa hai nhánh là khoảng **0,00025 điểm**, rất nhỏ; một lần chạy không đủ chứng minh WCFR vượt trội ổn định. Riêng thời gian huấn luyện mô hình cuối trong output là khoảng 42,66 giây cho WCFR và 47,68 giây cho XGBoost full-feature, nhưng bước chọn đặc trưng WCFR cần thêm khoảng 42,56 giây. Do đó, không thể kết luận toàn bộ pipeline WCFR nhanh hơn chỉ từ thời gian train classifier.

Nguồn: [output WCFR gốc](Output/wcfr-xgboost1.ipynb), [quét K](Output/1-39-wcfr-xgboost.ipynb) và [output WCFR fine-tune](FineTuneModel/Output/Chapter5_WCFR_XGBoost_FineTune_Colab.ipynb).

![Hình 5.6. Ma trận nhầm lẫn XGBoost full-feature trong thí nghiệm đối chiếu WCFR fine-tune.](Snapshots_Notebook/06_xgboost_doi_chieu_confusion.png)

*Hình 5.6. Ma trận nhầm lẫn XGBoost full-feature trong thí nghiệm đối chiếu WCFR fine-tune.*

![Hình 5.7. Ma trận nhầm lẫn WCFR–XGBoost K=37 sau fine-tune.](Snapshots_Notebook/07_wcfr_finetune_confusion.png)

*Hình 5.7. Ma trận nhầm lẫn WCFR–XGBoost K=37 sau fine-tune.*

### 5.3.3. FT-Transformer

![Pipeline FT-Transformer](FT-Transformer.png)

*Sơ đồ pipeline FT-Transformer theo cấu hình ban đầu.*

#### 5.3.3.1. Cách triển khai ban đầu

FT-Transformer chuyển đặc trưng số và đặc trưng phân loại thành các token. Các Transformer block áp dụng self-attention để học tương tác giữa các token, sau đó phần đầu ra chuyển biểu diễn tổng hợp thành bốn logits. Notebook sử dụng implementation FT-Transformer của `rtdl_revisiting_models`, hàm mất mát weighted cross-entropy và AdamW.

Cấu hình gốc sử dụng 2 block, `d_block=64`, 4 attention head, batch size 512, tối đa 8 epoch và early stopping với patience 3. Checkpoint được chọn theo Macro-F1 trên validation. Kết quả test đạt Macro-F1 **0,4052**, Accuracy **0,6406** và Balanced Accuracy **0,6620**.

![Hình 5.8. Ma trận nhầm lẫn FT-Transformer gốc trên tập test.](Snapshots_Notebook/08_ft_goc_confusion.png)

*Hình 5.8. Ma trận nhầm lẫn FT-Transformer gốc trên tập test.*

#### 5.3.3.2. Fine-tune

Ba cấu hình được đánh giá bằng 5-fold CV: cấu hình cơ sở 2×64, cấu hình rộng 2×128 và cấu hình 3×64 có regularization mạnh hơn. Mỗi cấu hình chạy tối đa 8 epoch mỗi fold. Cấu hình được chọn là `ft_wide_2x128` với 2 block, 8 attention head, dropout 0,1 và Macro-F1 CV **0,4071 ± 0,0110**. Mô hình cuối được huấn luyện lại trong 5 epoch, là trung vị best epoch của các fold.

Trên test, Macro-F1 của bản fine-tune là **0,3707**, thấp hơn bản gốc 0,0346 điểm; Accuracy giảm từ 0,6406 xuống 0,5370. Balanced Accuracy tăng từ 0,6620 lên 0,6805. Recall Severity 4 tăng từ 0,4619 lên 0,6793 nhưng precision lớp này giảm từ 0,1114 xuống 0,0778. Việc lựa chọn tốt trên CV không bảo đảm điểm test cao hơn; khác biệt về cấu hình, lần huấn luyện lại và số epoch đều có thể ảnh hưởng đến kết quả, nhưng output chưa đủ để xác định nguyên nhân duy nhất.

Nguồn: [output FT-Transformer gốc](Output/chapter5-ft-transformer-kaggle.ipynb) và [output fine-tune](FineTuneModel/Output/Chapter5_ft-transformer-finetune.ipynb).

![Hình 5.9. Ma trận nhầm lẫn FT-Transformer sau fine-tune trên tập test.](Snapshots_Notebook/09_ft_finetune_confusion.png)

*Hình 5.9. Ma trận nhầm lẫn FT-Transformer sau fine-tune trên tập test.*

### 5.3.4. TabM

![Pipeline TabM](Pipeline/Pipeline_TabM.png)

*Sơ đồ pipeline TabM theo cấu hình ban đầu.*

#### 5.3.4.1. Cách triển khai ban đầu

TabM sử dụng nhiều thành viên dự đoán song song với phần lớn trọng số được chia sẻ và tham số riêng tạo sự khác biệt giữa các thành viên. Notebook sử dụng TabM chuẩn với **K=8 thành viên**, 2 block, `d_block=128` và dropout 0,1. K của TabM là số thành viên ensemble; giá trị này không cùng ý nghĩa với K số đặc trưng của WCFR.

Trong huấn luyện, cross-entropy có trọng số được tính cho từng thành viên rồi lấy trung bình loss. Khi suy luận, softmax được tính cho từng thành viên và các xác suất được lấy trung bình trước khi chọn lớp. Cấu hình gốc dùng batch size 512, tối đa 8 epoch và patience 3. Kết quả test đạt Macro-F1 **0,3746**, Accuracy **0,5569** và Balanced Accuracy **0,6765**.

![Hình 5.10. Ma trận nhầm lẫn TabM gốc trên tập test.](Snapshots_Notebook/10_tabm_goc_confusion.png)

*Hình 5.10. Ma trận nhầm lẫn TabM gốc trên tập test.*

#### 5.3.4.2. Fine-tune

Ba cấu hình được thử bằng 5-fold CV: TabM K=8 cơ sở, K=16 cơ sở và K=16 với regularization mạnh hơn. Cấu hình `tabm_k8_base` được chọn với Macro-F1 CV **0,3830 ± 0,0019**; mô hình cuối được fit lại trong 8 epoch. Macro-F1 test đạt **0,3829**, tăng khoảng **0,0084 điểm** so với lần chạy gốc; Accuracy tăng từ 0,5569 lên 0,5678. Kết quả cho thấy cải thiện nhỏ trong lần chạy này, không khẳng định cấu hình K=8 là tốt nhất với mọi ngân sách và dữ liệu.

Nguồn: [output TabM gốc](Output/tabm-project.ipynb) và [output fine-tune TabM](FineTuneModel/Output/Chapter5_TabM_FineTune_Colab.ipynb).

![Hình 5.11. Ma trận nhầm lẫn TabM sau fine-tune trên tập test.](Snapshots_Notebook/11_tabm_finetune_confusion.png)

*Hình 5.11. Ma trận nhầm lẫn TabM sau fine-tune trên tập test.*

## 5.4. So sánh kết quả thực nghiệm

### 5.4.1. Kết quả các cấu hình ban đầu

| Mô hình | Macro-F1 | Accuracy | Weighted-F1 | Balanced Accuracy | QWK |
|---|---:|---:|---:|---:|---:|
| XGBoost | 0,3998 | 0,6022 | 0,6675 | **0,6894** | 0,2360 |
| WCFR–XGBoost K=10 | 0,3524 | 0,5307 | 0,6055 | 0,6541 | 0,1971 |
| FT-Transformer | **0,4052** | **0,6406** | **0,6959** | 0,6620 | **0,2730** |
| TabM | 0,3746 | 0,5569 | 0,6269 | 0,6765 | 0,2140 |

Trong các lần chạy ban đầu, FT-Transformer có Macro-F1, Accuracy, Weighted-F1 và QWK cao nhất; XGBoost có Balanced Accuracy cao nhất. Đây là kết quả của các cấu hình cụ thể trong bảng, không phải thứ hạng chung của thuật toán.

### 5.4.2. Kết quả sau fine-tune

| Mô hình | Macro-F1 | Accuracy | Weighted-F1 | Balanced Accuracy | QWK |
|---|---:|---:|---:|---:|---:|
| XGBoost fine-tune | 0,5048 | 0,7324 | 0,7647 | 0,6701 | 0,3513 |
| WCFR–XGBoost K=37 fine-tune | **0,5062** | **0,7328** | **0,7652** | 0,6746 | **0,3531** |
| FT-Transformer fine-tune | 0,3707 | 0,5370 | 0,6138 | **0,6805** | 0,1845 |
| TabM fine-tune | 0,3829 | 0,5678 | 0,6325 | 0,6770 | 0,2166 |

Bảng dùng output fine-tune riêng của từng phương pháp; mức in đậm chỉ cao nhất **trong bốn dòng của bảng**. XGBoost fine-tune riêng và nhánh full-feature trong notebook WCFR là hai lần chạy khác nhau, nên bảng đối chiếu trực tiếp tác động WCFR ở mục 5.3.2 sử dụng hai nhánh cùng một notebook.

| Mô hình | Macro-F1 ban đầu | Macro-F1 fine-tune | Chênh lệch |
|---|---:|---:|---:|
| XGBoost | 0,3998 | 0,5048 | +0,1050 |
| WCFR–XGBoost | 0,3524 | 0,5062 | +0,1538 |
| FT-Transformer | 0,4052 | 0,3707 | −0,0346 |
| TabM | 0,3746 | 0,3829 | +0,0084 |

Các chênh lệch trên mô tả hai lần chạy, không phải tác động nhân quả riêng của fine-tune. Đặc biệt, WCFR thay đổi cả công thức triển khai, số đặc trưng, số dòng fit selector và cấu hình XGBoost. Ngân sách tìm kiếm cũng khác nhau: hai nhánh XGBoost thử 20 tổ hợp, hai mô hình neural thử 3 cấu hình; vì vậy so sánh không chứng minh mọi mô hình đã được tối ưu với ngân sách tương đương.

### 5.4.3. Giới hạn và khả năng áp dụng

1. Tập dữ liệu mất cân bằng mạnh; cần xem precision và recall từng lớp, đặc biệt Severity 1 và 4, bên cạnh Accuracy và Macro-F1.
2. Việc chia nhóm theo thời gian và tọa độ chỉ là xấp xỉ sự kiện. Phân chia ngẫu nhiên theo nhóm không thay thế đánh giá trên giai đoạn thời gian tương lai.
3. Các kết quả test đã được xem qua nhiều thí nghiệm. Nếu tiếp tục chọn mô hình sau khi xem các điểm test, cần một tập holdout mới hoặc thiết kế đánh giá độc lập để ước lượng khách quan hơn.
4. K=37 chỉ là kết quả chọn trong lưới K=1–39 và giao thức CV đã thực hiện. Kết quả gần nhau giữa hai nhánh WCFR và full-feature cần được kiểm tra thêm trên nhiều lần chia hoặc seed trước khi kết luận ổn định.
5. Dataset 500.000 dòng không đủ cơ sở để kết luận riêng kích thước dữ liệu là nguyên nhân WCFR hoặc FT-Transformer có kết quả thấp hơn. Cấu hình, đặc trưng, cách chia, công thức và phân bố dữ liệu cũng có thể tác động.
6. Thời gian trong các output có thể được đo trên CPU/GPU và môi trường khác nhau; không dùng chúng để xếp hạng tốc độ tổng thể khi chưa thống nhất phần cứng và phạm vi đo.

## 5.5. Kết luận chương

Chương này triển khai bốn phương pháp để phân loại Severity từ dữ liệu tai nạn dạng bảng. Kết quả cho thấy tinh chỉnh giúp XGBoost và WCFR–XGBoost tăng Macro-F1 đáng kể so với các cấu hình gốc, TabM tăng nhẹ, còn FT-Transformer không cải thiện Macro-F1 trên test trong lần chạy được lưu. Trong phép so sánh cùng notebook fine-tune, WCFR K=37 và XGBoost full-feature có Macro-F1 rất gần nhau, trong khi WCFR phát sinh thêm chi phí chọn đặc trưng.

Các kết luận chỉ áp dụng cho file dữ liệu, cấu hình, cách chia và các lần chạy đã mô tả. Những thử nghiệm tiếp theo cần giữ tập đánh giá độc lập, kiểm tra độ ổn định qua nhiều seed hoặc giai đoạn thời gian và phân tích hiệu quả trên từng lớp trước khi áp dụng vào bối cảnh thực tế.

## Tài liệu tham khảo

1. Chen, T. và Guestrin, C. (2016), *XGBoost: A Scalable Tree Boosting System*, [DOI](https://doi.org/10.1145/2939672.2939785).
2. Zhou, Wang và Zhang, *Feature selection based on weighted conditional mutual information*, [DOI](https://doi.org/10.1016/j.aci.2019.12.003).
3. Bài báo ứng dụng WCFR cho dự đoán mức độ ảnh hưởng tai nạn, *Electronics* 15 (2026), 1308, [DOI](https://doi.org/10.3390/electronics15061308).
4. Gorishniy và cộng sự (2021), *Revisiting Deep Learning Models for Tabular Data*, [arXiv](https://arxiv.org/abs/2106.11959); [implementation](https://github.com/yandex-research/rtdl-revisiting-models).
5. Gorishniy và cộng sự (2025), *TabM: Advancing Tabular Deep Learning With Parameter-Efficient Ensembling*, [arXiv](https://arxiv.org/abs/2410.24210); [implementation](https://github.com/yandex-research/tabm).
