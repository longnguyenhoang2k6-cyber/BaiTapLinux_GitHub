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

> Dữ liệu khóa học trong repository là dữ liệu mẫu vì đề bài không cung cấp bộ dữ liệu cụ thể. Thay bằng dữ liệu giảng viên giao nếu có.

## Cách chạy

Trên Ubuntu, mở Terminal và chạy:

```bash
# Câu 1: tạo cây thư mục (thay tensv_masv bằng tên/mã sinh viên)
mkdir -p ~/tensv_masv/khoahoc/{KH1,KH2}
mkdir -p ~/tensv_masv/Ngonngu/{shell,python}
mkdir -p ~/tensv_masv/data

# Câu 2: tạo các file kết quả từ khoahoc.csv
cd ~/tensv_masv/data
awk -F',' 'BEGIN {OFS=","} {print $2,$4}' khoahoc.csv > hocphi.csv
tail -n 3 khoahoc.csv > cuoikhoa.csv

# Câu 3: nối dữ liệu, giữ một dòng tiêu đề
{ head -n 1 khoahoc.csv; tail -n +2 khoahoc.csv; cat khoahoc1.csv; } > khoahoc2.csv

# Câu 4: cấp quyền và chạy shell script
chmod +x demhocphi.sh
./demhocphi.sh

# Câu 5: chạy chương trình Python
python3 ptbac2.py
```

## Ghi chú

- `awk -F','` đọc CSV phân tách bằng dấu phẩy.
- `NR>1` bỏ qua dòng tiêu đề khi đếm.
- Shell script và Python dùng đường dẫn tương đối tới thư mục dữ liệu để dễ di chuyển repository.
