##  AI Usage & Impact Analysis: Students vs. Professionals
An end-to-end data analytics project investigating how students and working professionals adopt generative AI tools across industries, education levels, and income brackets. Data cleaning and exploratory data analysis (EDA) were executed in **MySQL**, followed by interactive visual storytelling in **Power BI**.
## Business & Analytical Objectives
This project was designed to answer four primary questions:
1. **User Demographics:** How do adoption rates, average age, and monthly income compare between Students and Professionals?
2. **Platform Dominance:** Which AI tools (e.g., ChatGPT, Claude, Gemini, DeepSeek) hold the largest user share overall and within specific professions?
3. **Use-Case Segmentation:** How do primary AI purposes differ between academic workflows and professional environments?
4. **Socioeconomic Patterns:** How does AI adoption distribute across countries, education levels, and income tiers?
## 🛠️ Tech Stack & Repository Structure
* **Database & Querying:** MySQL (`ROW_NUMBER()` window functions, CTEs, aggregations, string normalization)
* **Data Visualization:** Microsoft Power BI (DAX measures, interactive slicers, KPI cards)

```text
ai-usage-impact-analysis/
├── README.md
├── powerbi/
│   └── ai_usage_dashboard.pbix        # Interactive Power BI report file
├── sql/
│   ├── 01_data_cleaning.sql           # Deduplication, standardization & outlier handling
│   └── 02_exploratory_data_analysis.sql # Segmentation, window functions & summary metrics
