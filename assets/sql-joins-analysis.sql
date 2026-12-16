*********************************************HƏR BİRİNİZƏ UĞURLAR******************************


--1)Ən son işə qəbul olan 5 işçi haqqında məlumatları göstərən sorğu yazın.
select * from employees
order by hire_date desc
fetch next 5 rows only

--2) Məlumatında iki dəfə dəyişiklik olan əməkdaşların məlumatlarını ekrana çıxardan sorğu yazın.(Cədvəl job_historySELECT employee_id
select employee_id,
       count(*)
from job_history
group by employee_id
having count(*)=2

--3) employees cədvəlindəki işçilərin iş stajına görə qruplarını müəyyən edən və hər bir qrupda neçə işçinin olduğunu təyin edən sorğunu yazın.
     iş stajına görə məlumtları üç qrupa ayırmaq lazımdı və aşağıda qeyd olunub.
     16 il daxil olmaqla ondan az stajı olanlar
     17 - 22 il stajı olanlar
     22 ildən artıq stajı olanlar
     
select case when months_between(sysdate,hire_date)/12<=16 then '16 ilə qədər'
             when months_between(sysdate,hire_date)/12>22  then ' 22 ilden artiq'
             else '17-22 arasi' 
             end as kateqoriya,
             count(*)
from employees
group by case when months_between(sysdate,hire_date)/12<=16 then '16 ilə qədər'
             when months_between(sysdate,hire_date)/12>22  then ' 22 ilden artiq'
             else '17-22 arasi' 
             end

--4) ExchangeRates
Currency  Amount      Type       Country           
  USD      1.6940      Buy        Azerbaijan
  USD      1.7025      Sell       Azerbaijan
  EUR      1.8394      Buy        Azerbaijan
  EUR      1.8823      Sell       Azerbaijan
  GBP      2.1308      Buy        Azerbaijan
  GBP      2.1902      Sell       Azerbaijan
  RUB      0.0159      Buy        Azerbaijan
  RUB      0.0189      Sell       Azerbaijan
  USD      29.1202     Buy        Turkey
  USD      20.130      Sell       Turkey
  EUR      31.9207     Buy        Turkey
  EUR      32.421      Sell       Turkey
  GBP      36.8745     Buy        Turkey
  GBP      37.915      Sell       Turkey
  RUB      0.0159      Buy        Turkey
  RUB      0.0189      Sell       Turkey
  USD      15.1202     Buy        Albania  
  USD      15.130      Sell       Albania
  EUR      19.9207     Buy        Albania
  EUR      20.421      Sell       Albania
  GBP      18.8745     Buy        Albania
  GBP      19.915      Sell       Albania
  RUB      0.0159      Buy        Albania 
  RUB      0.0189      Sell       Albania
  

ExchangeRates cədvəlindəki məlumatlara əsasən məlumatları aşağıdakı şəkildə əks etdirən sorğunu yazın.     
country     USD(Buy)  USD(Sell)   EUR(Buy)  EUR(Sell)   GBP(Buy)   GBP(Sell)  RUB(Buy)  RUB(Sell)    
Azerbaijan  1.6940     1.7025      1.8394    1.8823      2.1308     2.1902     0.0159     0.0189
Turkey      29.1202    20.130      31.9207   32.421      36.8745    37.915     0.0159     0.0189
Albania     15.1202    15.130      19.9207   20.421      18.8745    19.915     0.0159     0.0189

select country,
       max(case when Currency='USD' and type='Buy' then amount end) as "USD (Buy)"
       max(case when Currency='USD' and type='Sell' then amount end) as "USD (Sell)"
       max(case when Currency='EUR' and type='Buy' then amount end) as "EUR (Buy)"
       max(case when Currency='EUR' and type='Sell' then amount end) as "EUR (Sell)"
       max(case when Currency='GBP' and type='Buy' then amount end) as "GBP (Buy)"
       max(case when Currency='GBP' and type='Sell' then amount end) as "GBP (Sell)"  
       max(case when Currency='RUB' and type='Buy' then amount end) as "RUB (Buy)"
       max(case when Currency='RUB' and type='Sell' then amount end) as "Rub (Sell)"
from exchangerates
group by country
       

--5. Orders
     OrderId - hər sətir üçün unikal dəyərləri saxlayır
     CustomerId - müştərinin unikal identifikatoru
     OrderDate - Sifariş tarixi
     OrderAmount - Sifariş məbləği 

     Yuxarıdakı Orders cədvəlinə əsasən hər bir müştərinin ümumi məbləğini və sifarişlərinin orta məbləğini və sifarişlərinin sayını əldə edən sorğunu yazın. 

select customerid,
       sum(orderamount) as  Umumi_mebleg,
       avg(orderamount) as Orta_mebleg,
       count(orderid) as Say
from orders
       group by customerid
       
--6. Aşağıdakı kimi X cədvəli verilib.
İd      NAME
1         A
2         B
3         A
4         C
5       NULL
6         B
7         a
8         B
9       NULL
10        b

SELECT COUNT(*) "cavab 10", 
COUNT(NAME) "Cavab 8" ,
COUNT(DISTINCT NAME) "Cavab 5" 
FROM X;
Sorğusunun cavabı nədir?



--7. Aşağıdakı strukturda cədvəl və məlumatlara əsasən hər müştərinin hər ay üçün trakzaksiyaların sayını və tranzaksiya 
--   məbləğini hesablayan SQL sorğusu yazın.
Transactions
TrId      CustomerId      TrAmount     TrDate
1           10000           150      10.01.2024    
2           10001           50       12.01.2024 
3           10000           250      21.01.2024
4           10001           500      25.02.2024 
6           10001           600      27.02.2024
7           10000           450      03.04.2024
8           10000           635      06.04.2024 
9           10000           698      25.03.2024

select customerid,
       to_char(trdate,'mm-yyyy') as month
       count(*) as tranzaksiya_sayi
       sum(tramount) as tranzaksiya_meblegi
from transactions
       group by customerid, to_char(trdate,'mm-yyyy')
       order by to_char(trdate,'mm-yyyy')
