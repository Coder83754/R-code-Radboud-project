# Load packages
library(ggplot2)
library(dplyr)
library(emmeans)
library(stringr)
library(ggpubr)
#Open the predictions file
library(readr)
total_pollen_predictions_Batch_1_Day_1 <- read_csv("total_pollen_predictions_17_03_2026_Improved.csv")
total_pollen_predictions_Batch_1_Day_2 <- read_csv("total_pollen_predictions_18_03_2026_Improved.csv")
total_pollen_predictions_Batch_1_Day_3 <- read_csv("total_pollen_predictions_19_03_2026_Improved.csv")
total_pollen_predictions_Batch_1_Day_4 <- read_csv("total_pollen_predictions_20_03_2026_Improved.csv")
total_pollen_predictions_Batch_1_Day_7 <- read_csv("total_pollen_predictions_23_03_2026_Improved.csv")
total_pollen_predictions_Batch_2_Day_3 <- read_csv("total_pollen_predictions_30_03_2026_Improved.csv")
total_pollen_predictions_Batch_2_Day_4 <- read_csv("total_pollen_predictions_31_03_2026_Improved.csv")
total_pollen_predictions_Batch_2_Day_6 <- read_csv("total_pollen_predictions_02_04_2026_Improved.csv")
total_pollen_predictions_Batch_3_Day_1 <- read_csv("total_pollen_predictions_08_04_2026_Improved.csv")
total_pollen_predictions_Batch_3_Day_2 <- read_csv("total_pollen_predictions_09_04_2026_Improved.csv")
total_pollen_predictions_Batch_3_Day_3 <- read_csv("total_pollen_predictions_10_04_2026_Improved.csv")
total_pollen_predictions_Batch_3_Day_4 <- read_csv("total_pollen_predictions_13_04_2026_Improved.csv")
total_pollen_predictions_Batch_3_Day_5 <- read_csv("total_pollen_predictions_14_04_2026_Improved.csv")
total_pollen_predictions_Batch_3_Day_6 <- read_csv("total_pollen_predictions_15_04_2026_Improved.csv")
total_pollen_predictions_Batch_3_Day_7 <- read_csv("total_pollen_predictions_16_04_2026_Improved.csv")
total_pollen_predictions_Batch_4_Day_1 <- read_csv("total_pollen_predictions_24_04_2026_Improved.csv")
total_pollen_predictions_Batch_4_Day_5 <- read_csv("total_pollen_predictions_28_04_2026_Improved.csv")
total_pollen_predictions_Batch_4_Day_6 <- read_csv("total_pollen_predictions_29_04_2026_Improved.csv")
total_pollen_predictions_Batch_4_Day_7 <- read_csv("total_pollen_predictions_30_04_2026_Improved.csv")
total_pollen_predictions_Batch_5_Day_1 <- read_csv("total_pollen_predictions_07_05_2026_Improved.csv")
total_pollen_predictions_Batch_5_Day_2 <- read_csv("total_pollen_predictions_08_05_2026_Improved.csv")
total_pollen_predictions_Batch_5_Day_5 <- read_csv("total_pollen_predictions_11_05_2026_B5_Improved.csv")
total_pollen_predictions_Batch_5_Day_6 <- read_csv("total_pollen_predictions_12_05_2026_B5_Improved.csv")
total_pollen_predictions_Batch_5_Day_7_part_1 <- read_csv("total_pollen_predictions_13_05_2026_B5_P1_Improved.csv")
total_pollen_predictions_Batch_5_Day_7_part_2 <- read_csv("total_pollen_predictions_13_05_2026_B5_P2_Improved.csv")
total_pollen_predictions_Batch_6_Day_2 <- read_csv("total_pollen_predictions_11_05_2026_B6_Improved.csv")
total_pollen_predictions_Batch_6_Day_3 <- read_csv("total_pollen_predictions_12_05_2026_B6_Improved.csv")
total_pollen_predictions_Batch_6_Day_4 <- read_csv("total_pollen_predictions_13_05_2026_B6_Improved.csv")
total_pollen_predictions_Batch_HT4_Day_2 <- read_csv("total_pollen_predictions_12_05_2026_HT4_Improved.csv")
total_pollen_predictions_Batch_HT4_Day_3 <- read_csv("total_pollen_predictions_13_05_2026_HT4_Improved.csv")
total_pollen_predictions_Batch_HT4_Day_7 <- read_csv("total_pollen_predictions_18_05_2026_Improved.csv")
total_pollen_predictions_Batch_HT1_Day_2 <- read_csv("total_pollen_predictions_22_05_2026_Improved.csv")
View(total_pollen_predictions_Batch_1_Day_7) #view dataframe here

