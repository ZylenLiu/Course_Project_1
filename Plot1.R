setwd('~/Desktop')

# 1. Read the data file
data_file <- "household_power_consumption.txt"
data <- read.table(data_file, header = TRUE, sep = ";", na.strings = "?", stringsAsFactors = FALSE)

# 2. Convert the 'Date' column to Date class
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")

# 3. Filter the data for the dates 2007-02-01 and 2007-02-02
subset_data <- subset(data, Date >= as.Date("2007-02-01") & Date <= as.Date("2007-02-02"))

# 4. Open PNG graphics device
png("plot1.png", width = 480, height = 480)

# 5. Create histogram of Global Active Power
hist(subset_data$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)",
     ylab = "Frequency")

# 6. Close the graphics device
dev.off()