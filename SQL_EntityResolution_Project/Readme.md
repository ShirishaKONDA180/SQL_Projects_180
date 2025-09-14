📌 Overview

This is the explanation video how did i solved this exercise 
https://drive.google.com/file/d/16N5jdVgblJl5MOLGMHqeKKtjz8BPALCX/view?usp=drive_link

This project demonstrates how to solve an Entity Resolution (Record Linkage) problem using SQL and data normalization techniques. Entity Resolution is the process of identifying which records from different datasets refer to the same real-world entity, even when the data contains inconsistencies such as spelling variations, missing fields, or formatting differences.

I designed this project to showcase my skills in SQL, data quality checks, normalization, and fuzzy matching.

📊 Problem Statement

We are given two datasets (A and B) containing company information:

1. Company Name

2. Address

3. Website

4. Phone Number

Some companies appear in both datasets but with slight variations. The goal is to:

Identify which records from Dataset A and Dataset B refer to the same company.

Describe the matching logic (normalization, fuzzy matching, field weighting).

Suggest how to scale the approach to millions of records.
🛠️ Approach
1. Normalization

Convert all company names to lowercase and trim spaces.

Standardize suffixes (e.g., "Corp", "Corporation", "Inc.", "LLC").

Clean phone numbers by removing special characters.

Normalize addresses (St. → Street, Rd. → Road).

2. Matching Logic

Company Name: Fuzzy match using LEVENSHTEIN() or SOUNDEX().

Website: Exact/partial domain match.

Phone Number: Exact match after cleaning.

Address: Standardized comparison with fuzzy scoring.

3. Field Weighting

Website: High weight

Phone: High weight

Address: Medium weight

Name: Fuzzy score + suffix cleanup

✅ Sample Matches Identified

Acme Corp ↔ Acme Corporation

Beta Solutions Inc ↔ Beta Sol. Inc

Zelda Properties ↔ Zelda Properties

Roger That Inc. ↔ Roger That LLP

Fox Tot ↔ Fox Trot

🚀 Scaling to Millions of Records

To scale beyond small datasets:

I would Use blocking techniques (e.g., only compare companies in the same city or same phone prefix).

Implement parallel fuzzy matching with Apache Spark + Python (Dedupe, FuzzyWuzzy, or RapidFuzz).

Store intermediate results in a cloud database (BigQuery, Snowflake, or AWS Redshift).

Maintain a golden record master table for resolved entities.

📈 Skills Highlighted

SQL data cleaning & transformation

Fuzzy string matching (LEVENSHTEIN, SOUNDEX)

Data quality rules & field weighting

Designing scalable entity resolution pipelines

📌 Next Steps

Expand matching logic with Python + SQL hybrid approach.

Demonstrate scaling with a PySpark implementation.

Automate entity resolution workflow using CI/CD pipelines.

👤 Author: Shirisha
📧 Contact: shirishakonda.dev@gmail.com
