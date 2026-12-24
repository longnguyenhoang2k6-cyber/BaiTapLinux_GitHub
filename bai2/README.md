# Bài thực hành Ubuntu/Linux — Đề 2

Bộ bài này được lưu riêng trong thư mục `bai2/` để không ghi đè đề trước.

## Cấu trúc

```text
bai2/
├── README.md
└── tensv_masv/
    ├── dulieu/
    │   ├── nhanvien.csv
    │   ├── luong.csv
    │   ├── nhanvien_top.csv
    │   ├── nhanvien1.csv
    │   └── nhanvien_full.csv
    └── Ngonngu/
        ├── shell/
        │   └── thunhap.sh
        └── python/
            └── songuyento.py
```

Dữ liệu nhân viên là dữ liệu mẫu do đề không cung cấp bảng dữ liệu cụ thể. Hãy thay bằng dữ liệu giảng viên giao nếu có; đổi `tensv_masv` thành tên/mã sinh viên thật trước khi nộp.

## Câu 1 — Tạo cây thư mục

```bash
mkdir -p ~/tensv_masv/dulieu/{nhanvien,luong}
mkdir -p ~/tensv_masv/Ngonngu/{shell,python}
```

## Câu 2 — Tạo và xử lý nhanvien.csv

Các trường: Họ tên, Phòng ban, Lương, Thưởng.

```bash
cd ~/tensv_masv/dulieu
awk -F',' 'BEGIN {OFS=","} {print $1,$3}' nhanvien.csv > luong.csv
head -n 2 nhanvien.csv > nhanvien_top.csv
```

## Câu 3 — Ghép hai file

```bash
cat nhanvien1.csv nhanvien.csv > nhanvien_full.csv
```

## Câu 4 — Tính thu nhập từng nhân viên

```bash
chmod +x ~/tensv_masv/Ngonngu/shell/thunhap.sh
~/tensv_masv/Ngonngu/shell/thunhap.sh
```

Script đọc file CSV trong thư mục `dulieu` và in thu nhập = Lương + Thưởng cho từng nhân viên.

## Câu 5 — Kiểm tra số nguyên tố

```bash
python3 ~/tensv_masv/Ngonngu/python/songuyento.py
```

Chương trình kiểm tra số nguyên nhập vào, xử lý cả số âm, 0, 1 và số nguyên tố.