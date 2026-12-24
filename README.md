# Bài thực hành Ubuntu / Linux

Bài giải gồm 5 câu: tạo cây thư mục, xử lý CSV, nối CSV, viết Shell Script đếm học phí và chương trình Python giải phương trình bậc hai.

## Cấu trúc

```text
tensv_masv/
├── khoahoc/
│   ├── KH1/
│   └── KH2/
├── Ngonngu/
│   ├── shell/
│   └── python/
└── data/
    ├── khoahoc.csv
    ├── hocphi.csv
    ├── cuoikhoa.csv
    ├── khoahoc1.csv
    ├── khoahoc2.csv
    ├── demhocphi.sh
    └── ptbac2.py
```

> Dữ liệu khóa học trong repository là dữ liệu mẫu vì đề bài không cung cấp bộ dữ liệu cụ thể. Thay bằng dữ liệu giảng viên giao nếu có. Đổi `tensv_masv` thành tên/mã sinh viên của bạn khi làm bài thật.

## Câu 1 — Tạo cây thư mục

```bash
mkdir -p ~/tensv_masv/khoahoc/{KH1,KH2}
mkdir -p ~/tensv_masv/Ngonngu/{shell,python}
mkdir -p ~/tensv_masv/data
```

## Câu 2 — Xử lý CSV

Trong thư mục `~/tensv_masv/data`:

```bash
awk -F',' 'BEGIN {OFS=","} {print $2,$4}' khoahoc.csv > hocphi.csv
tail -n 3 khoahoc.csv > cuoikhoa.csv
```

## Câu 3 — Nối hai file CSV

Nối toàn bộ nội dung khoahoc1.csv trước, sau đó là khoahoc.csv:

```bash
cat khoahoc1.csv khoahoc.csv > khoahoc2.csv
```

## Câu 4 — Đếm khóa học có học phí trên 1.000.000 VND

```bash
chmod +x demhocphi.sh
./demhocphi.sh
``

Shell script tự xác định thư mục chứa nó và đọc file `khoahoc.csv` cùng thư mục.

## Câu 5 — Giải phương trình bậc hai

```bash
python3 ptbac2.py
```

Chương trình xử lý cả trường hợp `a = 0`, phương trình vô nghiệm, nghiệm kép và hai nghiệm phân biệt.


## Các đề thực hành

- [Bài thực hành Ubuntu/Linux — Đề 1](./)
- [Bài thực hành Ubuntu/Linux — Đề 2](./bai2/README.md)

Đề 2 được lưu riêng trong thư mục `bai2/`, không ghi đè nội dung của đề 1.
