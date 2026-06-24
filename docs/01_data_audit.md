# Data Audit Report

## Project

Zomato Order & Restaurant Analysis

---

## Audit Objective

The purpose of this audit was to validate the quality, completeness, and consistency of Zomato order and restaurant datasets before performing SQL analysis and Power BI reporting.

---

## Source Datasets

### Dataset 1: Zomato_Orders.csv

Contains transactional order-level information including:

* Order ID
* Restaurant ID
* Customer City
* Order Amount
* Order Date
* Ratings

### Dataset 2: Zomato_Restaurants.csv

Contains restaurant-level information including:

* Restaurant ID
* Restaurant Name
* Area
* City
* Cuisine Information
* Average Rating

---

## Data Quality Checks Performed

### 1. Data Import Validation

* Successfully imported both CSV datasets into SQL environment.
* Verified row counts after loading.
* Confirmed successful table creation.

### 2. Duplicate Record Check

* Checked for duplicate Order IDs and Restaurant IDs.
* Removed or validated duplicate records where necessary.
* Ensured transactional integrity before analysis.

### 3. Missing Value Assessment

* Identified missing or blank values across key columns.
* Reviewed rating, city, and sales-related fields.
* Applied appropriate handling to preserve analytical accuracy.

### 4. Data Type Validation

Validated and standardized:

| Field Type   | Validation     |
| ------------ | -------------- |
| IDs          | Integer / Text |
| Dates        | Date format    |
| Sales Amount | Numeric        |
| Ratings      | Decimal        |
| City & Area  | Text           |

### 5. Consistency Checks

Verified:

* Restaurant IDs matched across both datasets.
* City and area values followed consistent naming conventions.
* Sales and order metrics aligned with business requirements.

### 6. Business Rule Validation

Confirmed:

* Order amounts were non-negative.
* Restaurant identifiers were unique.
* Rating values remained within expected business ranges.

---

## Audit Outcome

The datasets successfully passed data quality validation and were approved for SQL-based analysis and Power BI dashboard development.

### Key Outcomes

* Data successfully imported and validated.
* Duplicate and missing value checks completed.
* Data types standardized.
* Referential consistency verified.
* Dataset approved for business intelligence reporting.

Status: PASSED
