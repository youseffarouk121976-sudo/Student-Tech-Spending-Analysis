#1 Import =================
num    <- read.csv("Student_Tech_Spending_Numeric.csv")
cat_df <- read.csv("Student_Career_Preferences_Categorical.csv")

names(num); names(cat_df)
str(num);   str(cat_df)
View(num);  View(cat_df)
print(head(num)); print(head(cat_df))

# ================= 2. Merge & Cleaning =================
df <- merge(num, cat_df, by = "student_id")

# Convert empty strings in text columns to NA
for (col in names(df)) {
  if (is.character(df[[col]])) df[[col]][trimws(df[[col]]) == ""] <- NA
}

dim(df)
names(df)
colSums(is.na(df))         

#3 EDA =================
vars <- names(df)[sapply(df, is.numeric)]
vars

for (v in vars) {
  x <- df[[v]]
  cat("\n=====", v, "=====\n")
  print(c(mean   = mean(x, na.rm = TRUE),
          median = median(x, na.rm = TRUE),
          var    = var(x, na.rm = TRUE),
          sd     = sd(x, na.rm = TRUE),
          IQR    = IQR(x, na.rm = TRUE)))
  print(range(x, na.rm = TRUE))
  print(fivenum(x, na.rm = TRUE))
  print(summary(x))
}

# Histograms
par(mfrow = c(2, 3))
for (v in vars) hist(df[[v]], main = paste("Histogram of", v),
                     xlab = v, col = "steelblue")
par(mfrow = c(1, 1))

# Boxplots
par(mfrow = c(2, 3))
for (v in vars) boxplot(df[[v]], main = paste("Boxplot of", v),
                        col = "orange")
par(mfrow = c(1, 1))

# Bar charts 
cats <- c("preferred_track", "primary_os", "internship_completed",
          "r_proficiency_level", "employment_status")
par(mfrow = c(2, 3))
for (v in cats) barplot(table(df[[v]]), main = v, col = "seagreen",
                        cex.names = 0.7)
par(mfrow = c(1, 1))

# ================= 4. Chi-Square =================
tab <- xtabs(~ preferred_track + internship_completed, data = df)
print(tab)
prop.table(tab, margin = 1)    # row proportions
prop.table(tab, margin = 2)    # column proportions

test <- chisq.test(tab)
test$observed
test$expected
test

# Cramer's V
n <- sum(tab)
k <- min(nrow(tab), ncol(tab)) - 1
cramers_v <- sqrt(as.numeric(test$statistic) / (n * k))
cramers_v
 
# Histograms + Boxplots 
for (v in vars) {
  lab <- pretty_name(v)
  x <- na.omit(df[[v]])
  
  png(paste0("plots/hist_", v, ".png"), width = 1600, height = 1100, res = 200)
  hist(x, main = paste("Distribution of", lab), xlab = lab,
       ylab = "Number of Students", col = "skyblue", border = "black")
  dev.off()
  
  png(paste0("plots/box_", v, ".png"), width = 1200, height = 1100, res = 200)
  boxplot(x, main = paste("Boxplot of", lab), ylab = lab,
          col = "lightgreen")
  dev.off()
}

# Bar charts 
for (v in cats) {
  tb <- table(df[[v]])
  png(paste0("plots/bar_", v, ".png"), width = 1600, height = 1100, res = 200)
  bp <- barplot(tb, main = pretty_name(v), xlab = pretty_name(v),
                ylab = "Number of Students", col = "skyblue",
                border = "black", ylim = c(0, max(tb) * 1.15),
                cex.names = 0.9)
  text(bp, tb, labels = tb, pos = 3)
  dev.off()
}




# 5
any(test$expected < 5)   

#
cat(sprintf("chi2(%d, N = %d) = %.2f, p = %.3f, Cramer's V = %.2f\n",
            test$parameter, n, test$statistic, test$p.value, cramers_v))





