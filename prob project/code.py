import pandas 


def check_null_values(df,col):         #check if there null values and delete it 
    null_values=df[col].isnull()
    if  null_values.sum():
        df=df[null_values==False]
        print(f"[✓] Delete null values from {col}")
    else:
        print("[✕] No null values to delete")

def check_duplicate_date(df,col):      #check if there duplicate values and delete it 
    duplicate_date=df[col].duplicated() 
    if  duplicate_date.sum(): 
        df=df[duplicate_date==False]
        print(f"[✓] Delete duplicate date from {col}")
    else:
        print("[✕] No duplicate date to delete")

def cleaning(FilePath,check_null=False,check_duplicate=False):
    try:

        df = pandas.read_csv(FilePath)

        #df.info()

        (df['STATION'].value_counts())  # all data has the same station
        (df['NAME'].value_counts())     # all data has the same name
        (df.drop(columns=['STATION', 'NAME'],inplace=True))
        print("[✓] Delete colums that doesn't add anything")

        
        
        check_duplicate_date(df,'DATE') if check_duplicate else 0
        check_null_values(df,'TMAX') if check_null else 0

        df['DATE'] = df['DATE'].astype('datetime64[ns]') #str doesn't represent date so we change type
        print("[✓] Change DATE's type from str to datetime")
        #(df['DATE'].dt.day) #check if it return true result
        print("[✓] cleaning finished")
        
        return df
    
    except Exception as e:

        print(f"[✕] Error Found {e}")







df = cleaning(r"C:\Users\MSI\Downloads\NOAA_Central_Park_TMAX_July_2020_2025.csv", check_null=True, check_duplicate=True)


import pandas as pd

def descriptive(df):
    df['Year'] = df['DATE'].dt.year  # new Column => extract the year from date
    print(df)
    def summary(x):  # function that computes the statistics for any set of numbers x
        return {
            'Mean': x.mean(),
            'Median': x.median(),
            'Variance': x.var(),
            'Std': x.std(),
            'Min': x.min(),
            'Max': x.max(),
        }

    table = df.groupby('Year')["TMAX"].apply(lambda x: pd.Series(summary(x))).unstack()
    # groupBy : split the data into one group per year
    # apply  : run summary() on TMAX value of each year
    # unstack : reshape the result into a table , one row per year and one column per statistic
    table.loc["All Years"] = summary(df["TMAX"])  # add row with the statistics for all 6 years
    table = table.round(2)  # round all numbers to 2 decimal
    print(table.to_string())
    table.to_csv("descriptive_data.csv")
    return table

descriptive(df)

import pandas as pd
import matplotlib.pyplot as plt
 
# Keep this CSV file in the same folder as this Python script:
# NOAA_Central_Park_TMAX_July_2020_2025.csv
 
import os

file_name = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "NOAA_Central_Park_TMAX_July_2020_2025.csv"
)
 
# Prepare the data
df["DATE"] = pd.to_datetime(df["DATE"], errors="coerce")
df["TMAX"] = pd.to_numeric(df["TMAX"], errors="coerce")
df = df.dropna(subset=["DATE", "TMAX"]).copy()
df["YEAR"] = df["DATE"].dt.year
 
# 1. Histogram
plt.figure(figsize=(8, 5))
plt.hist(df["TMAX"], bins=9, edgecolor="black")
plt.title("Histogram of Daily Maximum Temperature (July 2020-2025)")
plt.xlabel("Maximum Temperature (°C)")
plt.ylabel("Number of Days")
plt.grid(axis="y", alpha=0.25)
plt.tight_layout()
plt.show()
 
# 2. Overall Boxplot
plt.figure(figsize=(8, 4))
plt.boxplot(df["TMAX"], vert=False)
plt.title("Boxplot of Daily Maximum Temperature")
plt.xlabel("Maximum Temperature (°C)")
plt.grid(axis="x", alpha=0.25)
plt.tight_layout()
plt.show()
 
# 3. Additional Graph: Yearly Mean Comparison
yearly_mean = df.groupby("YEAR")["TMAX"].mean()
plt.figure(figsize=(8, 5))
plt.bar(yearly_mean.index.astype(str), yearly_mean.values, edgecolor="black")
plt.title("Mean Daily Maximum Temperature by Year (July)")
plt.xlabel("Year")
plt.ylabel("Mean Maximum Temperature (°C)")
plt.grid(axis="y", alpha=0.25)
plt.tight_layout()
plt.show()
 
