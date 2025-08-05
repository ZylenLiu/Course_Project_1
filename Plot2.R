setwd('~/Desktop')

# 1. Read the data file
data_file <- "household_power_consumption.txt"
data <- read.table(data_file, header = TRUE, sep = ";", na.strings = "?", stringsAsFactors = FALSE)

# 2. Convert the 'Date' column to Date class
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")

# 3. Filter the data for the dates 2007-02-01 and 2007-02-02
subset_data <- subset(data, Date >= as.Date("2007-02-01") & Date <= as.Date("2007-02-02"))

# 4. Combine Date and Time columns into a single datetime column
datetime <- strptime(paste(subset_data$Date, subset_data$Time), format = "%Y-%m-%d %H:%M:%S")

# 5. Open PNG graphics device
png("plot2.png", width = 480, height = 480)

# 6. Create a line plot of Global Active Power over time
plot(datetime,
     subset_data$Global_active_power,
     type = "l",                          # Line plot
     xlab = "",                           # No x-axis label
     ylab = "Global Active Power (kilowatts)"  # y-axis label
)

# 7. Close the graphics device
dev.off()