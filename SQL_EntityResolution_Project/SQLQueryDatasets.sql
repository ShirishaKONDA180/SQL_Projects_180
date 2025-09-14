CREATE TABLE DatasetA (
    CompanyNameA VARCHAR(255),
    addressA VARCHAR(255),
    WebsiteA VARCHAR(255),
    PhoneNumberA VARCHAR(50)
);

INSERT INTO DatasetA VALUES
('Echo Echo Inc.', '475 Main Street, Springfield', 'echoecho.com', '(800) 867-5309'),
('Acme Corp', '123 Elm St, NY', 'www.acmecorp.com', '(555) 123-4567'),
('Zelda Properties', '200 Link Avenue, Santa Fe', NULL, '(555) 765-4321'),
('Beta Solutions Inc', '456 Oak Ave, SF', 'www.betasol.com', '(555) 987-6543'),
('Gamma LLC', '789 Pine Rd, LA', 'www.gamma.io', '(555) 111-2222'),
('Roger That Inc.', '1000 River Road, Boston', 'roger.com', NULL),
('Fox Tot', NULL, 'foxtrotdance.com', '(800) 823-1990');

CREATE TABLE DatasetB (
    CompanyNameB VARCHAR(255),
    addressB VARCHAR(255),
    WebsiteB VARCHAR(255),
    PhoneNumberB VARCHAR(50)
);

INSERT INTO DatasetB VALUES
('Acme Corporation', '123 Elm Street, New York', 'acmecorp.com', '555-123-4567'),
('Beta Sol. Inc', '456 Oak Avenue, SF', 'betasol.com', '5559876543'),
('Delta Group', '321 Maple St, Chicago', 'www.deltagrp.com', '(555) 333-4444'),
('Echo Echo Inc.', '99 Royal Way, London', 'echoecho.co.uk', NULL),
('Fox Trot', NULL, 'foxtrotdance.com', '(800) 823-1990'),
('Roger That LLP', '1000 Rver Rd., Boston', 'rogerllp.com', NULL),
('Zelda Properties', '100 Princess Street, Santa Fe', NULL, '(555) 7654-321');


select * from DatasetA
select * from DatasetB



/*
step-1: creating tables
step-2: Inserting sample data
step-3: Normalizing values (company names,phone numbers, websites)
step-4: Matching logic (Ex: fuzzy matching, normalization, field weighting)
step-5: Returning matched pairs
*/
