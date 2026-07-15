CREATE TABLE aqibydayandstate AS
SELECT *
FROM read_csv_auto("C:\Users\DELL\data-analytics-projects\air-purifier-fit-analysis\data\day-wise-state-wise-air-quality-index-aqi-of-major-cities-and-towns-in-india.csv");

CREATE TABLE diseasesanddeaths AS
SELECT *
FROM read_csv_auto("C:\Users\DELL\data-analytics-projects\air-purifier-fit-analysis\data\master-data-state-district-and-disease-wise-cases-and-death-reported-due-to-outbreak-of-diseases-as-per-weekly-reports-under-idsp.csv", encoding='cp1252');

CREATE TABLE vehiclesbystate AS
SELECT *
FROM read_csv_auto("C:\Users\DELL\data-analytics-projects\air-purifier-fit-analysis\data\master-data-state-vehicle-class-and-fuel-type-wise-total-number-of-vehicles-registered-in-each-month-in-india.csv", all_varchar = true,
    sample_size = -1,
    ignore_errors = true);

CREATE TABLE populationprojection AS
SELECT *
FROM read_xlsx("C:\Users\DELL\data-analytics-projects\air-purifier-fit-analysis\data\population-projection-of-india-state-and-gender-wise-yearly-projected-urban-population-2011-2036.xlsx");

CREATE TABLE citypopulation2024 AS
SELECT *
FROM read_csv_auto("C:\Users\DELL\data-analytics-projects\air-purifier-fit-analysis\data\india_census_2024.csv");