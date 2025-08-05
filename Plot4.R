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
png("plot4.png", width = 480, height = 480)

# 6. Set layout to 2x2
par(mfrow = c(2, 2))

# 7. Top-left: Global Active Power
plot(datetime,
     subset_data$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power"
)

# 8. Top-right: Voltage
plot(datetime,
     subset_data$Voltage,
     type = "l",
     xlab = "datetime",
     ylab = "Voltage"
)

# 9. Bottom-left: Energy sub metering
plot(datetime,
     subset_data$Sub_metering_1,
     type = "l",
     xlab = "",
     ylab = "Energy sub metering",
     col = "black"
)
lines(datetime, subset_data$Sub_metering_2, col = "red")
lines(datetime, subset_data$Sub_metering_3, col = "blue")
legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1,
       bty = "n"  # no box around legend
)

# 10. Bottom-right: Global Reactive Power
plot(datetime,
     subset_data$Global_reactive_power,
     type = "l",
     xlab = "datetime",
     ylab = "Global_reactive_power"
)

# 11. Close the graphics device
dev.off()
