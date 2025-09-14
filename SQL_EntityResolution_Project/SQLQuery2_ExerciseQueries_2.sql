/* Persisted computed coulumns */

/*-------------------------DATASET_A-------------------------------------------------*/
begin transaction;

 Alter table DatasetA
 Add NormNameA As 
 Left(lower(
  replace(replace(replace(REPLACE(CompanyNameA, '.',''),'Inc',''),'LLC',''),'corp','')),255 )Persisted;


Alter table DatasetA
 Add NormPhoneA As
 Left(Replace(replace(replace(replace(PhoneNumberA,'(',''),')',''),'-',''),' ',''),50) Persisted;


Alter table DatasetA
 Add NormWebA As
Left(Lower(Replace(replace(replace(WebsiteA,'www.',''),'.com',''),'.io','')),255) Persisted;

ROLLBACK;

create index IX_NameA ON DatasetA(NormNameA);
create index IX_PhoneA ON DatasetA(NormPhoneA);
create index IX_WebA ON DatasetA(NormWebA);

/*-------------------------DATASET_B-------------------------------------------------*/
begin transaction;

 Alter table DatasetB
 Add NormNameB As 
 Left(lower(
  replace(replace(replace(REPLACE(replace(CompanyNameB,'.',''),'Inc',''),'LLP',''),'Corporation',''),'Sol','Solutions')),255 )Persisted;

Alter table DatasetB
 Add NormPhoneB As
 Left(Replace(replace(replace(replace(PhoneNumberB,'(',''),')',''),'-',''),' ',''),50) Persisted;


Alter table DatasetB
 Add NormWebB As
Left(Replace(replace(replace(replace(WebsiteB,'www.',''),'.com',''),'.co',''),'.uk',''),255) Persisted;

create index IX_NameB ON DatasetB(NormNameB);
create index IX_PhoneB ON DatasetB(NormPhoneB);
create index IX_WebB ON DatasetB(NormWebB);


/*______Matching condition to find the common records__________*/

SELECT a.NormNameA,a.CompanyNameA,b.CompanyNameB, a.addressA,a.WebsiteA,a.PhoneNumberA
FROM DatasetA a
JOIN DatasetB b
  ON a.NormPhoneA = b.NormPhoneB
     OR SOUNDEX(a.NormNameA) = SOUNDEX(b.NormNameB);

