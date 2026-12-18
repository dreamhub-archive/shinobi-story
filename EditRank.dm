var/global/Ranks={"
		<html><center><body bgcolor=black><font size = 4><font color ="green"><MARQUEE BEHAVIOR="alternate" bgcolor="white">The Ranks</MARQUEE></font><font color ="white"><br><br>
<font color=green><center><br>Konohagakure</br></center>
<br>Hokage: [Hokage]</br>
<br>CouncilMen:</br>
<br>Academy Headmaster:</br>
<br>Anbu Captain:</br>
<br>Police Captain:</br>
<br>Chuunin Instructor:</br>
<br>Medical Corp. Leader: </br>
<br></font>
<br><center><font color=lightblue>Kirigakure</br></center>
<br>Mizukage:[Mizukage]</br>
<br>Councilmen:</br>
<br>Academy Headmaster:</br>
<br>Anbu Captain:</br>
<br>Police Captain:</br>
<br>Chuunin Instructor:</br>
<br>Medical Corp. Leader:
<br>
<br></font>
<br><center><font color=yellow>Sunagakure</br></center>
<br>Kazekage:[Kazekage]</br>
<br>Councilmen: </br>
<br>Academy Headmaster:</br>
<br>Anbu Captain:</br>
<br>Chunin Instructor:</br>
<br>Medical Corp. Leader:
<br></font>"}

var/global/EditRanks=0

mob/verb/Ranks()
	set category="Commands"
	usr<<browse(global.Ranks,"window=Story;size=400x400")


mob/Admin/verb/Edit_Ranks()
	set category="Admin"
	if(!global.EditRanks)
		global.EditRanks=1
		for(var/mob/M in world)
			M << "<b>[usr] is editing the Ranks...</b>"
		global.Ranks=input(usr,"Edit!","Edit Ranks",/*default*/ Ranks) as message
		for(var/mob/F in world)
			F<<"<b>[usr] is done editing the Ranks...</b>"
		global.EditRanks=0


		usr << "<b>Someone is already editing the Ranks."

proc/Save_Rank()
	var/savefile/S=new("Ranks")
	S["Ranks"]<<global.Ranks

proc/Load_Rank()
	if(fexists("Ranks"))
		var/savefile/S=new("Ranks")
		S["Ranks"]>>global.Ranks