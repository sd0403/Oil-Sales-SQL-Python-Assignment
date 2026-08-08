import pandas as pd

# Load CSV
df = pd.read_csv("oil_sales_assignment_dataset.csv")

# Dataset Shape
print("Dataset Shape:", df.shape)

# Missing Value Report
missing_report = pd.DataFrame({
    "Missing Count": df.isnull().sum(),
    "Missing Percentage": (df.isnull().sum() / len(df)) * 100
})

print("\nMissing Value Report")
print(missing_report)

# Numeric Imputation (Median)
numeric_columns = df.select_dtypes(include=['number']).columns
df[numeric_columns] = df[numeric_columns].fillna(df[numeric_columns].median())

# Categorical Imputation ("unknown")
categorical_columns = df.select_dtypes(include=['object']).columns
df[categorical_columns] = df[categorical_columns].fillna("unknown")

# Duplicate Removal
rows_before = len(df)
df = df.drop_duplicates()
rows_after = len(df)

print("\nDuplicate Report")
print("Rows Before:", rows_before)
print("Rows After :", rows_after)

# Save Cleaned Dataset
df.to_csv("oil_sales_cleaned.csv", index=False)

print("\nCleaning Completed Successfully!")