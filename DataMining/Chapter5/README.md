# Chương 5 — Khai phá dữ liệu

Tài liệu và Jupyter notebooks cho thực nghiệm phân loại Severity 1–4 trên U.S. Accidents.

## Notebooks

- `notebooks/Chapter5_XGBoost_Kaggle.ipynb`
- `notebooks/Chapter5_WCFR_XGBoost_Kaggle.ipynb`
- `notebooks/Chapter5_FT_Transformer_Kaggle.ipynb`
- `notebooks/Chapter5_TabM_Kaggle.ipynb`
- `notebooks/Chapter5_US_Accidents_4Models_Kaggle.ipynb` (notebook tổng hợp)

Xem [`README_KAGGLE.md`](README_KAGGLE.md) để thêm `Accidents_500.csv`, chọn accelerator và chạy notebook; xem [`PAPER_IMPLEMENTATION_NOTES.md`](PAPER_IMPLEMENTATION_NOTES.md) về nguồn paper và lựa chọn triển khai.

Dataset và PDF paper không được lưu trong Git. Thêm dataset từ [Kaggle Accidents in US](https://www.kaggle.com/datasets/dybuao/accidents-in-us?select=Accidents_500.csv) trong notebook Kaggle. Kết quả chạy được tạo trong `outputs/` và không version-control.
## Bản cập nhật từ workspace local

Thư mục [ban_local](ban_local/) chứa các tài liệu và notebook mới hơn được lưu tại `paper_Chapter5`, bao gồm các notebook fine-tune, thí nghiệm chọn K và hướng dẫn báo cáo. Những notebook ở `notebooks/` là bản đã có trên repository; kiểm tra phiên bản cần sử dụng trước khi chạy. Kết quả notebook đã chạy được lưu riêng trong [DataMining/Output](../Output/) và [FineTuneModel/Output](../FineTuneModel/Output/).
