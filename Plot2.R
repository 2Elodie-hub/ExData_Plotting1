#Dataset : Household Power Consuption
#Date conversion to Date formatwas done in Plot1 
# Missing values replaced "?" to NA done in Plot1

# filtered_data is dates of the 1/02/2007 to 2/02/2007 done for plot1, recheck the the number of observations
table(filtered_data$Date)
#Combine Date and Time as a datetime variable in year, month, day, hour, minute , second
date_time <- paste(filtered_data$Date, filtered_data$Time)
date_time <- strptime(date_time, format = "%Y-%m-%d %H:%M:%S")

#Create line plot for Global Active Power against datetime, no title for x axis
plot(date_time, filtered_data$Global_active_power,type = "l",ylab = "Global Active Power (Kilowatts)", xlab = "", xaxt = "n")

#Place the days on x axis
axis_dates <- strptime(c("2007-02-01", "2007-02-02", "2007-02-03"),format = "%Y-%m-%d")
#Convertions to numeric data
axis_positions <- as.numeric(axis_dates)
#Custom weekdays label on x
axis(1,at = axis_positions,labels = c("Thu", "Fri", "Sat"))
