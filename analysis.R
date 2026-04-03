# ------------------------------
# 1. load data
# ------------------------------
df <- read.csv("results_merged.csv")

# ------------------------------
# 2. create variables
# ------------------------------
df$diff_accuracy <- df$accuracy_visual - df$accuracy_text
df$diff_total_time <- df$total_time_visual - df$total_time_text

# ------------------------------
# 3. Basic stats (todo)
# ------------------------------
# mean, variance, std. dev., IQR

# ------------------------------
# 4. box plots (todo)
# ------------------------------
# A. total time (visual vs. text)
# B. accuracy (visual vs. text)

# ------------------------------
# 5. paired t-tests
# ------------------------------
# A. Accuracy visual vs. accuracy text 
# B. Total time visual vs. total time text 
t_accuracy <- t.test(df$accuracy_visual, df$accuracy_text, paired = TRUE)
t_total_time <- t.test(df$total_time_visual, df$total_time_text, paired = TRUE)

print("paired t-test: accuracy")
print(t_accuracy)

print("paired t-test: total time")
print(t_total_time)

# ------------------------------
# 6. distribution histograms (incomplete)
# ------------------------------
# A. Dist. of differences in accuracy
# B. Dist. of differences in total time

hist(
  df$diff_accuracy,
  xlab = "Visual accuracy - text accuracy",
  main= "",
  breaks = 15
)


hist(
  df$diff_total_time,
  xlab = "Visual time - text time",
  main= "",
  breaks = 15
)

# ------------------------------
# 7. scatter plots
# ------------------------------

# A. accuracy vs total time
plot(
  df$total_time_visual, df$accuracy_visual,
  col = "blue",
  pch = 16,
  xlab = "Total Time",
  ylab = "Accuracy",
)

points(
  df$total_time_text, df$accuracy_text,
  col = "red",
  pch = 17
)

legend(
  "topright",
  legend = c("Visual", "Text"),
  col = c("blue", "red"),
  pch = c(16, 17)
)

# B. visual vs text accuracy
plot(
  df$accuracy_text, df$accuracy_visual,
  xlab = "Accuracy (Text)",
  ylab = "Accuracy (Visual)",
  pch = 16
)

abline(0, 1, col = "red", lty = 2)



# C. visual vs text total time
plot(
  df$total_time_text, df$total_time_visual,
  xlab = "Total Time (Text)",
  ylab = "Total Time (Visual)",
  pch = 16
)

abline(0, 1, col = "red", lty = 2)