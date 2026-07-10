"""
cleaning.py
Insurance Risk & Claims Analysis - Data Cleaning Script
Author: Adarsh

Cleans raw car-insurance policy data and derives an Age column used
for the Age Group KPI in the Power BI dashboard.
"""

import pandas as pd


def load_data(path: str) -> pd.DataFrame:
    df = pd.read_excel(path) if path.endswith((".xlsx", ".xls")) else pd.read_csv(path)
    return df


def clean_data(df: pd.DataFrame) -> pd.DataFrame:
    # Remove duplicate policy records
    df = df.drop_duplicates(subset="ID")

    # Derive Age from BirthDate (as of reporting date)
    df["BirthDate"] = pd.to_datetime(df["BirthDate"])
    df["Age"] = ((pd.Timestamp("2024-01-01") - df["BirthDate"]).dt.days // 365)

    # Bucket into Age Groups (matches dashboard categories)
    bins = [0, 25, 35, 45, 55, 65, 120]
    labels = ["15-25", "26-35", "36-45", "46-55", "56-65", "66-75"]
    df["Age_Group"] = pd.cut(df["Age"], bins=bins, labels=labels)

    # Drop impossible values
    df = df[(df["Claim Amount"] >= 0) & (df["Car Year"] > 1980)]

    return df


if __name__ == "__main__":
    raw = load_data("../data/raw_data.csv")
    cleaned = clean_data(raw)
    cleaned.to_csv("../data/cleaned_data.csv", index=False)
    print(f"Cleaned data saved: {cleaned.shape[0]} rows, {cleaned.shape[1]} columns")
