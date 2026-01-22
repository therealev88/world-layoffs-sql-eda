# 📉 World Layoffs — Exploratory Data Analysis (SQL)

## 📌 Project Overview

This project performs a **structured Exploratory Data Analysis (EDA)** on a cleaned world layoffs dataset using SQL.

The goal is to:

* Understand the **scale, timing, and distribution** of layoffs
* Identify **patterns across companies, industries, countries, and funding stages**
* Distinguish **one-off shocks** from **systemic or repeated layoffs**
* Prepare the dataset for **downstream visualization or modeling**

All analysis is executed using **pure SQL**, following a **clear multi-stage analytical framework**.

---
## Data Preparation

This exploratory analysis is based on a cleaned and standardized dataset produced in a separate SQL project:

➡️ **world-layoffs-sql-cleaning**

That project handles:
- Deduplication
- Column standardization
- Date normalization
- NULL handling and data consistency checks

The output table (`layoffs_clean`) from the cleaning repository is used directly in this analysis.

This separation mirrors real-world data workflows, where data preparation and exploratory analysis are handled as distinct stages.

---
## 🧱 Dataset

**Table:** `layoffs_clean`

**Key Columns**

* `company`
* `location`
* `industry`
* `total_laid_off`
* `percentage_laid_off`
* `date`
* `stage` (funding stage)
* `country`
* `funds_raised_millions`

---

## 🧭 Analysis Structure

The EDA is broken into **8 progressive stages**, each answering a specific analytical question.

---

## 🟢 STAGE 1 — Dataset Overview & Data Quality

**Purpose:**
Establish dataset boundaries and detect data quality issues before analysis.

**Key Questions Answered**

* How many records exist?
* What is the date range of the data?
* Which columns contain missing values?
* How many rows have at least one NULL value?

**Why This Matters**

* Prevents misleading aggregates
* Ensures later metrics are interpreted correctly
* Makes assumptions explicit to reviewers

---

## 🟢 STAGE 2 — Overall Layoff Metrics

**Purpose:**
Measure the **global severity** of layoffs across the entire dataset.

**Metrics Computed**

* Total layoffs
* Average layoffs per event
* Minimum layoff event
* Maximum layoff event

**Why This Matters**

* Sets context before slicing by time, company, or geography
* Establishes scale for later comparisons

---

## 🟢 STAGE 3 — Time-Based Analysis

**Purpose:**
Understand **how layoffs evolved over time**.

**Breakdowns**

* Daily layoff totals
* Monthly trends
* Yearly trends
* Peak month
* Lowest activity month
* Total number of months covered

**Why This Matters**

* Identifies economic cycles and shock periods
* Supports later peak-year deep dives
* Enables trend visualization

---

## 🟢 STAGE 4 — Company-Level Analysis

**Purpose:**
Identify companies most responsible for layoff volume and patterns.

### Key Analyses

* Total layoffs per company
* Top 10 companies by layoffs
* Layoff concentration (Top 5 & Top 10 companies)
* Average layoff size per company
* One-time vs repeated layoffs (event-based)

**Why This Matters**

* Reveals concentration risk
* Separates structural downsizing from isolated events
* Helps investors and analysts assess company behavior

---

## 🟢 STAGE 5 — Industry-Level Analysis

**Purpose:**
Determine which industries were most impacted and how volatile they were.

### Key Analyses

* Total layoffs by industry
* Top 5 and Top 10 industries
* Layoff concentration percentages
* One-time vs repeated industry events
* Average layoffs per industry
* Volatility classification (Low / Medium / High)

**Why This Matters**

* Identifies fragile vs resilient sectors
* Highlights systemic industry downturns
* Adds statistical depth via volatility analysis

---

## 🟢 STAGE 6 — Geographic (Country-Level) Analysis

**Purpose:**
Analyze regional exposure and concentration of layoffs.

### Key Analyses

* Total layoffs by country
* Average layoffs per company per country
* Event frequency per country
* One-time vs repeated country events
* Top 5 & Top 10 country concentration

**Why This Matters**

* Shows geographic risk concentration
* Helps compare regional labor market stability
* Supports macroeconomic interpretation

---

## 🟢 STAGE 7 — Time × Industry / Country Interaction

**Purpose:**
Understand **how industries and countries behaved over time**, not just in aggregate.

### Key Analyses

* Industry layoffs by year
* Country layoffs by year
* Identification of peak layoff year
* Industry comparison during peak year (2022)
* Country comparison during peak year (2022)

**Why This Matters**

* Prevents misleading totals across unequal time spans
* Isolates crisis-year behavior
* Supports narrative analysis of economic shocks

---

## 🟢 STAGE 8 — Funding Stage & Capital Efficiency Analysis

**Purpose:**
Examine whether layoffs correlate with **company maturity and funding levels**.

### Key Analyses

* Total layoffs by funding stage
* Average layoffs by funding stage
* Companies with:

  * Above-average funding **and**
  * Above-average layoffs

**Why This Matters**

* Tests the assumption that more capital equals stability
* Highlights inefficient capital deployment
* Useful for VC and startup ecosystem analysis

---

## 📊 Analytical Principles Followed

* No assumptions without data support
* Explicit handling of NULL values
* Event-based analysis where appropriate
* Separation of **scale**, **frequency**, and **volatility**
* Reviewer-readable SQL structure

---

## ✅ Summary

This project demonstrates:

* Strong SQL fluency
* Structured analytical thinking
* Real-world EDA discipline
* Clear documentation for collaboration and review
