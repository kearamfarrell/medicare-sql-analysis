# Medicare Utilization & Cost Analysis (SQL)


## Part I: Overview
This project analyzes CMS Medicare utilization and payment data using SQL. The goal is to understand how healthcare spending and service utilization vary across provider specialties and to identify patterns in cost concentration and service intensity.

This analysis uses SQLite and focuses on data cleaning, transformation, and aggregation. It uses SQL techniques such as CTEs and string manipulation functions to achieve these goals.


## Dataset
CMS Medicare Provider Utilization and Payment Data, including:
- Specialty-level program payments and utilization
- Service-level breakdowns (types of services and usage)
- Patient utilization and frequency metrics


## Tools Used
- SQL (SQLite)
- Common Table Expressions (CTEs)
- Data cleaning functions (REPLACE, CAST)
- Aggregations and sorting


## Key Questions Explored
- Which specialties account for the highest Medicare program payments?
- How does utilization vary across medical specialties?
- Which specialties have the highest services per patient (utilization intensity)?
- How do cost patterns differ from utilization patterns?

---

## Part II: Key Analyses

### 1. Cost Ranking by Specialty
- Cleaned and standardized Medicare payment values
- Ranked specialties by total program payments

**Key Insight:**
Medicare spending is highly concentrated in a small number of specialties, including internal medicine, ophthalmology, oncology-related fields, and diagnostic services. The dataset also includes non-physician and supplier categories, which can have a big impact on total spending.


### 2. Service Utilization Efficiency
- Calculated services per patient using cleaned utilization fields
- Measured intensity of patient interactions across specialties

**Key Insight:**
Therapy-related specialties (physical therapy, occupational therapy, speech therapy), behavioral health providers, and substance use treatment programs tend to have the highest services per patient. This reflects repeated patient interactions over time rather than one-time visits.


### 3. Interpretation of Cost vs Utilization Patterns
- Compared cost-heavy specialties vs high-utilization specialties

**Key Insight:**
High Medicare spending does not always align with high service intensity. Procedural and diagnostic specialties tend to drive higher costs, while therapy and behavioral health specialties tend to drive higher utilization frequency.

---

## Skills Demonstrated
- SQL data cleaning and transformation
- Use of CTEs for structured analysis
- Feature engineering (services per patient metric)
- Data aggregation and ranking
- Analytical thinking with healthcare datasets
- Translating raw data into business insights

---

## Data Considerations & Limitations
- Some rows represent aggregate categories (e.g., “Total All Specialties”) and were treated separately from individual specialties.
- The dataset includes both physician specialties and non-physician/supplier categories, which can influence cost distribution.
- This analysis is descriptive and does not account for patient complexity or case mix differences.

---

## Future Improvements
- Normalize metrics per beneficiary population for deeper comparison
- Build joins between specialty and service-level datasets
- Create visualizations using Python or Power BI
- Expand to multi-year trend analysis

---

## Final Takeaways
- Medicare spending is heavily concentrated in a small subset of specialties, particularly procedural, diagnostic, and chronic care fields.
- Service intensity is highest in therapy, behavioral health, and substance use treatment specialties, reflecting repeated patient interactions.
- There is a clear mismatch between cost concentration and utilization intensity, showing that high-cost specialties are not always the most service-heavy.
- Overall, the analysis highlights how different parts of the healthcare system contribute in very different ways to total Medicare spending and utilization.

---

## Summary
This project demonstrates SQL-based exploratory data analysis on real-world Medicare data, highlighting differences in healthcare cost distribution and utilization intensity across provider specialties.