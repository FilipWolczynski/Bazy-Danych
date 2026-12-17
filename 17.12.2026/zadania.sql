
#zadanie1
SELECT 
    k.pelna_nazwa,
    a.ulica,
    CHAR_LENGTH(a.ulica) AS dlugosc_ulicy,
    LEFT(a.ulica, 5) AS pierwsze_5_liter
FROM klienci k
JOIN adresy a ON k.id_klienta = a.id_klienta;


SELECT 
    k.skrocona_nazwa,
    ta.nazwa AS typ_adresu
FROM klienci k
LEFT JOIN adresy a ON k.id_klienta = a.id_klienta
LEFT JOIN typy_adresow ta ON a.id_typu_adresu = ta.id_typu_adre


SELECT 
    p.nazwa AS nazwa_produktu,
    kat.nazwa AS nazwa_kategorii,
    LEFT(p.nazwa, 3) AS pierwsze_3_znaki
FROM produkty p
JOIN kategorie kat ON p.id_kategorii = kat.id_kategorii;


SELECT DISTINCT 
    p.nazwa,
    p.opis
FROM produkty p
JOIN pozycje_zamowien pz ON p.id_produktu = pz.id_produktu;



#zadanie2
SELECT 
    k.pelna_nazwa,
    z.numer_zamowienia,
    z.data_zamowienia,
    DATEDIFF(CURDATE(), z.data_zamowienia) AS dni_od_zamowienia
FROM klienci k
JOIN zamowienia z ON k.id_klienta = z.id_klienta
WHERE z.status NOT IN ('Zwrocone', 'Zamkniete');

SELECT 
    numer_zamowienia,
    data_zamowienia,
    DATE_ADD(data_zamowienia, INTERVAL 14 DAY) AS termin_platnosci
FROM zamowienia;


SELECT 
    p.imie,
    p.nazwisko,
    p.data_zatrudnienia,
    DAYNAME(p.data_zatrudnienia) AS dzien_tygodnia,
    d.nazwa AS nazwa_dzialu
FROM pracownicy p
LEFT JOIN dzialy d ON p.id_dzialu = d.id_dzialu;

SELECT 
    k.pelna_nazwa,
    DATEDIFF(MAX(z.data_zamowienia), MIN(z.data_zamowienia)) AS roznica_dni
FROM klienci k
LEFT JOIN zamowienia z ON k.id_klienta = z.id_klienta
GROUP BY k.id_klienta, k.pelna_nazwa;

#zadanie3
SELECT 
    k.skrocona_nazwa,
    GROUP_CONCAT(CONCAT(a.ulica, ', ', a.kod_pocztowy, ' ', a.miasto) SEPARATOR '; ') AS lista_adresow
FROM klienci k
LEFT JOIN adresy a ON k.id_klienta = a.id_klienta
GROUP BY k.id_klienta, k.skrocona_nazwa;

SELECT 
    CONCAT(
        miasto, 
        ': ', 
        GROUP_CONCAT(DISTINCT LEFT(kod_pocztowy, 2) ORDER BY LEFT(kod_pocztowy, 2) SEPARATOR ', ')
    ) AS miasto_i_prefiksy
FROM adresy
GROUP BY miasto;


SELECT 
    CONCAT(p.nazwisko, ' ', p.imie) AS pracownik,
    d.nazwa AS dzial,
    DATEDIFF(CURDATE(), p.data_zatrudnienia) AS dni_od_zatrudnienia
FROM pracownicy p
LEFT JOIN dzialy d ON p.id_dzialu = d.id_dzialu;

SELECT 
    CONCAT(k.pelna_nazwa, ' - ', k.skrocona_nazwa) AS klient,
    GROUP_CONCAT(RIGHT(z.numer_zamowienia, 3) ORDER BY z.numer_zamowienia SEPARATOR ', ') AS ostatnie_cyfry_zamowien
FROM klienci k
LEFT JOIN zamowienia z ON k.id_klienta = z.id_klienta
GROUP BY k.id_klienta, k.pelna_nazwa, k.skrocona_nazwa;

SELECT 
    imie,
    nazwisko,
    CONCAT(
        LOWER(LEFT(imie, 3)),
        UPPER(RIGHT(nazwisko, 4)),
        CHAR_LENGTH(imie) + CHAR_LENGTH(nazwisko)
    ) AS haslo
FROM pracownicy;
