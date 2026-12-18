mob/var
	mhour=0
	mminute=0
	mdays=0
	mweeks=0
	age=0
	year=1



mob/proc/age()
	spawn while(1)
		sleep(10)
		usr.mminute+=1
		if(usr.mminute>=60)
			usr.mhour+=1
			usr.mminute=0
		if(usr.mhour==24)
			usr.mhour=0
			usr.mdays+=1
		if(usr.mdays==7)
			usr.mweeks+=1
			usr.mdays=0
		if(usr.mweeks==4)
			usr.mweeks=0
		if(usr.mweeks==1)
			usr.Age+=1
		return


var/minute=0
var/hour=0
var/chour=12
var/ampm="AM"
var/day="Sunday"
var/dayn=1
proc/Time()
	spawn while(1)
		sleep(10)
		minute+=1
		if(minute>=60)
			hour+=1
			chour+=1
			minute=0
		if(chour==13)
			chour=1
		if(hour==13)
			ampm="PM"
		if(hour==24)
			dayn+=1
			if(dayn==2)
				day="Monday"
			if(dayn==3)
				day="Tuesday"
			if(dayn==4)
				day="Wendsday"
			if(dayn==5)
				day="Thursday"
			if(dayn==6)
				day="Friday"
			if(dayn==7)
				day="Saturday"
			if(dayn==8)
				dayn=1
				day="Sunday"
			chour=1
			ampm="AM"
			hour=0

world/proc
	SaveTime()
		var/savefile/F = new("time_data.sav")
		F.cd = "/time/"
		F["minute"]<<minute
		F["hour"]<<hour
		F["chour"]<<chour
		F["ampm"]<<ampm
		F["day"]<<day
		F["dayn"]<<dayn
	LoadTime()
		var/savefile/F = new("time_data.sav")
		F.cd = "/time/"
		F["minute"]>>minute
		F["hour"]>>hour
		F["chour"]>>chour
		F["ampm"]>>ampm
		F["day"]>>day
		F["dayn"]>>dayn
		if(!minute)
			minute=1
		if(!hour)
			hour=0
		if(!chour)
			chour=12
		if(!ampm)
			ampm="AM"
		if(!day)
			day="Sunday"
		if(!dayn)
			dayn=1
world
	New()
		LoadTime()
		Time()
	Del()
		SaveTime()

mob/Login()
	age()
mob/Stat()
	statpanel("Time")
	stat("This info is just for the game, The time here, is not real time")
	stat("Time :", "[chour],[minute],[ampm]")
	stat("Day :", "[day]")
	stat("Weeks :", "[usr.mweeks]")
	stat("Days :", "[usr.mdays]")
	stat("Time :", "[usr.mhour], [usr.mminute]")
