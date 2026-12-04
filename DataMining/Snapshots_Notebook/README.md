# Phân tích các hình kết quả thực nghiệm

Tài liệu này giải thích từng hình được trích trực tiếp từ output notebook của các mô hình phân loại `Severity` trên `Accidents_500.csv`. Severity thể hiện mức ảnh hưởng của sự cố đến giao thông; không phải số người bị thương hay tử vong. Các kết quả là của những lần chạy được lưu, không phải kết quả trong paper.

## Cách đọc ma trận nhầm lẫn

Với các hình ma trận nhầm lẫn bên dưới, **hàng là nhãn thực tế**, **cột là nhãn dự đoán**. Ô trên đường chéo thể hiện số dự đoán đúng; ô ngoài đường chéo thể hiện số dự đoán nhầm. Chẳng hạn, ô hàng 2 cột 3 là số bản ghi Severity 2 được dự đoán thành Severity 3.

Mỗi ma trận có 99.962 dòng test, gồm 874 dòng lớp 1, 79.647 dòng lớp 2, 16.800 dòng lớp 3 và 2.641 dòng lớp 4. Các output báo cùng số lượng và phân bố lớp; cần đối chiếu danh sách ID để xác nhận từng bản ghi test trùng nhau giữa mọi notebook. Số dự đoán đúng của một lớp không đồng nghĩa với precision của lớp đó; precision còn phụ thuộc vào số bản ghi thuộc lớp khác bị dự đoán nhầm vào lớp này.

## 1. Phân bố Severity trong dữ liệu đầu vào

![Phân bố Severity](01_phan_bo_severity.png)

**Nguồn:** [output XGBoost gốc](../Output/xgboost.ipynb), phần khảo sát dữ liệu.

Biểu đồ thể hiện số dòng của từng mức Severity trong toàn bộ file 500.000 dòng, trước khi chia tập:

| Severity | Số bản ghi | Tỷ lệ |
|---|---:|---:|
| 1 | 4.274 | 0,85% |
| 2 | 398.142 | 79,63% |
| 3 | 84.520 | 16,90% |
| 4 | 13.064 | 2,61% |

Lớp 2 chiếm gần 80% dữ liệu, trong khi lớp 1 và 4 có ít mẫu. Điều này giải thích vì sao cần quan sát Macro-F1 và precision/recall từng lớp thay vì chỉ nhìn Accuracy. Biểu đồ mô tả phân bố của file thực nghiệm, không chứng minh phân bố chung của mọi tai nạn tại Hoa Kỳ.

## 2. Ma trận nhầm lẫn XGBoost ban đầu

![XGBoost ban đầu](02_xgboost_goc_confusion.png)

**Nguồn:** [output XGBoost gốc](../Output/xgboost.ipynb). Macro-F1 **0,3998**; Accuracy **0,6022**.

Mô hình dự đoán đúng 46.642/79.647 bản ghi Severity 2 và 11.179/16.800 bản ghi Severity 3. Trong số Severity 2 thực tế, 15.622 dòng bị nhầm sang lớp 3 và 12.038 dòng bị nhầm sang lớp 4. Với Severity 1, mô hình nhận diện đúng 795/874 dòng, tương ứng recall khoảng 0,9096; tuy nhiên nhiều bản ghi lớp khác cũng bị gán thành lớp 1, khiến precision lớp 1 chỉ khoảng 0,1144.

Nhận xét: mô hình có khả năng phát hiện phần lớn lớp 1 trong lần chạy này nhưng còn nhiều dự đoán nhầm. Recall cao cần được đọc cùng precision và F1.

## 3. Ma trận nhầm lẫn XGBoost sau fine-tune

![XGBoost sau fine-tune](03_xgboost_finetune_confusion.png)

**Nguồn:** [output fine-tune XGBoost](../FineTuneModel/Output/Chapter5_xgboost-finetune-final.ipynb). Macro-F1 **0,5048**; Accuracy **0,7324**.

Ma trận ghi nhận 58.676 dự đoán đúng cho Severity 2 và 12.665 dự đoán đúng cho Severity 3. Số Severity 2 bị nhầm sang lớp 4 là 5.633, thấp hơn mức 12.038 trong hình XGBoost gốc. Ngược lại, số Severity 1 được nhận diện đúng giảm từ 795 xuống 628, và Severity 4 giảm từ 1.577 xuống 1.245.

Macro-F1 và Accuracy tăng so với hình 2, nhưng cải thiện không đồng đều ở mọi lớp. Hai lần chạy khác nhau về cấu hình và quy trình huấn luyện lại; số liệu mô tả kết quả, không xác định riêng ảnh hưởng của từng siêu tham số.

## 4. Ma trận nhầm lẫn WCFR–XGBoost ban đầu

![WCFR–XGBoost ban đầu](04_wcfr_goc_confusion.png)

**Nguồn:** [output WCFR–XGBoost gốc](../Output/wcfr-xgboost1.ipynb). Macro-F1 **0,3524**; Accuracy **0,5307**.

