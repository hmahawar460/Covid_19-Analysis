rm(list = ls()) #remove all the variables stored previously
library(Hmisc)

data <- read.csv("C:/Users/mahaw/Downloads/archive/COVID19_line_list_data.csv")
describe(data) #Hmisc command

#Cleaned up the Data
data$death_dummy = as.integer(data$death != 0)
data$recovery_dummy = as.integer(data$recovered != 0)

# death rate
cat("No of Deaths :", sum(data$death_dummy) / nrow(data), "\n")

#Age
dead =  subset(data, death_dummy == 1)
alive = subset(data, death_dummy == 0)

mean(dead$age, na.rm = TRUE) #68.58
mean(alive$age, na.rm = TRUE) #48.07

#T Test
t.test(alive$age, dead$age, alternative = "two.sided", conf.level = 0.99)
#The value of p is ~ 0 so we reject the null hypothesis and conclude that
#this is statistically significant.

#GENDER
men =  subset(data, gender == "male")
women = subset(data, gender == "female")

mean(men$death_dummy, na.rm = TRUE) #84.6%
mean(women$death_dummy, na.rm = TRUE) #36.6%

#T Test
t.test(men$death_dummy, women$death_dummy, alternative = "two.sided", conf.level = 0.99)
# 99% confidence : man havefrom 0.8% to 8.8% higher chance of dying.
#p-value = 0.002 < 0.05 so this is statistically significant.

# Create death_dummy column
data$death_dummy <- as.integer(data$death != 0)

# Save cleaned dataset
data[] <- lapply(data, function(x) {
  if (is.character(x))
    iconv(x, from = "", to = "ASCII//TRANSLIT")
  else
    x
})

write.csv(
  data,
  "C:/Users/mahaw/Downloads/archive/COVID19_ascii.csv",
  row.names = FALSE
)