#merge files
Total_pollen_predictions_fused_together <- rbind(total_pollen_predictions_Batch_1_Day_1, total_pollen_predictions_Batch_1_Day_2, total_pollen_predictions_Batch_1_Day_3, total_pollen_predictions_Batch_1_Day_4, total_pollen_predictions_Batch_1_Day_7, 
                                                 total_pollen_predictions_Batch_2_Day_3, total_pollen_predictions_Batch_2_Day_4, total_pollen_predictions_Batch_2_Day_6, 
                                                 total_pollen_predictions_Batch_3_Day_1, total_pollen_predictions_Batch_3_Day_2, total_pollen_predictions_Batch_3_Day_3, total_pollen_predictions_Batch_3_Day_4, total_pollen_predictions_Batch_3_Day_5, total_pollen_predictions_Batch_3_Day_6, total_pollen_predictions_Batch_3_Day_7,
                                                 total_pollen_predictions_Batch_4_Day_1, total_pollen_predictions_Batch_4_Day_5, total_pollen_predictions_Batch_4_Day_6, total_pollen_predictions_Batch_4_Day_7,
                                                 total_pollen_predictions_Batch_5_Day_1, total_pollen_predictions_Batch_5_Day_2, total_pollen_predictions_Batch_5_Day_5, total_pollen_predictions_Batch_5_Day_6, total_pollen_predictions_Batch_5_Day_7_part_1, total_pollen_predictions_Batch_5_Day_7_part_2,
                                                 total_pollen_predictions_Batch_6_Day_2, total_pollen_predictions_Batch_6_Day_3, total_pollen_predictions_Batch_6_Day_4,
                                                 total_pollen_predictions_Batch_HT4_Day_2, total_pollen_predictions_Batch_HT4_Day_3, total_pollen_predictions_Batch_HT4_Day_7, total_pollen_predictions_Batch_HT1_Day_2)
View(Total_pollen_predictions_fused_together)
#Remove unnamed row
Total_pollen_predictions_fused_2_removed <- Total_pollen_predictions_fused_together %>% filter(RFM_Predictions != 2)
View(Total_pollen_predictions_fused_2_removed)

#Remove duplicates
# Step 1: Find duplicate rows based on all columns except 'Neighbours'
Removed_duplicate_rows <- Total_pollen_predictions_fused_2_removed %>%
  group_by(across(-Neighbours)) %>%
  filter(n() > 1)
# Step 2: Check if the duplicate rows have the same 'RFM_Predictions' value
duplicates_with_same_prediction <- Removed_duplicate_rows %>%
  group_by(across(-Neighbours)) %>%
  filter(n_distinct(RFM_Predictions) == 1)
# Step 3: Create the df_unique as before
df_unique <- Total_pollen_predictions_fused_2_removed %>%
  distinct(across(-Neighbours), .keep_all = TRUE)
# Step 4: (Optional) If you want to see the rows where 'RFM_Predictions' was not the same
duplicates_with_different_predictions <- Removed_duplicate_rows %>%
  group_by(across(-Neighbours)) %>%
  filter(n_distinct(RFM_Predictions) > 1)

# Change df_combine when satisfied
total_pollen_predictions<- df_unique
View(total_pollen_predictions)
#Remove all the masks that are not pollen
df <- total_pollen_predictions[!total_pollen_predictions$RFM_Predictions == 2, ]

#Remove the image name (maybe more)
df$Img <- sub("_RAW_ch00.tif", "", df$Img)

#Make df of alive, dead and total pollen per picture
Pollen <- df %>%
  # Count how many rows per Img have Pol == 0 or 1
  group_by(Img) %>%
  summarise(
    dead = sum(RFM_Predictions == 0),
    alive = sum(RFM_Predictions == 1),
    total = n()
  )
Pollen$prop <- Pollen$alive / Pollen$total
View(Pollen)

  #seperate different heat treatments
# Extract treatment and day
df <- Pollen %>%
  mutate(
    treatment = str_extract(Img, "Heat_treatment_[0-5]"),  # Extract treatment (e.g., "Heat_treatment_0")
    day = str_extract(Img, "day_[0-7]")                     # Extract day (e.g., "day_1")
  )
