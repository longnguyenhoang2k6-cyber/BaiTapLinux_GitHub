import math

n = int(input("Nhap mot so nguyen: "))

if n < 2:
    print(n, "khong phai la so nguyen to")
else:
    la_nguyen_to = True
    for i in range(2, math.isqrt(n) + 1):
        if n % i == 0:
            la_nguyen_to = False
            break

    if la_nguyen_to:
        print(n, "la so nguyen to")
    else:
        print(n, "khong phai la so nguyen to")
