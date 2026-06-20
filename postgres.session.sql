--Kérdés..
Select * FROM hallgatok

--Listázzuk ki a Tatai hallgatók adatait.

Select * 
FROM hallgatok 
WHERE telepules = 'Tata'

--Hány hallgato van a rendszerben
Select COUNT(*) AS 'Hallgatok száma'
FROM hallgatok

--Készítsen statisztikát ami tantárgyi követelmény típúsuként megjeleníti a tantárgyak számat.

Select tkov, COUNT(tkov) AS 'Követelmény'
FROM tantargyak
GROUP BY tkov

--Listázzuk ki Zsuzsa keresztnevű hallgatókat
Select * FROM hallgatok
WHERE nev LIKE '%Zsuzsa'

--Hányszor utóvizsgáznak a hallgatók
--Hány olyan sor van ami nem nulla

Select COUNT(uv) FROM jegyek
WHERE uv <> 0

--Készítsen statisztikát, amely az egyes
-- képzésben résztvevő hallgatók számát mutatja

CASE 
  WHEN
  THEN
  ELSE
END

Select CASE kforma
	WHEN 1 THEN 'BSC'
	WHEN 2 THEN 'MSC'
	WHEN 3 THEN  'PHD'
	ELSE 'Kódhiba'
	END AS 'Képzési forma', 
	COUNT(*) AS 'Hallgatók száma'
FROM hallgatok
GROUP BY kforma

--Kérdezze le az egyes halgatók nevét neptun kódját és jegyünek egyszerű számtani átlagát átlag szerinti csökkenő sorrendben

Select nev, j.neptun, AVG(CAST(jegy AS float)) AS 'Átlag'
FROM jegyek j 
INNER JOIN hallgatok h 
ON j.neptun = h.neptun
GROUP BY nev, j.neptun
ORDER BY 3 DESC

--adott halgato adott targybol

Select nev, j.neptun, SUM(CAST(jegy AS float) * kredit) / SUM(kredit) AS 'Átlag'
FROM jegyek j, hallgatok h, tantargyak t
WHERE j.neptun = h.neptun AND j.tkod = t.tkod AND
UV=(SELECT MAX(UV) FROM jegyek j2 
	WHERE j2.neptun = j.neptun AND j2.tkod=j.tkod)
GROUP BY nev, j.neptun
ORDER BY 3 desc

--Hány halgató vizsgázott le

Select COUNT(DISTINCT(neptun)) as 'V száma'
FROM jegyek

--Hallgató nevet a hallgató teljes címét
CREATE VIEW cimek AS 
Select nev, irsz +' ' + telepules + ' ' + utca AS 'Hallgató címe'
FROM hallgatok

--Kérdezzük le azon hallgatók listáját akik egyetlen tárgyból sem szereztek jegyet

SELECT *
FROM hallgatok
WHERE neptun NOT IN (SELECT neptun FROM jegyek)

SELECT *
FROM hallgatok h LEFT JOIN jegyek j ON h.neptun = j.neptun
WHERE j.neptun is NULL