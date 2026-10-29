################################################################################
# testheader
################################################################################
#
# Carson Ocker
# cco67@miami.edu
# 09/10/2026
#
# Description
#
################################################################################
# Dates seem simple but are complex!
x1 <- "2010-10-01"
x2 <- "2010/10/01" 
x3 <- "01/10/2010"  # Which is day, which is month?
x4 <- "October 1, 2010"
x5 <- "1 Oct 2010"


#Creating data time objects from strings
my_date <- "10-21-2025"
my_date <- mdy("10-21-2025")
class(my_date)

my_date



#Time Spans
school_foundation <- mdy("February 1, 1943")
school_age <- today() - school_foundation
school_age
#Time difference of 30577 days

#Duration vs periods

a_date <- mdy_hms("Nov 1, 2025 02:01:01", tz = "America/New_York")
a_date

#Lets add one day to thsi date

a_date + ddays(1)

a_date + days(1) 

#What happened here? Daylight Saving Time ends on Nov 2, 2025 at 01:00
#These functions return different objects

ddays(1)

days(1)
