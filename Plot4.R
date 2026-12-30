#All subsets, groups and axis formats remain from Plots 1, 2, 3.

#Check the class of of new data as Voltage and Global_reactive_power and change to numeric
class(filtered_data$Voltage)
class(filtered_data$Global_reactive_power)
filtered_data$Voltage <- as.numeric(filtered_data$Voltage)
filtered_data$Global_reactive_power <- as.numeric(filtered_data$Global_reactive_power)
class(filtered_data$Voltage)
class(filtered_data$Global_reactive_power)

#Put on the structure for 4 plots in 1 image
par(mfrow = c(2, 2))

#Start with top left of image with Plot2
plot(date_time, filtered_data$Global_active_power,type = "l",ylab = "Global Active Power (Kilowatts)", xlab = "", xaxt = "n")
axis_dates <- strptime(c("2007-02-01", "2007-02-02", "2007-02-03"),format = "%Y-%m-%d")
axis_positions <- as.numeric(axis_dates)
axis(1,at = axis_positions,labels = c("Thu", "Fri", "Sat"))

#Top right with Voltage
plot(date_time, filtered_data$Voltage, "l", ylab = "Voltage", xlab = "date_time", xaxt = "n")
axis(1,at = axis_positions,labels = c("Thu", "Fri", "Sat"))

#Bottom left with Plot3
plot(date_time, filtered_data$Sub_metering_1, "l", ylab = "Energy sub metering", xlab = "", xaxt = "n")
lines(date_time, filtered_data$Sub_metering_2,col = "red",lty = 1)
lines(date_time, filtered_data$Sub_metering_3,col ="blue",lty=1)
legend("topright",legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),col = c("black", "red", "blue"),lty = 1, bty = "n")
axis(1,at = axis_positions,labels = c("Thu", "Fri", "Sat"))

#Bottom right with Global reactive power
plot(date_time, filtered_data$Global_reactive_power, "l", ylab = "Global_reactive_power", xlab = "date_time", xaxt = "n")
axis(1,at = axis_positions,labels = c("Thu", "Fri", "Sat"))

