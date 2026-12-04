# Khai phá dữ liệu — phân loại Severity

Các notebook thực nghiệm bốn mô hình XGBoost, WCFR–XGBoost, FT-Transformer và TabM trên `Accidents_500.csv`. Severity 1–4 biểu diễn mức ảnh hưởng đến giao thông.

## Các notebook

| Thư mục | Nội dung |
|---|---|
| Thư mục hiện tại | Bốn notebook Kaggle gốc và notebook tổng hợp |
| [FineTuneModel](FineTuneModel/) | Notebook fine-tune cho bốn mô hình; WCFR–XGBoost và TabM có thêm bản Colab |
| [Output](Output/) | Notebook gốc đã chạy và thí nghiệm WCFR K=1–39 |
| [FineTuneModel/Output](FineTuneModel/Output/) | Notebook đã chạy fine-tune và output tương ứng |
| [Chapter5](Chapter5/) | Tài liệu, notebook và bản cập nhật từ workspace Chương 5 |
| [Chapter5/ban_local](Chapter5/ban_local/) | Bản tài liệu và notebook hiện có trong workspace `paper_Chapter5`; gồm cả các phiên bản thí nghiệm bổ sung |

Các file có tên tương tự ở các thư mục có thể là những phiên bản khác nhau. Khi so sánh, đọc CONFIG và output của đúng notebook, không mặc định chúng giống nhau.

## Cách chạy

1. Mở notebook tương ứng trên Kaggle hoặc Colab. Các bản Colab sử dụng quy trình nhập dữ liệu ghi trong notebook.
2. Thêm `Accidents_500.csv` làm input và kiểm tra `DATA_PATH`, `MODE` và thiết bị. Không suy luận số dòng thực tế chỉ từ tên file.
3. Chạy các cell theo thứ tự; kiểm tra kích thước dữ liệu, chia tập và log huấn luyện. Chế độ FULL ở các notebook chuyên sâu dùng toàn bộ dữ liệu hợp lệ theo cấu hình, nhưng không có nghĩa toàn bộ dòng đều dùng để train: dữ liệu còn được chia cho validation và test.
4. Đọc bảng metrics, kết quả từng lớp và confusion matrix; tải output khi cần. Một số bản fine-tune tốn tài nguyên và thời gian hơn các bản gốc.

Xem [hướng dẫn Kaggle](Chapter5/README_KAGGLE.md), [ghi chú đối chiếu paper](Chapter5/PAPER_IMPLEMENTATION_NOTES.md) và [bản hướng dẫn local](Chapter5/ban_local/README_KAGGLE.md). Kết quả trong notebook là kết quả của lần chạy đó, không phải benchmark của paper. Chọn cấu hình bằng validation/CV và giữ test độc lập để đánh giá.

Dataset nguồn, checkpoint và paper không được đưa thêm vào repository trong lần cập nhật này. Không so sánh thời gian chạy giữa các máy như một kết luận tuyệt đối.
