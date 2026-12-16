-- 1. 
A 
ŞƏHƏR    RAYON 
Bakı     Xətayi
Sumqayıt 11 Mikra Rayon 
Bakı     Yasamal
Bakı     Suraxanı
Gəncə    Nizami
Sumqayıt 12 Mikra Rayon
Gəncə    Kəpəz
Sumqayıt 13 Mikra Rayon 
Xaçmaz   Xudat


B 
ŞƏHƏR     QƏSƏBƏ 
Bakı       Bakıxanov 
Sumqayıt   Hacı Zeynalabdin Tağıyev 
Sumqayıt   Corat
Bakı       Ələt 
Sumqayıt   Saray
Bakı       Müşfiq
Bakı       Zabrat
Gəncə      Gülüstan
Gəncə      Yeni Gəncə
Gəncə      Bağban
Minqəçevir Nur

Yuxarıdakı A və B cədvəllərini birləşdirdikdə(ortaq sütun ŞƏHƏR sütunu olacaq) hansı məlumatlar(sətirlər) ekranda çıxmalıdırsa 
həmin məlumatları yazın. Sorğu yazılmamalıdır.

Inner Join 
her ikisinde ortaq olanlar cixacaq (Bakı Sumqayıt Gəncə)
Left Join 
burada A cedvelinin hamisi gelecek B cedvelinden ise ortaq Seherlerin qesebeleri gelir


Right Join 
Burada B cedveli tam çıxır A cedvelinde uyğun olanlar gelir

Full Join 
A və B tam olaraq Çıxır

-- 2. 
Products 
Name      Description   Date
Kredit    İstehlak      14.02.2024 
Account   Cari          15.02.2024
Depozit   2 illik       17.03.2024 
Kart      Debit         19.03.2024 


Transactions
TrId           TrDescription              Amount      TrDate
10000      Müqavilə kredit üzrə ödənişi    250      19.04.2024 14:17:25
10001      Cari hesaba mədaxil account     350      10.04.2024 19:05:36
10002      Depozit məbləğinin artırılması  500      20.04.2024 14:17:25

Products və Transactions cədvəllərini birləşdirin.  
Select p.*, 
       t.*
From Products p
Join Transactions t 
    ON lower(t.TrDescription)= lower(p.Name)
WHERE lower(t.TrDescription) LIKE '%kredit%' 
   OR lower(t.TrDescription) LIKE '%account%' 
   OR lower(t.TrDescription) LIKE '%depozit%'



-- 3. İşçilərin employee_id -si, adı, soyadı, işlədikləri departament(department_id) tabe olduqları manager -i(manager_id), tabe
--    olduqları menecerin adı, tabe olduqları menecerin soyadı,  tabe olduqları menecerin departamenti(department_id) haqqında 
--    məlumatları formalaşdıran sorğunu yazın. Bundan başqa menecerləri fərqli departamentdə işləyən məlumatlar ekrana əks 
--    olunmalıdır.
select e.employee_id,
       e.first_name, 
       e.last_name,
       e.department_id,
       e.manager_id,
       m.first_name as menecer_ad,
       m.last_name as menecer_soyad,
       m.department_id
from employees e
Join employees m ON e.manager_id=m.employee_id
where e.department_id<>m.department_id
-- 4. Aşağıdakı sorğu ilə eyni nəticəni qaytaran sorğunu yazın.
     
     select  employee_id, 
             emp.first_name, 
             emp.last_name, 
             his.end_date
        from employees emp natural
        join job_history his;
 -----------       
        
select       e.employee_id, 
             e.first_name, 
             e.last_name, 
             his.end_date
        from employees e 
inner join job_history his ON his.employee_id=e.employee_id 
      and e.department_id=his.department_id
      and e.job_id=his.job_id

