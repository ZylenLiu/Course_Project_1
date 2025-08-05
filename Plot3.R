setwd('~/Desktop')

# 1. Read the data file
data_file <- "household_power_consumption.txt"
data <- read.table(data_file, header = TRUE, sep = ";", na.strings = "?", stringsAsFactors = FALSE)

# 2. Convert the 'Date' column to Date class
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")

# 3. Filter the data for the dates 2007-02-01 and 2007-02-02
subset_data <- subset(data, Date >= as.Date("2007-02-01") & Date <= as.Date("2007-02-02"))

# 4. Combine Date and Time into a single datetime variable
datetime <- strptime(paste(subset_data$Date, subset_data$Time), format = "%Y-%m-%d %H:%M:%S")

# 5. Open PNG graphics device
png("plot3.png", width = 480, height = 480)

# 6. Plot Sub_metering_1
plot(datetime,
     subset_data$Sub_metering_1,
     type = "l",                            # Line plot
     col = "black",                         # First line color
     xlab = "",                             # No x-axis label
     ylab = "Energy sub metering"          # y-axis label
)

# 7. Add Sub_metering_2 (in red)
lines(datetime, subset_data$Sub_metering_2, col = "red")

# 8. Add Sub_metering_3 (in blue)
lines(datetime, subset_data$Sub_metering_3, col = "blue")

# 9. Add legend at top right
legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1                              # Line type
)

# 10. Close the graphics device
dev.off()
