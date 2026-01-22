# Business Insights — World Layoffs SQL EDA

This document summarizes key insights derived from the **world-layoffs-sql-eda** analysis. All insights are based on the comprehensive SQL queries across company, industry, country, and time dimensions.

---

## 1. Concentration of Layoffs
- **Top 5 companies by layoffs**: Amazon - 18,150, Google - 12,000, Meta - 11,000, SalesForce - 10,090, Microsoft - 10,000  
- These 5 companies account for **~16%** of total layoffs, indicating a high concentration in a few large employers.
- **Top 10 companies** account for **~26%** of total layoffs.

---

## 2. Time-Based Layoff Patterns
- **Peak year**: 2022 had the highest layoffs,  (**160,661 employees**).  
- **Peak month**: January 2023 saw the largest single-month layoffs (**84,714 employees**). 
- **Peak day**: January 4th 2023 saw the largest single-day layoffs (**16,171 employees**) 
- Insights: Layoff activity is heavily influenced by economic cycles, funding rounds, or industry-specific shocks.

---

## 3. Industry-Level Insights
- **Top industries by layoffs**: Consumer, Retail, Other industries, Transportation, Finance.  
- **Layoff concentration**: Top 5 industries contribute **~50%** of total layoffs.  
- **Volatility per industry**:
  - Low: Infrastructure, Travel  
  - Medium: Sales, Retail  
  - High: Hardware, Consumer  
- Insight: Hardware and Consumer industries are highly volatile, showing unpredictable workforce reductions.

---

## 4. One-Time vs Repeated Layoffs
- **Companies with repeated layoffs**: Loft, Swiggy, Uber  
- **Industries with repeated layoffs**: Finance, Retail  
- Insight: Repeated layoffs signal potential structural or financial instability.

---

## 5. Geographic Patterns
- **Top 5 countries by layoffs**: USA - 256,559, India - 35,993, Netherlands - 17,220, Sweden - 11,264, Brazil - 10,391  
- **Top 10 countries** account for **~95%** of global layoffs.  
- Insight: Layoff activity is concentrated in economically dominant regions, indicating regional risk exposure.

---

## 6. Stage / Funding Correlation
- Companies with **above-average funding stages** experience higher layoffs.  
- Example: Companies in Post-IPO stage laid off **204,132 employees in total**, compared to Subsidiaries companies with a total layoff of **1094 employees**.  
- Insight: Funding stage strongly correlates with workforce stability.

---

## 7. Average Layoff Size per Company
- **Highest average layoffs per event**: Google (**12,000 employees per event**)  
- **Lowest average layoffs per event**: Branch (**3 employees per event**)  
- Insight: Larger companies may have fewer layoff events but larger average layoffs, reflecting operational scale.

---

## 8. Cross-Analysis: Funding vs Layoffs
- Companies with **above-average layoffs AND above-average funding**: Meta, Uber  
- Insight: High funding does not guarantee workforce stability — may indicate mismanagement or restructuring.

---

## 9. Actionable Recommendations
1. **Risk Assessment**: Companies and industries with repeated layoffs should be monitored closely.  
2. **Geographic Strategy**: Consider regional risk exposure when expanding or investing.  
3. **Funding Oversight**: Even well-funded startups can have workforce instability; due diligence is key.  
4. **Temporal Planning**: Plan workforce strategies around historical peak layoff months and years.  
5. **Volatility Awareness**: High-volatility industries need more robust HR and financial risk management.

---

*Generated from SQL EDA queries covering Stages 1–8 of the world-layoffs-sql-eda project.*
