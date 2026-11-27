# Load necessary libraries
library(psych)   # For PCA and oblique rotation
library(ggplot2) # For visualization
library(Hmisc)   # For imputation

# Load dataset (update with the correct path)
your_data <- read.csv("/scratch/groups/Projects/P1462/Ramya/PLORAS/Patients/CompleteCATzscore_output.csv")

# Select only the relevant columns for PCA
pca_variables <- c("FluencyTScore", "RecogMemTScore", "GestObUseTScore", "ArithmeticTScore", 
                   "LineBisTScore", "SpkPicDescTOTTS", "ObjNameTS", "RepWdTS", "CompSpkWdTS", "RepSentTS", 
                   "WritPicDescTS", "CompWritSentTS", "RepCplWdTS","WritCopyTS",
                   "WrittenNaming",  "RepDigitSpTS",  
                   "CompSpkSentTS",  "CompWritWdTS", "RepNonWdTS", "ActNameTS", 
                   "ReadWdTS", "ReadCplWdTS", "ReadNonWdTS", "WritDictTS")

# Step 1: Handle Missing Values using Hmisc impute function (using column mean)
pca_data <- your_data[, pca_variables]

# Impute missing values with column means
for (i in 1:ncol(pca_data)) {
  pca_data[[i]] <- impute(pca_data[[i]], mean)  # Impute using column mean
}

# Step 2: Standardize the data (center to mean and scale to unit variance)
pca_data <- scale(pca_data)

# Step 3: Perform PCA with Oblique Rotation (oblimin), extracting 6 components
pca_result <- principal(pca_data, nfactors = 6, rotate = "oblimin", scores = TRUE)

# Step 4: Extract Component Loadings (first 6)
component_loadings <- as.data.frame(pca_result$loadings[, 1:6])
write.csv(component_loadings, "/scratch/groups/Projects/P1462/Ramya/PLORAS/Patients/PCA/Excluded3/PCA_Loadings_First8_Output.csv")
print("Component loadings (first 6 components) saved to PCA_Loadings_First6_Output.csv")

# Step 5: Eigenvalues and variance info
eigenvalues <- pca_result$values
proportion_variance <- eigenvalues / sum(eigenvalues)
cumulative_variance <- cumsum(proportion_variance)

# Create a table for the first 6 components
variance_table <- data.frame(
  Component = 1:6,
  Eigenvalue = round(eigenvalues[1:6], 3),
  Proportion_Variance = round(proportion_variance[1:6], 4),
  Cumulative_Variance = round(cumulative_variance[1:6], 4)
)
print("Cumulative Variance Explained by First 6 Components:")
print(variance_table)

# Step 6: Save Scree Plot Data to CSV
scree_data <- data.frame(
  Component = 1:length(eigenvalues),
  Eigenvalue = eigenvalues
)
write.csv(scree_data, "/scratch/groups/Projects/P1462/Ramya/PLORAS/Patients/PCA/Excluded3/PCA_ScreeData.csv", row.names = FALSE)
print("Eigenvalues saved to PCA_ScreeData.csv")

# Step 7: Extract and Save PCA Scores for Each Participant
pca_scores <- pca_result$scores
write.csv(pca_scores, "/scratch/groups/Projects/P1462/Ramya/PLORAS/Patients/PCA/Excluded3/PCA_Scores_Output.csv", row.names = FALSE)
print("PCA scores saved to PCA_Scores_Output.csv")

# Step 8: Scree Plot
scree_plot <- ggplot(scree_data, aes(x = Component, y = Eigenvalue)) +
  geom_point(color = "blue", size = 3) +
  geom_line(color = "blue") +
  labs(title = "Scree Plot", x = "Component", y = "Eigenvalue") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5)) +
  scale_x_continuous(breaks = 1:nrow(scree_data)) +
  geom_hline(yintercept = 1, linetype = "dotted", color = "black")

print(scree_plot)

print("PCA, Scree Plot, Component Loadings, and Scores saved successfully.")
