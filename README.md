# Healthcare Risk Intelligence

An end-to-end healthcare analytics and machine learning project designed to analyze hospital encounters, identify 30-day readmission risk factors, generate model-based risk scores, and provide decision-support insights through Power BI.

## Project Overview

Hospital readmissions are an important healthcare quality and resource-utilization challenge. This project analyzes more than 100,000 hospital encounters and builds a machine learning pipeline to estimate the likelihood of readmission within 30 days.

The project combines data preparation, exploratory analysis, feature engineering, predictive modeling, SQL analysis, risk segmentation, and business intelligence reporting.

## Business Objective

The goal is to answer questions such as:

- Which encounters have higher predicted readmission risk?
- How does previous inpatient utilization relate to readmission?
- Does prior emergency utilization indicate increased risk?
- How does readmission vary across age groups?
- Which variables contribute most strongly to model predictions?
- How can encounters be segmented into actionable risk groups?

## Dataset

The project uses the **Diabetes 130-US Hospitals for Years 1999–2008** dataset from the UCI Machine Learning Repository.

The dataset contains approximately:

- 101,766 hospital encounters
- 50 original variables
- Demographic information
- Hospital utilization history
- Diagnoses
- Laboratory information
- Medication information
- Readmission outcomes

## Target Variable

The original readmission field contains:

- `<30` — readmitted within 30 days
- `>30` — readmitted after 30 days
- `NO` — no recorded readmission

For predictive modeling, a binary target was created:

- `1` = readmitted within 30 days
- `0` = otherwise

## Project Workflow

Raw Hospital Data  
↓  
Data Cleaning & Validation  
↓  
Feature Engineering  
↓  
Exploratory Data Analysis  
↓  
Train/Test Split  
↓  
Logistic Regression  
↓  
Random Forest  
↓  
Model Evaluation  
↓  
Best Model Selection  
↓  
Readmission Risk Scoring  
↓  
Risk Segmentation  
↓  
SQL Business Analysis  
↓  
Power BI Dashboard

## Feature Engineering

Several utilization and risk-related features were created, including:

- Total prior healthcare visits
- Prior inpatient utilization
- Prior emergency utilization
- High medication count indicator
- Long hospital stay indicator
- Diagnosis count

These features help summarize historical utilization patterns and patient encounter complexity.

## Machine Learning

Two classification models were evaluated:

### Logistic Regression

Used as an interpretable baseline model with class weighting to address the imbalanced readmission target.

### Random Forest

Used to capture nonlinear relationships and interactions between patient and encounter characteristics.

Models were compared using:

- ROC-AUC
- PR-AUC
- Precision
- Recall
- F1-score
- Confusion matrix

The better-performing model was selected based on test-set ROC-AUC for downstream risk scoring.

## Risk Scoring

The selected model generates a readmission probability for each encounter.

For analytical reporting, probabilities are grouped into project-defined risk tiers:

- Low Risk
- Medium Risk
- High Risk

These tiers are analytical/model-based segments and are not validated clinical thresholds.

## SQL Analysis

SQL queries were developed to analyze:

- Overall readmission KPIs
- Readmission by age group
- Prior inpatient utilization
- Prior emergency utilization
- Length of hospital stay
- Medication intensity
- Model risk segments
- Highest-risk encounter profiles

## Power BI Dashboard

The Power BI report contains two pages.

### Executive Risk Overview

Includes:

- Total encounters
- 30-day readmissions
- 30-day readmission rate
- High-risk encounters
- Risk-level distribution
- Readmission rate by age
- Prior inpatient analysis
- Prior emergency analysis
- Actual readmission by model risk level
- Average predicted risk by risk level
- Interactive risk filtering

### Encounter Risk Details

Includes encounter-level information such as:

- Age
- Gender
- Hospital stay
- Medication count
- Previous inpatient utilization
- Previous emergency utilization
- Total prior visits
- Predicted readmission risk
- Risk level
- Actual readmission outcome

Interactive filters allow analysis by risk level, age group, and gender.

### Dashboard Preview

![Healthcare Risk Intelligence Dashboard](images/healthcare_risk_dashboard.png)

## Technology Stack

- Python
- SQL
- pandas
- NumPy
- scikit-learn
- Logistic Regression
- Random Forest
- Feature Engineering
- Machine Learning Evaluation
- Power BI
- DAX
- Jupyter Notebook
- VS Code

## Project Structure

```text
Healthcare_Risk_Intelligence/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── documentation/
├── images/
├── notebooks/
│   ├── 01_data_preparation.ipynb
│   ├── 02_readmission_eda.ipynb
│   └── 03_readmission_risk_model.ipynb
│
├── powerbi/
│   └── Healthcare_Risk_Intelligence_Dashboard.pbix
│
├── sql/
│   └── healthcare_readmission_analysis.sql
│
└── README.md
```

## Business Value

This project demonstrates how healthcare encounter data can be transformed into decision-support analytics by combining:

- Historical utilization analysis
- Predictive risk modeling
- Risk segmentation
- Model explainability
- SQL-based business analysis
- Interactive BI reporting

The resulting workflow can help analysts explore populations that may warrant additional review or intervention planning.

## Important Note

This project is intended for analytics and machine learning demonstration purposes. The model and risk tiers have not been clinically validated and should not be used for real-world medical decision-making.

## Future Enhancements

- Hyperparameter tuning
- XGBoost or LightGBM comparison
- Precision@K analysis for intervention targeting
- Probability calibration
- SHAP-based model explainability
- Fairness analysis across demographic groups
- Temporal validation
- Production model monitoring
- Healthcare cost/utilization modeling

