select * from DatasetA;
select * from DatasetB;

select * from NormalizedA
select * from NormalizedB

/*DATASET--A*/
CREATE VIEW NormalizedA as
select companyNameA,addressA,websiteA,phoneNumberA,
lower(
  replace(replace(replace(REPLACE(CompanyNameA, '.',''),'Inc',''),'LLC',''),'corp','')
)as NormalizedNameA,
Replace(replace(replace(replace(PhoneNumberA,'(',''),')',''),'-',''),' ','')as NormalizedPhoneA,

/*Replace(translate(phonenumberA,'()- ','    '),' ','') as PhonesA, //using translate() and replace() we can clean the phone number easily  */ 

Replace(replace(replace(WebsiteA,'www.',''),'.com',''),'.io','') as NormalizedWebA

/*Replace(Replace(Replace(Replace(addressA,'St,','Street'),'Ave,','Avenue'),'Rd,','Road'),',','') as NormalizedAddressA */
from DatasetA;

select * from NormalizedA

drop view NormalizedA


/*DATASET--B*/
CREATE VIEW NormalizedB as
select companyNameB,addressB,websiteB,phoneNumberB,
lower(
  replace(replace(replace(REPLACE(replace(CompanyNameB,'.',''),'Inc',''),'LLP',''),'Corporation',''),'Sol','Solutions')
)as NormalizedNameB,
Replace(replace(replace(replace(PhoneNumberB,'(',''),')',''),'-',''),' ','')as NormalizedPhoneB,
/*Replace(translate(phonenumberB,'()- ','    '),' ','') as PhonesB, //using translate() and replace() we can clean the phone number easily  */ 
Replace(replace(replace(replace(WebsiteB,'www.',''),'.com',''),'.co',''),'.uk','') as NormalizedWebB
/*Replace(Replace(Replace(Replace(addressB,'St,','Street'),'Ave,','Avenue'),'Rd,','Road'),',','') as NormalizedAddressB */
from DatasetB;

select * from NormalizedB

drop view NormalizedB

select * from NormalizedA
select * from NormalizedB




SELECT a.NormalizedNameA,a.CompanyNameA, b.companyNameB,a.addressA,a.websiteA,a.phonenumberA
FROM NormalizedA a
JOIN NormalizedB b
  ON a.NormalizedPhoneA = b.NormalizedPhoneB
  OR a.NormalizedWebA = b.NormalizedWebB
     OR SOUNDEX(a.NormalizedNameA) = SOUNDEX(b.NormalizedNameB);


















/*
drop table if exists final_result;
create table final_result(CompanyNameA Varchar(100), CompanyNameB Varchar(100));

Insert into final_result 
SELECT a.NormalizedNameA, b.NormalizedNameB
FROM NormalizedA a
JOIN NormalizedB b
  ON a.NormalizedPhoneA = b.NormalizedPhoneB
     OR SOUNDEX(a.NormalizedNameA) = SOUNDEX(b.NormalizedNameB);

select * from final_result; */