Trong thí nghiệm gốc, WCFR chọn 10 đặc trưng từ mẫu 10.000 dòng train, sau đó XGBoost được huấn luyện trên toàn bộ tập train. Ma trận cho thấy 40.388/79.647 dòng Severity 2 được dự đoán đúng; 17.877 dòng lớp 2 bị nhầm sang lớp 3 và 13.682 dòng bị nhầm sang lớp 4. Mô hình nhận diện đúng 784/874 dòng Severity 1, nhưng có thêm 7.700 dòng Severity 2 bị dự đoán thành lớp 1; precision lớp 1 vì vậy chỉ khoảng 0,0815.

Kết quả này thấp hơn XGBoost gốc về Macro-F1 trong lần chạy tương ứng. Không thể từ đó khẳng định chọn đặc trưng luôn làm giảm chất lượng: kết quả phụ thuộc tập được chọn, cấu hình và dữ liệu.

## 5. Biểu đồ chọn K cho WCFR bằng kiểm định chéo

![Chọn K WCFR](05_wcfr_chon_k_cv.png)

**Nguồn:** [output quét K=1–39](../Output/1-39-wcfr-xgboost.ipynb).

Trục ngang là K — số đặc trưng gốc được giữ; trục dọc là Macro-F1 validation trung bình qua 5 fold. Các thanh quanh đường xanh thể hiện độ lệch chuẩn giữa các fold. Đường đỏ đứt là kết quả CV trung bình của XGBoost dùng toàn bộ đặc trưng trong cùng thí nghiệm.

Macro-F1 tăng dần theo nhiều mốc K trong lưới đã thử; **K=37** được chọn do có Macro-F1 CV trung bình cao nhất trong các giá trị 1–39, đạt **0,4268 ± 0,0017**. Nhánh XGBoost full-feature đạt **0,4273 ± 0,0021**. Chênh lệch rất nhỏ và đường biểu diễn gần như bằng nhau tại vùng K lớn; không thể kết luận K=37 là tối ưu toàn cục hoặc luôn vượt trội qua mọi lần chia.

Đây là thí nghiệm dùng phiên bản công thức WCFR ứng dụng được ghi trong notebook, khác với công thức WCFR gốc trong hình 4. Không đồng nhất K của WCFR với số thành viên ensemble K của TabM.

## 6. XGBoost full-feature trong thí nghiệm đối chiếu WCFR

![XGBoost full-feature đối chiếu](06_xgboost_doi_chieu_confusion.png)

**Nguồn:** [output fine-tune WCFR–XGBoost](../FineTuneModel/Output/Chapter5_WCFR_XGBoost_FineTune_Colab.ipynb), nhánh `XGBoost-FULL`. Macro-F1 **0,5060**; Accuracy **0,7340**.

Ma trận ghi nhận 58.806 dự đoán đúng cho lớp 2, 12.698 cho lớp 3 và 1.240 cho lớp 4. Đây là nhánh đối chứng full-feature được chạy cùng notebook với WCFR K=37 ở hình 7; không nhầm với lần chạy XGBoost fine-tune riêng ở hình 3.

Nhánh full-feature và WCFR được khảo sát trên cùng danh sách tổ hợp siêu tham số trong notebook này. Kết quả của hai nhánh là cơ sở phù hợp hơn để đối chiếu tác động của bước chọn đặc trưng trong phạm vi lần chạy.

## 7. Ma trận nhầm lẫn WCFR–XGBoost K=37 sau fine-tune

![WCFR–XGBoost fine-tune](07_wcfr_finetune_confusion.png)

**Nguồn:** [output fine-tune WCFR–XGBoost](../FineTuneModel/Output/Chapter5_WCFR_XGBoost_FineTune_Colab.ipynb). Macro-F1 **0,5062**; Accuracy **0,7328**.

Mô hình dự đoán đúng 639 dòng Severity 1, 58.683 dòng Severity 2, 12.670 dòng Severity 3 và 1.258 dòng Severity 4. So với nhánh full-feature trong hình 6, mô hình nhận diện thêm 14 dòng lớp 1 và 18 dòng lớp 4, nhưng ít hơn 123 dòng lớp 2 và 28 dòng lớp 3.

| Độ đo test | XGBoost full-feature | WCFR K=37 |
|---|---:|---:|
| Macro-F1 | 0,505986 | 0,506238 |
| Accuracy | 0,733969 | 0,732778 |
| Weighted-F1 | 0,765922 | 0,765225 |
| Balanced Accuracy | 0,669697 | 0,674603 |
| QWK | 0,352674 | 0,353135 |

Macro-F1 của WCFR cao hơn khoảng **0,00025 điểm**; sự chênh lệch rất nhỏ. Thời gian train cuối của WCFR là khoảng 42,66 giây so với 47,68 giây của full-feature, nhưng chọn đặc trưng cần thêm 42,56 giây. Những số này không chứng minh toàn bộ pipeline WCFR nhanh hơn hoặc chất lượng vượt trội ổn định.