-- 5. Aşağıdakı cədvəllərdən qeyd olunan məlumatları ekrana çıxartmaq tələb olunur. Müştəri nömrəsini, ad, soyad, ata adı, şəxsiyyət vəsiqəsinin seriyası, şəxsiyyət vəsiqəsinin 
--    nömrəsi,  telefon nömrəsi(telefon nömrəsinin qarşısındakı ölkə kodunu yığışdıraraq ancaq nömrəni ekrana çıxardın), etdiyi tranzaksiyanın məbləği, etdiyi tranzaksiyanın tarixi 
--    və iban  haqqında məlumatlar ekrana çıxmalıdır. Ancaq aktiv müştərilərin məlumatları əks olunmalıdır. Bundan başqa müştərilərin bütün məlumatları ekranda əks olunmalıdır. 
--    Yəni hər hansı telefonu və tranzaksiya edib etməməsindən asılı olaraq.  

 
       
      CUST_INFORMATION
      _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
     |       |       |             |           |               |           |         |
     |CUST_NO|	NAME |  SURNAME    | PATRONYMIC| DCM_SERIAL_NO | DCM_NO	   | STATUS  |
     |_ _ _ _|_ _ _ _|_ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _|
     | 11016 | Azər  | Məmmədov	   |  Ehtiram  |     AZE       | 123654	   |    A    |
     |_ _ _ _|_ _ _ _|_ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _|  
     | 11017 | Asəf  | Ələkbərov   |  Bilal    |     AZE       | 65287	   |    A    |
     |_ _ _ _|_ _ _ _|_ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _|
     | 11018 | Vüsal | Hadıyev	   |  Sadıq    |     AZE       | 917863781 |	A    | 
     |_ _ _ _|_ _ _ _|_ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _|
     | 11019 | Mədinə| Məmədyarova |  Salam    |     AZE       | 863179	   |    P    |
     |_ _ _ _|_ _ _ _|_ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _ _ _ _|_ _ _ _ _ _|_ _ _ _ _|

     cust_no – hər müştəri üçün unikal dəyərləri saxlayır
     name – müştərinin adı
     surname -müştərinin soyadı
     patronymic -müştərinin ata adı
     dcm_serial_no -şəxsiyyət vəsiqəsinin seriyası
     dcm_no -şəxsiyyət vəsiqəsinin nömrəsi
     status -müştərinin aktiv olub -olmamasını bildirir(A -aktiv, P -passiv)

    PHONE_NUMBER
    _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _  
   |                 |               |
   |dcm_serial_no_id |	phone_number |
   |_ _ _ _ _ _ _ _ _|_ _ _ _ _ _ _ _| 
   |  AZE123654	     | +994555874766 |
   |_ _ _ _ _ _ _ _ _|_ _ _ _ _ _ _ _| 
   |  AZE5287	     | +994504194066 |
   |_ _ _ _ _ _ _ _ _|_ _ _ _ _ _ _ _|  
   |  AZE917863781   | +994705874766 |
   |_ _ _ _ _ _ _ _ _|_ _ _ _ _ _ _ _|
   |  AZE11019	     | +994504561232 |
   |_ _ _ _ _ _ _ _ _|_ _ _ _ _ _ _ _| 

   dcm_serial_no - şəxsiyyət vəsiqəsinin seriyası və nömrəsi haqqında məlumatları birləşdirilmiş şəkildə saxlayır.
   phone_number - müştərinin telefon nömrəsi haqqında məlumatları saxlayır.

   TRANSACTION
   _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _  
  |                 |         |                     | 
  |     iban	    | amount  |	transaction_date    |
  |_ _ _ _ _ _ _ _ _|_ _ _ _ _|_ _ _ _ _ _ _ _ _ _ _| 
  | AZN944110162245 |	150   |	15.02.2022 14:05:22 |
  |_ _ _ _ _ _ _ _ _|_ _ _ _ _|_ _ _ _ _ _ _ _ _ _ _| 
  | USD844110179865 |	235   |	17.08.2022 10:05:22 | 
  |_ _ _ _ _ _ _ _ _|_ _ _ _ _|_ _ _ _ _ _ _ _ _ _ _|  
  | GPB928110183792 |	278   |	20.09.2022 12:05:22 |
  |_ _ _ _ _ _ _ _ _|_ _ _ _ _|_ _ _ _ _ _ _ _ _ _ _| 

  iban -müştərinin hesabı(yeddinci simvol daxil olmaqla sonrakı 5 simvol customer_no dur)
  amount -etdiyi tranzaksiyanın məbləği
  transaction_date -etdiyi tranzaksiyanın tarixi
  
  select c.name,
         c.surname,
         c.patronymic,
         c.dcm_serial_no,
         c.dcm_no,
         p.phone_number,
         t.amount,
         t.transaction_date,
         substr(t.iban,7,5)
from cust_information c
Left Join transaction t on substr(t.iban,7,5)=c.cust_no
Left Join phone_number p on substr(p.dcm_serial_no_id,3)=c.dcm_no
-- 6. 
Müştərilər (Customers)

Id	Name
100	Famil
200	Eldar
300	Leyla

Kredit növləri (Loan_type)

Package_Id	loan_type_name
1	İstehlak Krediti
2	Mənzil Krediti
3	Avtomobil Krediti

Yuxarıdakı cədvəllərdən istifadə edərək hər bir müştərinin hansı kreditləri ala biləcəyini göstərmək üçün sorğu yazın.

select c.id
       c.name,
       L.loan_type_name
from customers c
Cross Join Loan_type L
