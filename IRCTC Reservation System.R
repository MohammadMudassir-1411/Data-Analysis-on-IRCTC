# Load Required Libraries 
library(tidyverse) 
library(lubridate)
library(ggplot2)
library(dplyr)

# Load the Example Dataset 
irctc_data <- read.csv(file.choose())
head(irctc_data)

# Data Preprocessing
irctc_data$Date <- as.Date(irctc_data$Date, format = "%Y-%m-%d")
irctc_data$Month <- month(irctc_data$Date) 
irctc_data$Year <- year(irctc_data$Date) 

# Data Visualization 
# Plotting ticket bookings over time 
ggplot(irctc_data, aes(x = Date)) + geom_line(stat = "count", color = "blue") + labs(title
                                                                                     = "IRCTC Ticket Bookings Over Time", x = "Date", y = "Number of Bookings") 

# Bar chart for bookings by month 
ggplot(irctc_data, aes(x = factor(Month), fill = factor(Month))) + geom_bar() + labs(title 
                                                                                     = "IRCTC Ticket Bookings by Month", x = "Month", y = "Number of Bookings") + 
  scale_x_discrete(labels = month.abb) 

# Count passengers per class
class_counts <- irctc_data %>%
  group_by(Class) %>%
  summarise(Count = n())

# Bar chart of bookings by class
ggplot(class_counts, aes(x = Class, y = Count)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "IRCTC Bookings by Class", x = "Class", y = "Number of Passengers")

