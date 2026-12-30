#Load dataset
household_power_consumption <- read.csv("C:/Users/lodng/Desktop/datasciencecoursera/household_power_consumption.txt", header=FALSE, sep=";")
household_power_consumption <- read.csv("C:/Users/lodng/Desktop/datasciencecoursera/household_power_consumption.txt", header=TRUE, sep=";" )
names(household_power_consumption)
#Replace missing values (?) with NA
colSums(household_power_consumption == "?", na.rm = TRUE)
household_power_consumption[household_power_consumption == "?"] <- NA
colSums(is.na(household_power_consumption))
#Convert dates into Date format
household_power_consumption$Date <- as.Date(household_power_consumption$Date, format="%d/%m/%Y")
#Is "Global Active Power" numeric?
class(household_power_consumption$Global_active_power)
#Convert "Global Active Power" as numeric
household_power_consumption$Global_active_power <- as.numeric(household_power_consumption$Global_active_power)
class(household_power_consumption$Global_active_power)
# Focus on 1/02/2007 to 2/02/2007
subset(household_power_consumption,newDate >= "2007-02-01" & newDate <= "2007-02-02")
filtered_data <- subset(household_power_consumption, Date >= "2007-02-01" & Date <= "2007-02-02")
nrow(filtered_data)
# Build the histogram : red, x title as Global Active Power (Kilowatts), main title as Global Active Power, y axix range from 0 to 1200, format of y axis
hist(filtered_data$Global_active_power, col="red",xlab="Global Active Power (Kilowatts)",main="Global Active Power", ylim=c(0,1200), yaxt="n")
axis(2, at=seq(0,1200,by=200))


