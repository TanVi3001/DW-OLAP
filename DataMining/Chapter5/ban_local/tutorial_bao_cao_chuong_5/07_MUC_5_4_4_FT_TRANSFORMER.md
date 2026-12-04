# 5.4.4 FT-Transformer

## 5.4.4.1 Cơ sở lý thuyết

FT-Transformer chuyển các cột số và danh mục thành feature tokens, đưa qua Transformer blocks và dùng token `[CLS]` cho prediction head [4]. Nêu rõ code dùng `FTTransformer` từ `rtdl_revisiting_models`; output head có 4 logits. Weighted Cross-Entropy nhận logits thô; softmax chỉ dùng ở bước chuyển logits sang xác suất.

## 5.4.4.2 Xây dựng mô hình

Cấu hình FULL ghi: 2 Transformer blocks, `d_block=64`, 4 attention heads, attention/FFN dropout 0,1, batch 512, AdamW với learning rate 0,0005 và weight decay 0,0001; train CPU. Training dùng tối đa 8 epoch, patience 3. Validation Macro-F1 chọn checkpoint; output ghi checkpoint tốt nhất epoch 3, Macro-F1 validation 0,4042; dừng sau epoch 6.

| Epoch | Weighted train CE | Validation Macro-F1 |
|---:|---:|---:|
| 1 | 1,0091 | 0,3637 |
| 2 | 0,8597 | 0,3666 |
| 3 | 0,8245 | 0,4042 |
| 4 | 0,8097 | 0,4025 |
| 5 | 0,7939 | 0,3736 |
| 6 | 0,7900 | 0,3857 |

**📸 Hình 5.7a — kiến trúc/forward.** Notebook `Chapter5_FT_Transformer_Kaggle.ipynb`, cell 66: chụp phần khởi tạo `FTTransformer`, cấu hình và kiểm tra shape logits. **Hình 5.7b — train.** Cell 62, chụp phần optimizer, weighted Cross-Entropy và chọn checkpoint; cell 66 output sau chạy có epoch/validation Macro-F1.

## 5.4.4.3 Kết quả

| Metric test | Giá trị |
|---|---:|
| Macro-F1 | 0,405247 |
| Accuracy | 0,640593 |
| Weighted-F1 | 0,695937 |
| Balanced Accuracy | 0,662001 |
| QWK | 0,273033 |
| Test | 99.962 |

| Severity | Precision | Recall | F1 | Support |
|---:|---:|---:|---:|---:|
| 1 | 0,103479 | 0,918764 | 0,186009 | 874 |
| 2 | 0,922377 | 0,647947 | 0,761182 | 79.647 |
| 3 | 0,411314 | 0,619345 | 0,494335 | 16.800 |
| 4 | 0,111365 | 0,461946 | 0,179465 | 2.641 |

Khi nhận xét theo lớp, nêu support lần lượt 874, 79.647, 16.800 và 2.641 để thể hiện mức mất cân bằng giữa các nhãn.

**📸 Hình 5.7c — metric.** Cell 71 hiển thị metric và biểu đồ Macro-F1; cell 66 output có log/ confusion sau khi train. Chụp đúng notebook FT-Transformer, chế độ FULL.

## 5.4.4.4 Biểu đồ kết quả

Chèn confusion matrix và learning curves. Ảnh gốc lưu tại `../outputs/report_chapter5_kaggle/anh_goc_notebook/ft_transformer_cell20_confusion.png` và `ft_transformer_cell22_learning_curves.png`. Với notebook mới, chụp output cell 66 cho confusion và cell 73 cho đường học nếu output xuất hình. Caption learning curves ghi weighted train CE và validation Macro-F1; nói rõ checkpoint được chọn tại epoch 3.