# 4. Additional Graph: Boxplots by Year
years = sorted(df["YEAR"].unique())
year_values = [df.loc[df["YEAR"] == year, "TMAX"].values for year in years]
plt.figure(figsize=(8, 5))
plt.boxplot(year_values, tick_labels=[str(year) for year in years])
plt.title("Distribution of Daily Maximum Temperature by Year")
plt.xlabel("Year")
plt.ylabel("Maximum Temperature (°C)")
plt.grid(axis="y", alpha=0.25)
plt.tight_layout()
plt.show()

# Outlier Detection Using IQR

Q1 = df["TMAX"].quantile(0.25)
Q3 = df["TMAX"].quantile(0.75)

IQR = Q3 - Q1

lower_bound = Q1 - 1.5 * IQR
upper_bound = Q3 + 1.5 * IQR

outliers = df[
    (df["TMAX"] < lower_bound) |
    (df["TMAX"] > upper_bound)
]

print(outliers["TMAX"].tolist())


# Skewness Analysis

skewness = df["TMAX"].skew()

print("Skewness =", skewness)

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from scipy.stats import norm
import os

# Load the dataset (keep the CSV file in the same folder as this script)
file_path = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "NOAA_Central_Park_TMAX_July_2020_2025.csv"
)

df = pd.read_csv(file_path)
df["TMAX"] = pd.to_numeric(df["TMAX"], errors="coerce")
x = df["TMAX"].dropna().to_numpy()
n = len(x)

# Select the Normal distribution
# Method of Moments (MOM)
mu_mom = np.mean(x)
sigma_mom = np.sqrt(np.mean((x - mu_mom) ** 2))

# Maximum Likelihood Estimation (MLE)
mu_mle = np.mean(x)
sigma_mle = np.sqrt(np.sum((x - mu_mle) ** 2) / n)

print("Number of observations =", n)
print("\nMethod of Moments (MOM)")
print("mu =", round(mu_mom, 4))
print("sigma =", round(sigma_mom, 4))

print("\nMaximum Likelihood Estimation (MLE)")
print("mu =", round(mu_mle, 4))
print("sigma =", round(sigma_mle, 4))

# Goodness of fit: histogram with fitted Normal PDF
plt.figure(figsize=(8, 5))
plt.hist(x, bins=10, density=True, alpha=0.65,
         edgecolor="black", label="Observed data (density)")

values = np.linspace(min(x) - 2, max(x) + 2, 400)
fitted_pdf = norm.pdf(values, mu_mle, sigma_mle)

plt.plot(values, fitted_pdf, linewidth=2.2,
         label="Fitted Normal PDF (MLE)")

plt.title("Normal Distribution Fitted to Daily Maximum Temperature")
plt.xlabel("Daily Maximum Temperature (°C)")
plt.ylabel("Density")
plt.grid(axis="y", alpha=0.25)
plt.legend()
plt.tight_layout()
plt.show()

import pandas as pd
import numpy as np
from scipy import stats

import os

folder = os.path.dirname(os.path.abspath(__file__))

file_path = os.path.join(
    folder,
    "NOAA_Central_Park_TMAX_July_2020_2025.csv"
)

df = pd.read_csv(file_path)
print(df.head())

temp = df["TMAX"].dropna()
print(temp.head())

n = len(temp)
print(f"Sample Size : {n}")

mean_temp = temp.mean()
print(f"Mean Temperature : {mean_temp}")

std_temp = temp.std()
print(f"Standard Deviation : {std_temp}")

se = std_temp / np.sqrt(n)
print(f"Standard Error : {se}")

confidence_level = 0.95
t_critical = stats.t.ppf((1 + confidence_level) / 2, df=n-1)
print(f"T-critical : {t_critical}")

from scipy import stats

confidence_level = 0.95
t_value = stats.t.ppf(0.975, df=n-1)
margin_of_error = t_value * se
Lower_bound = mean_temp - margin_of_error
Upper_bound = mean_temp + margin_of_error
print(f"\n>> Confidence Interval : ( LOWER: {Lower_bound}, UPPER: {Upper_bound})")