View(df)
# Filter for Heat_treatment_0 and Heat_treatment_5
df_subset_0_5 <- df %>%
  filter(treatment %in% c("Heat_treatment_0", "Heat_treatment_5"))
View(df_subset_0_5)
# Filter for Heat_treatment_0 and Heat_treatment_4
df_subset_0_4 <- df %>%
  filter(treatment %in% c("Heat_treatment_0", "Heat_treatment_4"))
# Keep only days where both treatments have data
valid_days <- df_subset_0_4 %>%
  group_by(day) %>%
  filter(n_distinct(treatment) == 2) %>%  # Keep days with both treatments
  pull(day)

df_valid <- df_subset_0_4 %>%
  filter(day %in% valid_days)

# Skip if no valid days remain
if (nrow(df_valid) == 0) {
  cat("\nNo valid days to compare for", treatment, "\n")
  next
}
View(df_subset_0_4)
# Filter for Heat_treatment_0 and Heat_treatment_3
df_subset_0_3 <- df %>%
  filter(treatment %in% c("Heat_treatment_0", "Heat_treatment_3"))
View(df_subset_0_3)
# Filter for Heat_treatment_0 and Heat_treatment_2
df_subset_0_2 <- df %>%
  filter(treatment %in% c("Heat_treatment_0", "Heat_treatment_2"))
View(df_subset_0_2)
# Filter for Heat_treatment_0 and Heat_treatment_1
df_subset_0_1 <- df %>%
  filter(treatment %in% c("Heat_treatment_0", "Heat_treatment_1"))
