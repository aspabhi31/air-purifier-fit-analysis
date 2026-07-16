# Air Purifier Market Fit Analysis Using AQI Analytics

## Project Overview

Air pollution has become one of the most pressing environmental and public health challenges in India. Before investing in product development, **AirPure Innovations**, a fictional startup, wanted to understand whether there is a sustainable market for air purifiers and how their product should be positioned.

This project analyzes **Air Quality Index (AQI)**, **health**, **vehicle**, and **population** datasets to provide actionable business insights for product strategy, market expansion, and R&D planning.

This project was completed as part of the **Codebasics Resume Project Challenge**. Using **Power BI**, the dashboard integrates multiple datasets related to air quality, pollution, diseases, vehicles, electric vehicles, and demographics to answer real-world business questions.


## Business Objectives

The dashboard answers the following business questions:

### Primary Analysis

1. Which areas had the highest and lowest average AQI between December 2024 and May 2025?
2. Which pollutants are most prominent across the southern states of India after COVID-19 (2022 onwards)?
3. Does AQI improve during weekends compared to weekdays in Indian metro cities?
4. How many days did Bengaluru fall under each AQI category between March and May 2025?
5. Which two diseases were most commonly reported in each state over the last three years, and what was the corresponding average AQI?

---

### Secondary Analysis

1. Which age groups are most affected by air pollution?
2. Major competitors in the Indian air purifier market.
3. Relationship between city population and AQI.
4. Public awareness of AQI and its health implications.
5. Impact of recent Indian pollution control policies.

---

## Dashboard Features

- Interactive filters (State, City, Date)
- Dynamic KPI Cards
- Tooltips
- Conditional formatting
- Responsive dashboard layout

---

## Visualizations Used

| Business Question | Visualization |
|-------------------|---------------|
| Highest & Lowest AQI Areas | Clustered Bar Chart |
| Top & Bottom Pollutants | Small Multiples + Horizontal Bar Chart |
| Weekend vs Weekday AQI | Clustered Bar Chart |
| Bengaluru AQI Categories | Clustered Column Chart |
| Top Diseases by State | Small Multiples + Horizontal Bar Chart |
| Summary Metrics | KPI Cards |
| Detailed Insights | Matrix/Table |

---

## Tech Stack

- Power BI
- SQL (DuckDB)
- Python
- Pandas
- NumPy
- Matplotlib
- Jupyter Notebook

---

## Datasets

The project combines multiple publicly available datasets:

- Central Pollution Control Board (CPCB)
- National Air Quality Monitoring Programme
- Air Quality Index Dataset
- Vehicle Registration Data
- Electric Vehicle Dataset
- Population Dataset
- Disease Dataset (Insurance Claims Report)
- Air Purifier Competitor Dataset

---

## Data Preparation

- Cleaned missing values
- Standardized state and city names
- Removed duplicates
- Merged multiple datasets
- Created calculated columns
- Built ranking measures for Top/Bottom analysis

---

## Key KPIs

- Average AQI
- Maximum AQI
- Minimum AQI
- Number of Polluted Cities
- Total Disease Cases
- Average AQI by State
- Weekend vs Weekday AQI Difference



## How to Run

1. Clone the repository

```bash
git clone https://github.com/yourusername/Air-Purifier-Fit-Analysis.git
```

2. Open the Power BI Dashboard (.pbix)

3. Refresh the data source if required.

4. Explore the dashboard using slicers and filters.


## Dashboard Preview

![Dashboard](powerbi/visualization_1.png)
![Dashboard](powerbi/visualization_2.png)
![Dashboard](powerbi/visualization_3.png)

## Skills Demonstrated

- Business Intelligence
- Data Cleaning
- Data Modeling
- SQL
- Dashboard Design
- Data Visualization
- Storytelling with Data
- Exploratory Data Analysis



## Key Insights

- Identified India's most and least polluted regions.
- Compared pollutant concentrations across southern states.
- Measured AQI differences between weekdays and weekends.
- Categorized Bengaluru's air quality over a three-month period.
- Linked reported disease patterns with average AQI levels.
- Explored demographic, policy, and market factors affecting air quality.



## ⭐ If you found this project helpful

Please consider giving this repository a ⭐ on GitHub!
## Author

**Abhijeet Singh Pawar**

* LinkedIn: https://www.linkedin.com/in/abhijeet-singh-pawar-482576149/
* GitHub: https://github.com/aspabhi31



## Acknowledgements

* Codebasics
* Dataful
* AirPure Innovations Case Study
* Open-source data providers



⭐ If you found this project interesting, consider giving the repository a star!
