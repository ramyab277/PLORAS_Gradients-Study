#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Mon May 12 11:14:05 2025

@author: rb1764
"""
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt


# Define the path to your CSV file
csv_file_path = "/scratch/groups/Projects/P1462/Ramya/PLORAS/Patients/PCA/Exclude_Memory/PCA_Scores_Output.csv"  # Replace with the path to your CSV file

# Read the CSV file into a pandas DataFrame
df = pd.read_csv(csv_file_path)

# Select the columns of interest
columns_of_interest = ['TC1Speech',	'TC4Reading',	'TC6PhonologyWM',	'TC2Writing',	'TC3WritCompre', 'TC5SemanticControl']

# Ensure the selected columns exist in the DataFrame
if not all(col in df.columns for col in columns_of_interest):
    raise ValueError("One or more specified columns are not found in the CSV file.")

# Compute the correlation matrix for the selected columns
correlation_matrix = df[columns_of_interest].corr()

# Plot the correlation matrix using seaborn
plt.figure(figsize=(8, 6))
sns.heatmap(
    correlation_matrix,
    annot=True,               # Display correlation coefficients
    cmap="YlOrRd",            # Warm color palette
    vmin=0, vmax=1,          # Set range for the color scale
    cbar=True                 # Show color bar
)
plt.title("Correlation Matrix (Warm Colors)")
plt.show()