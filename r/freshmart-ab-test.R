# =====================================================
# FreshMart Grocery Chain - Group Work 2
# Part C: A/B Testing - Loyalty App Checkout (R)
# Course: Statistics and Predictive Analytics for Decision-Making
# Author: Group 5 (Aaliya, Azra, Fathima, Shubhangi, Shruti)
# =====================================================


# =====================================================
# C1. DESCRIBE THE TEST RESULTS
# =====================================================

# Load the A/B test data into a data frame called 'ab'
ab <- read.csv("GW2_FreshMart_ABTest.csv")

# Show the data to confirm it loaded correctly
print(ab)

# Q23: conversion rate = loyalty sign-ups / visitors, for each group
pA <- ab$Loyalty_Signups[1] / ab$Visitors_n[1]   # Group A: old checkout
pB <- ab$Loyalty_Signups[2] / ab$Visitors_n[2]   # Group B: new checkout

cat("Conversion rate A (old checkout):", round(pA, 4), "=", round(pA * 100, 1), "%\n")
cat("Conversion rate B (new checkout):", round(pB, 4), "=", round(pB * 100, 1), "%\n")

# Q24: bar chart of the two conversion rates with value labels and error bars
# Error bars show a 95% confidence interval for each rate: p +/- 1.96 x sqrt(p(1-p)/n)
rates <- c(pA, pB) * 100                                        # in percent
se_each <- sqrt(c(pA * (1 - pA) / ab$Visitors_n[1],
                  pB * (1 - pB) / ab$Visitors_n[2])) * 100      # standard errors in percent
lower <- rates - 1.96 * se_each
upper <- rates + 1.96 * se_each

bars <- barplot(rates,
                names.arg = c("A: Old Checkout", "B: New Checkout"),
                col = c("grey70", "seagreen"),
                ylim = c(0, 25),
                main = "Loyalty Sign-up Rate: Old vs New Checkout",
                xlab = "Checkout version",
                ylab = "Conversion rate (%)")
arrows(bars, lower, bars, upper, angle = 90, code = 3, length = 0.1, lwd = 2)  # error bars
text(bars, upper + 1.2, labels = paste0(round(rates, 1), "%"), font = 2)      # value labels

# Q25: absolute lift = difference in percentage points
lift <- pB - pA
cat("Absolute lift:", round(lift * 100, 1), "percentage points\n")
cat("Relative lift:", round(lift / pA * 100, 1), "% higher than the old checkout\n")

# Q26: extra sign-ups per week if 10,000 customers pass through checkouts
weekly_customers <- 10000
extra_signups <- weekly_customers * lift
cat("Extra loyalty sign-ups per week (per 10,000 customers):", round(extra_signups), "\n")

# =====================================================
# C2. TWO-PROPORTION Z-TEST
# =====================================================

# Step 1 (Q27): hypotheses
# H0: pB = pA  (the new checkout does NOT change the sign-up rate)
# H1: pB != pA (the new checkout DOES change the sign-up rate; two-tailed)
# Significance level: alpha = 0.05

# Step 2 (Q28): pooled proportion = all sign-ups / all visitors
p_pool <- sum(ab$Loyalty_Signups) / sum(ab$Visitors_n)
cat("Pooled proportion:", round(p_pool, 4), "\n")

# Step 3 (Q29): standard error under H0
SE <- sqrt(p_pool * (1 - p_pool) * (1 / ab$Visitors_n[1] + 1 / ab$Visitors_n[2]))
cat("Standard error:", round(SE, 6), "\n")

# Step 4 (Q30): z-statistic
z <- (pB - pA) / SE
cat("z-statistic:", round(z, 4), "\n")

# Step 5 (Q31): two-tailed p-value
p_val <- 2 * (1 - pnorm(abs(z)))
cat("p-value:", round(p_val, 6), "\n")

# Q32: decision at alpha = 0.05
alpha <- 0.05
if (p_val < alpha) {
  cat("Decision: p-value", round(p_val, 4), "< 0.05, so REJECT H0.\n")
  cat("The difference in sign-up rates is statistically significant.\n")
} else {
  cat("Decision: p-value", round(p_val, 4), ">= 0.05, so FAIL TO REJECT H0.\n")
}
# Check: R's built-in test gives the same p-value (X-squared = z squared)
print(prop.test(x = ab$Loyalty_Signups, n = ab$Visitors_n, correct = FALSE))

# =====================================================
# C3. REVENUE IMPACT
# =====================================================

# Q34: annual revenue uplift per 10,000 visitors
extra_per_10k <- 400            # additional sign-ups per 10,000 visitors (from Q26)
spend_per_member <- 45          # members spend $45 more per year than non-members
uplift <- extra_per_10k * spend_per_member
cat("Projected annual revenue uplift per 10,000 visitors: $", format(uplift, big.mark = ","), "\n")