#As before some changes ans conversions have been made in Plot1 and Plot2
#Check the class of new colums
class(filtered_data$Sub_metering_1)
class(filtered_data$Sub_metering_2)
class(filtered_data$Sub_metering_3)
#Convert character classes to numeric then check
filtered_data$Sub_metering_1 <- as.numeric(filtered_data$Sub_metering_1)
filtered_data$Sub_metering_2 <- as.numeric(filtered_data$Sub_metering_2)
class(filtered_data$Sub_metering_1)
class(filtered_data$Sub_metering_2)

#Plot the submettering 1 in black line
plot(date_time, filtered_data$Sub_metering_1, "l", ylab = "Energy sub metering", xlab = "", xaxt = "n")
#add legend
legend("topright",legend = "Sub_metering_1",lty = 1,col = "black")

#Add new line for submettering 2 in red 
lines(date_time, filtered_data$Sub_metering_2,col = "red",lty = 1)
#update the legend box
legend("topright",legend = c("Sub_metering_1", "Sub_metering_2"),col = c("black", "red"),lty = 1)

#Add new line for submettering 2 in blue
lines(date_time, filtered_data$Sub_metering_3,col ="blue",lty=1)
#Update legend box
legend("topright",legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),col = c("black", "red", "blue"),lty = 1)

#Custom weekdays label on x
axis(1,at = axis_positions,labels = c("Thu", "Fri", "Sat"))

