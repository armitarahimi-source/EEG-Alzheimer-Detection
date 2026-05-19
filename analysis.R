# EEG Alzheimer Detection - Analysis
# Dataset: OpenNeuro ds004504
# Author: Armita Rahimi

# Load data
data <- read.table("participants.txt", header=TRUE, sep="	")

# Summary
summary(data)

# Plot 1: MMSE by Group
png("MMSE_plot.png")
boxplot(MMSE ~ Group, data=data,
        main="MMSE Score by Group",
        xlab="Group (A=Alzheimer, C=Control, F=FTD)",
        ylab="MMSE Score",
        col=c("tomato", "steelblue", "gold"))
dev.off()

# Plot 2: Age Distribution
png("Age_plot.png")
hist(data$Age,
     main="Age Distribution by Group",
     xlab="Age",
     col="lightblue",
     border="white")
dev.off()