## 8. Ma trận nhầm lẫn FT-Transformer ban đầu

![FT-Transformer ban đầu](08_ft_goc_confusion.png)

**Nguồn:** [output FT-Transformer gốc](../Output/chapter5-ft-transformer-kaggle.ipynb). Macro-F1 **0,4052**; Accuracy **0,6406**.

Mô hình dự đoán đúng 51.607 dòng Severity 2 và 10.405 dòng Severity 3. Với Severity 1, 803/874 dòng được nhận diện đúng; đồng thời 6.143 dòng Severity 2 lại bị dự đoán nhầm thành lớp 1. Recall lớp 1 đạt khoảng 0,9188 nhưng precision chỉ khoảng 0,1035. Với Severity 4, 1.220/2.641 dòng được dự đoán đúng.

Kết quả phản ánh sự đánh đổi giữa phát hiện lớp thiểu số và số lượng dự đoán nhầm vào lớp đó.

## 9. Ma trận nhầm lẫn FT-Transformer sau fine-tune

![FT-Transformer sau fine-tune](09_ft_finetune_confusion.png)

**Nguồn:** [output fine-tune FT-Transformer](../FineTuneModel/Output/Chapter5_ft-transformer-finetune.ipynb). Macro-F1 **0,3707**; Accuracy **0,5370**; Balanced Accuracy **0,6805**.

Số Severity 4 được nhận diện đúng tăng từ 1.220 ở hình 8 lên 1.794, làm recall lớp 4 tăng từ 0,4619 lên 0,6793. Tuy nhiên, 17.541 dòng Severity 2 bị nhầm sang lớp 4; precision lớp 4 giảm từ 0,1114 xuống 0,0778. Số dự đoán đúng của lớp 2 cũng giảm từ 51.607 xuống 40.709.

Do đó Balanced Accuracy tăng so với bản gốc, nhưng Macro-F1 giảm từ 0,4052 xuống 0,3707. Cấu hình được chọn có điểm CV tốt trong ba cấu hình thử, nhưng điểm CV không bảo đảm test cao hơn; output không xác định được một nguyên nhân duy nhất cho sự thay đổi.

## 10. Ma trận nhầm lẫn TabM ban đầu

![TabM ban đầu](10_tabm_goc_confusion.png)

**Nguồn:** [output TabM gốc](../Output/tabm-project.ipynb). Macro-F1 **0,3746**; Accuracy **0,5569**.

Ma trận có 42.133 dự đoán đúng Severity 2 và 11.129 dự đoán đúng Severity 3. Có 17.887 dòng Severity 2 bị nhầm sang lớp 3, và 13.505 dòng bị nhầm sang lớp 4. Lớp 4 có 1.625/2.641 dự đoán đúng, tương ứng recall khoảng 0,6153, nhưng precision chỉ khoảng 0,0898.

Giống các mô hình khác trong thí nghiệm, cần nhìn cả precision và recall để thấy chi phí của việc dự đoán lớp ít mẫu.

## 11. Ma trận nhầm lẫn TabM sau fine-tune

![TabM sau fine-tune](11_tabm_finetune_confusion.png)

**Nguồn:** [output fine-tune TabM](../FineTuneModel/Output/Chapter5_TabM_FineTune_Colab.ipynb). Macro-F1 **0,3829**; Accuracy **0,5678**.

So với hình 10, dự đoán đúng Severity 2 tăng từ 42.133 lên 42.560 và Severity 3 tăng từ 11.129 lên 11.919. Dự đoán đúng Severity 4 giảm từ 1.625 xuống 1.492. Macro-F1 tăng khoảng **0,0084 điểm**, là mức tăng nhỏ trong lần chạy được lưu; không thể khẳng định cấu hình được chọn tốt nhất với mọi dữ liệu và ngân sách tìm kiếm.

## 12. Đối chiếu và giới hạn

| Mô hình | Macro-F1 gốc | Macro-F1 fine-tune | Nhận xét theo output |
|---|---:|---:|---|
| XGBoost | 0,3998 | 0,5048 | Tăng; số dự đoán đúng của lớp 2 và 3 tăng. |
| WCFR–XGBoost | 0,3524 | 0,5062 | Tăng, nhưng thay đổi cả công thức WCFR, K, số mẫu selector và cấu hình XGBoost. |
| FT-Transformer | 0,4052 | 0,3707 | Giảm Macro-F1; Balanced Accuracy tăng. |
| TabM | 0,3746 | 0,3829 | Tăng nhẹ trong lần chạy. |

Ngân sách fine-tune không giống nhau giữa các phương pháp. Các điểm test đã được quan sát qua nhiều thí nghiệm, nên việc tiếp tục chọn mô hình theo test có thể làm đánh giá quá lạc quan. Nếu cần kết luận cuối về khả năng tổng quát hóa, nên dùng tập holdout mới hoặc một giao thức đánh giá độc lập. Xem thêm [báo cáo Chương 5](../BAO_CAO_CHUONG_5.md) để nắm đầy đủ cách triển khai và nguồn số liệu.
