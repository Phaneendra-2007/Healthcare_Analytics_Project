library(ggplot2)

students <- read.csv("student_scores.csv")

write.csv(students,
          "cleaned_student_scores.csv",
          row.names = FALSE)

students$Average <- rowMeans(
  students[,c("Math","Science","English")]
)

summary(students)

png("marks_distribution.png")

ggplot(students,
       aes(x = Average)) +
  geom_histogram(fill = "skyblue",
                 color = "black",
                 bins = 5) +
  ggtitle("Average Marks Distribution")

dev.off()

subject_means <- data.frame(
  Subject = c("Math","Science","English"),
  Mean = c(mean(students$Math),
           mean(students$Science),
           mean(students$English))
)

png("subject_comparison.png")

ggplot(subject_means,
       aes(x = Subject,
           y = Mean,
           fill = Subject)) +
  geom_bar(stat = "identity") +
  ggtitle("Subject Wise Average Scores")

dev.off()

png("performance_trend.png")

ggplot(students,
       aes(x = StudentID,
           y = Average)) +
  geom_line(color = "blue") +
  geom_point(size = 3) +
  ggtitle("Student Performance Trend")

dev.off()

print("Analysis Completed")