import math

a = float(input("Nhap a: "))
b = float(input("Nhap b: "))
c = float(input("Nhap c: "))

if a == 0:
    if b == 0:
        if c == 0:
            print("Phuong trinh vo so nghiem")
        else:
            print("Phuong trinh vo nghiem")
    else:
        print("Phuong trinh co nghiem x =", -c / b)
else:
    delta = b * b - 4 * a * c

    if delta < 0:
        print("Phuong trinh vo nghiem trong tap so thuc")
    elif math.isclose(delta, 0.0, abs_tol=1e-12):
        print("Phuong trinh co nghiem kep x =", -b / (2 * a))
    else:
        x1 = (-b + math.sqrt(delta)) / (2 * a)
        x2 = (-b - math.sqrt(delta)) / (2 * a)
        print("Phuong trinh co 2 nghiem phan biet:")
        print("x1 =", x1)
        print("x2 =", x2)
