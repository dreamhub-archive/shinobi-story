client/script="<STYLE>BODY {background: black; color:white; font-size: 2; font-weight: bold; font-family: 'Calibri'}</STYLE>"
world
	hub="YukayKaryuu.ShinobiOrigins"
	view = "25x25"
	name = "Shinobi Origins"
	status = "<font color=red><font size=2>Shinobi Origins Roleplay V1.0"
	tick_lag=1
	cache_lifespan=0
	loop_checks=0
	New()
		..()

		spawn Begin()

		for(var/area/outside/O in world)	// Look for outside areas
			spawn() O.daycycle()			// begin the daycycle
	Del()
		..()

proc/Begin()
	LoadRanks()
	LoadChronicle()
	Load_Ban()
	LoadLogs()



var
	Admin_Logs="<html><body><center>"

proc/SaveLogs()
	var/savefile/S=new("Admin Logs")
	S["Admin Logs"]<<Admin_Logs
proc/LoadLogs() if(fexists("Admin Logs"))
	var/savefile/S=new("Admin Logs")
	S["Admin Logs"]>>Admin_Logs

