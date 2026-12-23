"""Create the made-up inventory data used in this project.

The data is random but always the same (fixed seed).
Mistakes are added on purpose, so there is something real to clean.
"""
from datetime import date, timedelta
from pathlib import Path
import csv
import random

random.seed(42)
OUT = Path(__file__).resolve().parent.parent / "data"

# id, name, category, price, usual demand, share of demand normally in stock
PRODUCTS = [
    (1, "Wireless Keyboard", "Accessories", 34.95, 46, 1.02),
    (2, "Ergonomic Mouse", "Accessories", 29.95, 58, 0.93),
    (3, "Laptop Stand", "Accessories", 39.50, 40, 1.10),
    (4, "USB-C Docking Station", "Accessories", 149.00, 32, 0.66),
    (5, "Webcam HD", "Video", 69.00, 36, 0.97),
    (6, "Noise-Cancelling Headset", "Audio", 119.00, 44, 0.74),
    (7, "Desk Speaker", "Audio", 54.95, 28, 1.08),
    (8, "Conference Microphone", "Audio", 89.00, 18, 0.95),
    (9, "24-inch Monitor", "Screens", 179.00, 26, 0.88),
    (10, "27-inch Monitor", "Screens", 289.00, 22, 0.71),
    (11, "Portable Monitor", "Screens", 199.00, 16, 1.04),
    (12, "Monitor Arm", "Furniture", 79.00, 24, 0.98),
    (13, "Desk Lamp", "Furniture", 32.50, 34, 1.15),
    (14, "Sit-Stand Desk", "Furniture", 419.00, 12, 0.80),
    (15, "Office Chair", "Furniture", 249.00, 18, 0.86),
    (16, "Footrest", "Furniture", 27.95, 20, 1.20),
    (17, "Phone Charger", "Power", 19.95, 62, 0.99),
    (18, "Power Bank", "Power", 44.95, 38, 0.90),
    (19, "Extension Cable", "Power", 14.95, 50, 1.12),
    (20, "Video Light", "Video", 49.00, 14, 1.05),
]
OLD_IDS = {7: 21, 11: 22}          # these products had another ID in the past
SEASON = [1.05, .95, .95, .92, .9, .88, .8, .85, 1.1, 1.08, 1.2, 1.3]
START, END = date(2024, 1, 2), date(2026, 11, 30)

rows, order_id, day = [], 100001, START
while day <= END:
    if day.weekday() < 6:                              # closed on Sunday
        for p in random.sample(PRODUCTS, random.choice([0, 1, 2, 3, 4, 5])):
            pid, _, _, _, usual, stock = p
            growth = 1 + 0.08 * (day - START).days / 365
            demand = max(1, round(random.gauss(usual, usual * .18) * SEASON[day.month - 1] * growth))
            if pid == 5 and day >= date(2026, 8, 1):   # webcam stock drops in autumn 2026
                stock = 0.52
            available = max(0, round(demand * random.gauss(stock, .12)))
            if pid in OLD_IDS and day < date(2024, 9, 1):
                pid = OLD_IDS[pid]
            rows.append([order_id, day.strftime("%d-%m-%Y"), pid, available, demand])
            order_id += 1
    day += timedelta(days=1)

# Add mistakes on purpose. No row gets two mistakes.
picked = random.sample(range(len(rows)), 58)
for i in picked[:15]:
    rows[i][2] = ""                                    # product ID is missing
for i in picked[15:23]:
    rows[i][4] = "n/a"                                 # demand is not a number
for i in picked[23:33]:
    rows[i][3] = -abs(int(rows[i][3]) or 5)            # stock below zero
for i in sorted(picked[33:], reverse=True):
    rows.insert(i + 1, list(rows[i]))                  # same row entered twice


def save(name, header, data):
    with open(OUT / name, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(header)
        w.writerows(data)


OUT.mkdir(exist_ok=True)
save("inventory_raw.csv", ["order_id", "order_date", "product_id", "availability", "demand"], rows)
names = {2: " Ergonomic Mouse", 9: "24-inch Monitor  ", 15: " Office Chair "}   # extra spaces
save("products.csv", ["product_id", "product_name", "category", "unit_price"],
     [[p[0], names.get(p[0], p[1]), p[2], f"{p[3]:.2f}"] for p in PRODUCTS])
save("product_id_map.csv", ["old_product_id", "new_product_id"], [[v, k] for k, v in OLD_IDS.items()])
print(len(rows), "raw rows saved")
