import csv

with open('Publikacje.csv', encoding='utf-8') as f:
    reader = csv.reader(f)
    next(reader)
    for id_, tytul, rok, autorzy, punkty in reader:
        tytul = tytul.replace("'", "''")
        print(f"INSERT INTO publikacje VALUES ({id_}, '{tytul}', {rok}, {autorzy}, {punkty});")
