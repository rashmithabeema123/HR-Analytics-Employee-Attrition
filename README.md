# HR Analytics & Employee Attrition Analysis

## Project Overview

This end-to-end HR Analytics project analyzes employee attrition, workforce demographics, and employee retention using Python, SQL, and Power BI.

The objective is to identify factors associated with employee attrition and provide data-driven recommendations to support HR decision-making and workforce retention.

## Tools & Technologies

- Python
- Pandas and NumPy
- Matplotlib and Seaborn
- Jupyter Notebook
- MySQL
- Power BI
- DAX
- Power Query

## Dataset

- Source: IBM HR Analytics Employee Attrition Dataset
- Total employee records: 1,470
- Original features: 35
- Cleaned dataset features: 37

The dataset contains fictional employee information, including age, department, salary, job role, overtime, job satisfaction, tenure, and attrition status.

## Project Workflow

1. Data collection and understanding
2. Data cleaning and preprocessing using Python
3. Exploratory Data Analysis (EDA)
4. Feature engineering
5. SQL-based business analysis
6. Interactive dashboard development using Power BI
7. Business insights and recommendations

## Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Employees | 1,470 |
| Attrition Count | 237 |
| Attrition Rate | 16.12% |
| Retained Employees | 1,233 |
| Retention Rate | 83.88% |
| Average Age | 36.92 Years |
| Average Monthly Income | 6.50K |
| Average Tenure | 7.01 Years |

## Power BI Dashboard

The interactive dashboard consists of three pages with department-level filtering.

### Page 1: Executive Overview

Provides an overview of workforce KPIs, employee demographics, salary groups, job satisfaction, and attrition distribution.

![Executive Overview](Screenshots/01_Executive_Overview.png)

### Page 2: Attrition Analysis

Analyzes attrition rates across departments, overtime, job roles, salary groups, work-life balance, and tenure.

![Attrition Analysis](Screenshots/02_Attrition_Analysis.png)

### Page 3: Employee Retention Analysis

Examines retention across departments, gender, job satisfaction, stock options, training frequency, and years since last promotion.

![Employee Retention Analysis](Screenshots/03_Employee_Retention_Analysis.png)

## Key Business Insights

- Overall employee attrition is **16.12%**.
- Sales has the highest departmental attrition rate at **20.63%**.
- Employees working overtime have an attrition rate of **30.53%**, compared with **10.44%** for employees not working overtime.
- Research & Development has the highest departmental retention rate at **86.16%**.
- Employees with the highest job satisfaction level have a retention rate of **88.67%**.
- Employees with stock option level 2 have a retention rate of **92.41%**.
- Employees with no training in the previous year have a retention rate of **72.22%**.

## Business Recommendations

- Review excessive overtime and workload distribution.
- Strengthen employee onboarding and early-career support.
- Evaluate compensation and employee benefits.
- Improve employee engagement and job satisfaction.
- Provide structured training and career development.
- Investigate retention challenges in the Sales department.

## Project Structure

```text
HR-Analytics-Employee-Attrition/
├── Dataset/
│   ├── WA_Fn-UseC_-HR-Employee-Attrition.csv
│   └── Cleaned_HR_Data.csv
├── Python/
│   └── HR_Analytics_EDA.ipynb
├── SQL/
│   └── HR_Analytics_Queries.sql
├── Power BI/
│   └── HR_Analytics_Dashboard.pbix
├── Screenshots/
│   ├── 01_Executive_Overview.png
│   ├── 02_Attrition_Analysis.png
│   └── 03_Employee_Retention_Analysis.png
├── Demo/
│   └── HR_Analytics_Dashboard_Demo.mp4
├── requirements.txt
└── README.md
```

## Dashboard Demo

A recorded demonstration of the interactive Power BI dashboard is available in the Demo folder.

[Watch or Download Dashboard Demo](Demo/HR_Analytics_Dashboard_Demo.mp4)

## Skills Demonstrated

- Data Cleaning and Preprocessing
- Exploratory Data Analysis
- Feature Engineering
- SQL Querying
- Business Intelligence
- DAX Measures
- Interactive Dashboard Development
- Data Visualization
- Business Insight Generation
- Data Storytelling

## Conclusion

This project demonstrates an end-to-end data analytics workflow that transforms raw HR data into actionable business insights using Python, SQL, and Power BI.

The findings represent associations within a fictional dataset and do not establish causal relationships.
