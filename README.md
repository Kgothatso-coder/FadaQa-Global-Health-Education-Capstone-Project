# Global Health & Well-being and Education & Human Development

**FaDaQa Tech Scholarship 2.0 – Data Analysis Track – Capstone Project (Group 5)**

We analysed country-level data for 195 countries to understand why some countries live longer and educate more people than others, and whether health and education move together with wealth.

## The question

> Why do life expectancy, health care and education differ so much between countries, and what patterns link them?

Our two themes: **Global Health & Well-being** and **Education & Human Development**.

## Dataset

- **Source:** [Global Country Information Dataset 2023 (Kaggle)](https://www.kaggle.com/datasets/nelgiriyewithana/countries-of-the-world-2023)
- **Original size:** 195 countries, 35 columns
- **Used in this project:** 13 columns that match our themes, plus 2 columns we created (`gdp_per_capita` and `enrol_gap`)

## Tools

| Tool | Used for |
|---|---|
| Excel | Cleaning the data |
| SQLite | Querying and analysing the data |
| Python (Jupyter Notebook) | Calculations and correlations |
| Word | Documentation |
| PowerPoint | Presenting the results |

## Repository contents


| File | What it contains |
|---|---|
| `README.md` | This summary |
| `[datasets]` | The cleaned dataset Included (195 countries, 15 columns) |
| `[analysis` | SQLite queries for the health and education questions |
| `[notebook file].ipynb` | Python analysis, including the correlations |
| `[presentation file].pptx` | Final presentation |
| `[documentation file].docx` | Data cleaning guide and data profiling report |
| `[data visualization]` | Screenshorts

## Data preparation

1. Made a working copy of the original file to keep the source safe.
2. Kept 13 of 35 columns that match our health and education themes.
3. Converted text to numbers by removing `$`, `,` and `%` from GDP, population, enrolment and out-of-pocket spending.
4. Standardised column names (for example `life_expectancy`).
5. Left missing values blank (not zero) and excluded them only from the comparisons they affect.
6. Checked for duplicates: none found.
7. Created two new indicators:
   - `gdp_per_capita` = `gdp_usd` ÷ `population` (rounded to 2 decimal places)
   - `enrol_gap` = `primary_enrol_pct` − `tertiary_enrol_pct`, in percentage points (rounded to 1 decimal place)

Enrolment values above 100% were kept. They are valid for gross enrolment ratios, which count over-age and repeating students.

**Countries with no data (out of 195)**

| Indicator | Countries |
|---|---|
| Life expectancy | 8 |
| Infant mortality | 6 |
| Maternal mortality | 14 |
| Physicians per thousand | 7 |
| Out-of-pocket spending | 7 |
| Primary enrolment | 7 |
| Tertiary enrolment | 12 |

## How to reproduce

1. Load the cleaned dataset into SQLite as a table called `clean_country_data`.
2. Run the SQL file from top to bottom. The first section checks that blanks are real `NULL` values.
3. Open the notebook and run it to reproduce the correlations.

Checks you should see:

- 195 countries, with 8, 6 and 14 countries missing life expectancy, infant mortality and maternal mortality
- Average life expectancy of about 72.28 years
- 34 countries with primary enrolment of at least 100% and tertiary enrolment below 15%

## Key findings

- **A 32.6-year life expectancy gap:** San Marino (85.4 years) versus the Central African Republic (52.8 years).
- **Infant mortality:** up to 84.5 deaths per 1,000 births in the worst-hit country, against 1.4 in the best.
- **Doctors and life expectancy:** countries with more doctors per person tend to live longer (Spearman correlation 0.81). Countries with below-average doctors average about 67.8 years, against about 77.9 years for the rest.
- **Wealth and health:** GDP per person and life expectancy are strongly linked (0.86). Median life expectancy rises from about 64 years in the poorest quarter of countries to about 81 in the richest.
- **Cost of care:** in the poorest quarter, about 41% of health costs are paid out of pocket, against about 18% in the richest.
- **Primary school is near-universal, university is not:** median primary enrolment is about 103%, but university enrolment rises from about 9% in the poorest quarter to about 68% in the richest. University enrolment is also linked to life expectancy (0.78) and income (0.76).
- **Where students drop off:** 34 countries have primary enrolment of at least 100% but tertiary enrolment below 15%. Malawi is the widest case (142.5% against 0.8%).
- **Exceptions:** Cuba, Albania and Vietnam live longer than their income would predict.

## Limitations

- These are associations between countries, not proof of cause.
- Some countries have missing values, so charts use slightly different numbers of countries.
- Country averages hide differences inside each country, such as between regions or between rich and poor.
- The data is a single-year (2023) snapshot, and gross enrolment ratios above 100% overstate participation.

## Team

| Member | Contribution |
|---|---|
| Amran Abduselan Mohammed | Data profiling |
| Chidimma Ubah | SQL analyst |
| Dikweche Kgothatso Makgalemane | Research and problem statement, SQL analyst |
| Bimels Habtamu | Dashboard development |
| Clinton Quarshie | Data preparation process |
| Umahi Ebubechukwu Mary | SQL analyst |
| Blessing Kosisochukwu Nonyerem Ojikpe | Data visualization |
| Adekunle Anjolaoluwa Mercy | Insights and recommendations |
| Charity Khambi | Documentation and presentation |

## Dashboard

![Dashboard overview](Dashboard/Dashboard_image.jpeg)
