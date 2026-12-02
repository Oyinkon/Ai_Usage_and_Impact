# AI Usage & Impact Analysis: Students vs. Professionals

## Overview
This project explores how students and working professionals adopt generative AI tools across different industries, education levels, and income brackets. I used **MySQL** to clean and analyze the raw dataset, and **Power BI** to build an interactive dashboard highlighting the main trends.

---

## Project Goals
* Compare AI adoption rates, average age, and monthly income between **Students** and **Professionals**.
* Identify the most popular **AI tools** (such as ChatGPT, Claude, Gemini, and DeepSeek) overall and across specific professions.
* Understand the primary **purposes** for using AI in academic settings versus the workplace.
* Examine how AI usage and income distribute across **countries** and **education levels**.

---

## What's Inside This Repository
* **`sql/01_data_cleaning.sql`** — The MySQL script used to remove duplicates, standardize text labels, handle missing values, and filter out extreme age and income outliers.
* **`sql/02_exploratory_data_analysis.sql`** — The MySQL queries used to calculate summary metrics and segment AI usage by user type, profession, country, and education level.
* **`powerbi/ai_usage_dashboard.pbix`** — The interactive Power BI report file (download and open in Power BI Desktop to explore the slicers and charts).
* **`visuals/dashboard_overview.png`** — A high-resolution preview image of the finished dashboard for quick viewing directly on GitHub.

---


## Key Findings
* **Students vs. Professionals:** Professionals make up **[X]%** of the cleaned dataset with an average age of **[X]** and an average monthly income of **$[X]**, while Students make up **[X]%** with an average age of **[X]**.
* **Most Popular AI Tools:** **[Top AI Tool]** leads overall adoption at **[X]%** of total users, followed by **[Second AI Tool]** (**[X]%**) and **[Third AI Tool]** (**[X]%**).
* **Primary Use Cases:** Students mostly use AI for **[Top Student Purpose]** (**[X]%**), whereas Professionals rely primarily on **[Top Professional Purpose]** (**[X]%**).
* **Profession & Education Impact:** **[Top Profession]** leads all industries in AI adoption volume, and **[Top Education Level]** holders earn the highest average monthly income at **$[X]**.
* **Geographic Distribution:** **[Top Country]** accounts for the largest share of users (**[X]%**).

---

## Power BI Dashboard
![AI Usage and Impact Dashboard](visuals/dashboard_overview.png)

### Dashboard Features & Visuals
* **Executive KPI Cards:** Summarizes total cleaned users, valid average age, and valid average monthly income at the top of the report.
* **Interactive Slicers:** Enables dynamic filtering across the entire page by `User_Type` (Student vs. Professional), `Country`, and `Education_Level`.
* **AI Tool & Purpose Comparisons:** Visualizes platform popularity alongside primary use cases so visitors can compare academic vs. workplace behavior at a glance.
* **Income & Demographic Breakdowns:** Charts average monthly income across professions and education tiers to highlight economic patterns.


ploratory_data_analysis.sql` to reproduce the summary statistics and breakdowns.
4. **View the Dashboard:** Download `powerbi/ai_usage_dashboard.pbix` and open it in Power BI Desktop to interact with the report.