View(df_subset_0_1)
# Function to convert p-values to asterisks
p_to_asterisk <- function(p) {
  case_when(
    p < 0.001 ~ "***",
    p < 0.01  ~ "**",
    p < 0.05  ~ "*",
    TRUE      ~ "ns"  # Not significant
  )
}
# Create the boxplots
ggplot(df_subset_0_5, aes(x = day, y = prop, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_5" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen viability rate: CT vs. HT5.",
    x = "Day of measurement",
    y = "Pollen viability rate"
  ) +
  coord_cartesian(ylim = c(0, 1)) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#heattreatment 4
ggplot(df_valid, aes(x = day, y = prop, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_4" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen viability rate: CT vs. HT4",
    x = "Day of measurement",
    y = "Pollen viability rate"
  ) +
  coord_cartesian(ylim = c(0, 1)) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#heattreatment 3
ggplot(df_subset_0_3, aes(x = day, y = prop, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_3" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen viability rate: CT vs. HT3",
    x = "Day of measurement",
    y = "Pollen viability rate"
  ) +
  coord_cartesian(ylim = c(0, 1)) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#heat treatment 2
ggplot(df_subset_0_2, aes(x = day, y = prop, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_2" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen viability rate: CT vs. HT2",
    x = "Day of measurement",
    y = "Pollen viability rate"
  ) +
  coord_cartesian(ylim = c(0, 1)) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#heat treatment 1
ggplot(df_subset_0_1, aes(x = day, y = prop, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_1" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen viability rate: CT vs. HT1",
    x = "Day of measurement",
    y = "Pollen viability rate"
  ) +
  coord_cartesian(ylim = c(0, 1)) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# Create the pollen number boxplots
ggplot(df_subset_0_5, aes(x = day, y = total, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_5" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen number: CT vs. HT5",
    x = "Day of measurement",
    y = "Number of pollen measured"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#heattreatment 4
ggplot(df_valid, aes(x = day, y = total, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_4" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen number: CT vs. HT4",
    x = "Day of measurement",
    y = "Number of pollen measured"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#heattreatment 3
ggplot(df_subset_0_3, aes(x = day, y = total, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_3" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen number: CT vs. HT3",
    x = "Day of measurement",
    y = "Number of pollen measured"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#heat treatment 2
ggplot(df_subset_0_2, aes(x = day, y = total, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_2" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen number: CT vs. HT2",
    x = "Day of measurement",
    y = "Number of pollen measured"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#heat treatment 1
ggplot(df_subset_0_1, aes(x = day, y = total, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_1" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen number: CT vs. HT1",
    x = "Day of measurement",
    y = "Number of pollen measured"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#pollen viability boxplot
ggplot(df, aes(x = day, y = prop, fill = treatment)) +
  geom_boxplot() +
  geom_jitter(
    width = 0.2,    # Adjusts horizontal spread of points
    alpha = 0.5,    # Makes points semi-transparent
    color = "black" # Sets point color
  ) +
  facet_wrap(~treatment) +
  labs(title = "Pollen viability", x = "Day of measurement", y = "Pollen viability") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#pollen number boxplot
ggplot(df, aes(x = day, y = total, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Heat_treatment_0" = "steelblue1",
                               "Heat_treatment_1" = "brown1")) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  facet_wrap(~treatment) +
  labs(title = "Pollen number", x = "Day of measurement", y = "Pollen number") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
#create combined
library(dplyr)

# List of your 5 dataframe subsets (replace with your actual subsets)
df_subset_0_1 <- df_subset_0_1 %>% mutate(comparison = "CT vs. Heat_treatment_1")
df_subset_0_2 <- df_subset_0_2 %>% mutate(comparison = "CT vs. Heat_treatment_2")
df_subset_0_3 <- df_subset_0_3 %>% mutate(comparison = "CT vs. Heat_treatment_3")
df_subset_0_4 <- df_valid %>% mutate(comparison = "CT vs. Heat_treatment_4")
df_subset_0_5 <- df_subset_0_5 %>% mutate(comparison = "CT vs. Heat_treatment_5")
# Combine all subsets into one dataframe
combined_df <- bind_rows(
  df_subset_0_1,
  df_subset_0_2,
  df_subset_0_3,
  df_subset_0_4,
  df_subset_0_5
)
library(ggplot2)

ggplot(combined_df, aes(x = day, y = total, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(
    values = c(
      "Heat_treatment_0" = "steelblue1",  # CT is blue
      "Heat_treatment_1" = "brown1",     # Heat treatments are brown
      "Heat_treatment_2" = "brown1",
      "Heat_treatment_3" = "brown1",
      "Heat_treatment_4" = "brown1",
      "Heat_treatment_5" = "brown1"
    )
  ) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  facet_wrap(~ comparison, nrow = 2, ncol = 3) +  # Arrange in a 2x3 grid
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen Number: CT vs. Heat Treatments",
    x = "Day of Measurement",
    y = "Number of Pollen Measured"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
library(rstatix)

# Calculate p-values for each comparison and day
p_values <- combined_df %>%
  group_by(comparison, day) %>%
  wilcox_test(total ~ treatment, p.adjust.method = "none") %>%
  mutate(p_signif = case_when(
    p < 0.001 ~ "***",
    p < 0.01 ~ "**",
    p < 0.05 ~ "*",
    TRUE ~ "ns"
  ))

# Merge p-values back into the combined dataframe
combined_df <- combined_df %>%
  left_join(p_values %>% select(comparison, day, p_signif), by = c("comparison", "day"))

# Create the faceted plot with p-values
ggplot(combined_df, aes(x = day, y = total, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(
    values = c(
      "Heat_treatment_0" = "steelblue1",
      "Heat_treatment_1" = "brown1",
      "Heat_treatment_2" = "brown1",
      "Heat_treatment_3" = "brown1",
      "Heat_treatment_4" = "brown1",
      "Heat_treatment_5" = "brown1"
    )
  ) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  geom_text(
    data = p_values,
    aes(x = 1.5, y = Inf, label = p_signif),  # Position above the boxplots
    vjust = -0.5,
    size = 3.5
  ) +
  facet_wrap(~ comparison, nrow = 2, ncol = 3) +
  labs(
    title = "Pollen Number: CT vs. Heat Treatments",
    x = "Day of Measurement",
    y = "Number of Pollen Measured"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
ggplot(combined_df, aes(x = day, y = prop, fill = treatment)) +
  geom_boxplot() +
  scale_fill_manual(
    values = c(
      "Heat_treatment_0" = "steelblue1",  # CT is blue
      "Heat_treatment_1" = "brown1",     # Heat treatments are brown
      "Heat_treatment_2" = "brown1",
      "Heat_treatment_3" = "brown1",
      "Heat_treatment_4" = "brown1",
      "Heat_treatment_5" = "brown1"
    )
  ) +
  geom_jitter(width = 0.2, alpha = 0.5, color = "black") +
  facet_wrap(~ comparison, nrow = 2, ncol = 3) +  # Arrange in a 2x3 grid
  stat_compare_means(method = "wilcox.test", label = "p.signif") +
  labs(
    title = "Pollen viability rate: CT vs. Heat Treatments",
    x = "Day of Measurement",
    y = "pollen viability rate"
  ) +
  coord_cartesian(ylim = c(0, 1)) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
