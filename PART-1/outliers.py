import pandas as pd

# Load cleaned dataset
df = pd.read_csv("oil_sales_cleaned.csv")

# Continuous numeric columns
continuous_columns = [
    "value_sales",
    "volume_sales",
    "average_price"
]

results = []

# Loop through each continuous column
for column in continuous_columns:

    # -----------------------------
    # IQR METHOD
    # -----------------------------
    Q1 = df[column].quantile(0.25)
    Q3 = df[column].quantile(0.75)
    IQR = Q3 - Q1

    lower = Q1 - 1.5 * IQR
    upper = Q3 + 1.5 * IQR

    iqr_count = len(df[(df[column] < lower) | (df[column] > upper)])

    # -----------------------------
    # Z-SCORE METHOD
    # -----------------------------
    mean = df[column].mean()
    std = df[column].std()

    z_scores = (df[column] - mean) / std

    z_count = len(df[abs(z_scores) > 3])

    # -----------------------------
    # Compare Results
    # -----------------------------
    if iqr_count == z_count:
        agreement = "Agree"
    else:
        agreement = "Disagree"

    results.append({
        "Column": column,
        "IQR Outliers": iqr_count,
        "Z-Score Outliers": z_count,
        "Agreement": agreement
    })

# Create Report
results_df = pd.DataFrame(results)

print("\nOutlier Detection Report")
print(results_df)

# Save report
results_df.to_csv("outlier_report.csv", index=False)

print("\nOutlier report saved as 'outlier_report.csv'")