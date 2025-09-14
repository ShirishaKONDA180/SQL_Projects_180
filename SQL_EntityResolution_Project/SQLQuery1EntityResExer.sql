SELECT b.CompanyNameB, b.addressB,b.WebsiteB
FROM DatasetA a
JOIN DatasetB b
  ON a.NormPhoneA = b.NormPhoneB
     OR SOUNDEX(a.NormNameA) = SOUNDEX(b.NormNameB);


Insert into final_result2 
SELECT a.NormalizedNameA, b.NormalizedNameB
FROM NormalizedA a
JOIN NormalizedB b
  ON a.NormalizedPhoneA = b.NormalizedPhoneB
     OR SOUNDEX(a.NormalizedNameA) = SOUNDEX(b.NormalizedNameB);

select * from final_result;


select * from DatasetA;
select * from DatasetB;









/*
DROP INDEX IX_NameA ON DatasetA;
DROP INDEX IX_PhoneA ON DatasetA;
DROP INDEX IX_WebA ON DatasetA;

DROP INDEX IX_NameB ON DatasetB;
DROP INDEX IX_PhoneB ON DatasetB;
DROP INDEX IX_WebB ON DatasetB;



ALTER TABLE DatasetA
DROP COLUMN NormNameA;
ALTER TABLE DatasetA
DROP COLUMN NormPhoneA;
ALTER TABLE DatasetA
DROP COLUMN NormWebA;

ALTER TABLE DatasetB
DROP COLUMN NormNameB;
ALTER TABLE DatasetB
DROP COLUMN NormPhoneB;
ALTER TABLE DatasetB
DROP COLUMN NormWebB; */