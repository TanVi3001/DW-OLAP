# 5.4.5 TabM

## 5.4.5.1 Cơ sở lý thuyết

TabM dùng nhiều member MLP song song với chia sẻ tham số để tăng hiệu quả tham số [5]. Notebook gọi package `tabm`, variant `arch_type="tabm"`; không thay bằng MLP thường. Với K=8, logits có dạng `B × 8 × 4`. Khi train, tính weighted Cross-Entropy riêng cho từng member rồi lấy trung bình; inference lấy softmax từng member rồi trung bình xác suất.

$$\mathcal{L}_{TabM}=\frac{1}{8}\sum_{j=1}^{8} CE_w(z_j,y),\qquad p(y\mid x)=\frac{1}{8}\sum_{j=1}^{8}softmax(z_j)$$

## 5.4.5.2 Xây dựng mô hình

Run FULL dùng `tabm` 0.0.3, `arch_type="tabm"`, K=8, 2 blocks, `d_block=128`, dropout 0,1, batch 512, AdamW, learning rate 0,0005, weight decay 0,0001, tối đa 8 epoch; train CPU. Validation Macro-F1 tốt nhất 0,3729 tại epoch 8; run chạm giới hạn epoch.

| Epoch | Weighted train CE | Validation Macro-F1 |
|---:|---:|---:|
| 1 | 1,0592 | 0,3132 |
| 2 | 0,9212 | 0,3277 |
| 3 | 0,8809 | 0,3538 |
| 4 | 0,8570 | 0,3587 |
| 5 | 0,8401 | 0,3567 |
| 6 | 0,8261 | 0,3633 |
| 7 | 0,8148 | 0,3722 |
| 8 | 0,8045 | 0,3729 |

**📸 Hình 5.8a — TabM và shape.** Notebook `Chapter5_TabM_Kaggle.ipynb`, cell 66: chụp khởi tạo TabM, K=8, `arch_type` và kiểm tra forward `B × K × 4`. **Hình 5.8b — train.** Cell 62: chụp đoạn loss theo member/optimizer; output cell 66 có epoch và validation checkpoint.

## 5.4.5.3 Kết quả

| Metric test | Giá trị |
|---|---:|
| Macro-F1 | 0,374560 |
| Accuracy | 0,556942 |
| Weighted-F1 | 0,626890 |
| Balanced Accuracy | 0,676512 |
| QWK | 0,214043 |
| Test | 99.962 |

| Severity | Precision | Recall | F1 | Support |
|---:|---:|---:|---:|---:|
| 1 | 0,102264 | 0,899314 | 0,183645 | 874 |
| 2 | 0,945661 | 0,528997 | 0,678465 | 79.647 |
| 3 | 0,375536 | 0,662440 | 0,479337 | 16.800 |
| 4 | 0,089844 | 0,615297 | 0,156793 | 2.641 |

**📸 Hình 5.8c — metric.** Cell 71 hiển thị bảng kết quả TabM và Macro-F1. Giữ đúng tên model, FULL và n_test.

## 5.4.5.4 Biểu đồ kết quả

Chèn confusion matrix và learning curves. Ảnh gốc: `../outputs/report_chapter5_kaggle/anh_goc_notebook/tabm_cell20_confusion.png`, `tabm_cell22_learning_curves.png`. Với lượt chạy mới, chụp confusion ở output cell 66 và đường học ở cell 73 nếu cell đã sinh hình. Nêu rõ confusion matrix là số đếm theo bốn Severity.
