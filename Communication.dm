var/OOC=1
mob/var
	OOCFont = "red"
	SayFont = "blue"
	OSayFont = "blue"
	OOCon=1
	Atton=1
	height = 25
	width =25

mob/verb/Say_Color()
	var/r = input("How much red do you want in you text (0-15 only)?","",0) as num
	var/g = input("How much green do you want in you text (0-15 only)?","",0) as num
	var/b = input("How much blue do you want in you text (0-15 only)?","",0) as num
	if(r >= 15) r = 15
	if(r <= 2) r = 2
	if(g >= 15) g = 15
	if(g <= 2) g = 2
	if(b >= 15) b = 15
	if(b <= 2) b = 2
	if(r == 10) r = "A"
	if(r == 11) r = "B"
	if(r == 12) r = "C"
	if(r == 13) r = "D"
	if(r == 14) r = "E"
	if(g == 10) g = "A"
	if(g == 11) g = "B"
	if(g == 12) g = "C"
	if(g == 13) g = "D"
	if(g == 14) g = "E"
	if(b == 10) b = "A"
	if(b == 11) b = "B"
	if(b == 12) b = "C"
	if(b == 13) b = "D"
	if(b == 14) b = "E"
	if(r == 15) r = "F"
	if(g == 15) g = "F"
	if(b == 15) b = "F"
	usr.SayFont = "#[r][r][g][g][b][b]"
	usr.OSayFont = "#[r][r][g][g][b][b]"

mob/verb/OOC_Color()
	var/r = input("How much red do you want in you text (0-15 only)?","",0) as num
	var/g = input("How much green do you want in you text (0-15 only)?","",0) as num
	var/b = input("How much blue do you want in you text (0-15 only)?","",0) as num
	if(r >= 15) r = 15
	if(r <= 2) r = 2
	if(g >= 15) g = 15
	if(g <= 2) g = 2
	if(b >= 15) b = 15
	if(b <= 2) b = 2
	if(r == 10) r = "A"
	if(r == 11) r = "B"
	if(r == 12) r = "C"
	if(r == 13) r = "D"
	if(r == 14) r = "E"
	if(g == 10) g = "A"
	if(g == 11) g = "B"
	if(g == 12) g = "C"
	if(g == 13) g = "D"
	if(g == 14) g = "E"
	if(b == 10) b = "A"
	if(b == 11) b = "B"
	if(b == 12) b = "C"
	if(b == 13) b = "D"
	if(b == 14) b = "E"
	if(r == 15) r = "F"
	if(g == 15) g = "F"
	if(b == 15) b = "F"
	usr.OOCFont = "#[r][r][g][g][b][b]"

mob/verb
	OOC(msg as text)
		if(msg==""||usr.muted||!global.OOC)
			return
		for(var/mob/M in world)
			if(M.OOCon)
				M << "<font color=[usr.OOCFont]>(<font color = white>World<font color=[usr.OOCFont]>)<font color=[usr.OOCFont]>(<font color = white>[key]<font color=[usr.OOCFont]>)[usr.Oname]<font color=white>: [html_encode(msg)]"

	Say(msg as text)
		if(msg=="")
			return
		viewers() << "<font color=[usr.SayFont]>[usr] says<font color = white>: [html_encode(msg)]"

	Toggle_OOC()
		if(OOCon)
			usr << "Your OOC has been disabled"
			OOCon=0
		else
			usr << "Your OOC has been enabled"
			OOCon=1
	Toggle_Attack_View()
		if(Atton)
			usr << "Your Attack View has been disabled"
			Atton=0
		else
			usr << "Your Attack view has been enabled"
			Atton=1

	Shout(msg as text)
		if(msg=="")
			return
		viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: [html_encode(msg)]"


	Think(msg as text)
		if(msg=="")
			return
		viewers() << "<font color=[usr.SayFont]>[usr] thinks<font color = white>:<i> [html_encode(msg)]</i>"

	Whisper(msg as text)
		if(msg=="")
			return
		for(var/mob/M in viewers())
			M << "<font color=[usr.SayFont]>[usr] whispers something but you can't make quite make out what he says..."
		for(var/mob/M in viewers(2))
			M << "<font color=[usr.SayFont]>[usr] whispers<font color = white>: [html_encode(msg)]"

	Roleplay(msg as text)
		if(msg=="")
			return
		viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr] [html_encode(msg)]<font color = white>*)"

	Turn()
		if(usr.dir==NORTH)
			usr.dir=EAST
			return
		if(usr.dir==EAST)
			usr.dir=SOUTH
			return
		if(usr.dir==SOUTH)
			usr.dir=WEST
			return
		if(usr.dir==WEST)
			usr.dir=NORTH
			return
	Give_Money(mob/M in oviewers())
		var/amount = input("How much Yen would you like to give [M]?") as num
		if(amount > usr.Yen)
			return
		if(amount < 0)
			return
		M.Yen += amount
		usr.Yen -= amount

	Screen_Size()
		var/width=input("Enter the width of the screen, max is 50.") as num
		var/height=input("Enter the height of the screen, max is 50.") as num
		if(width>50)
			usr.width=50
		if(width<1)
			usr.width=1
		if(height>50)
			usr.height=50
		if(height<1)
			usr.height=1
		usr.width = width
		usr.height = height
		client.view="[usr.width]x[usr.height]"


mob/verb/Who()
	var/amount=0
	var/Who={"<html><center>
<head><title>Who's Online</title><body>
<body bgcolor="black"><font family='Comic Sans MS'><font size=2><font color="#0099FF"><b>
</body><html>"}
	for(var/mob/M) if(M.client) amount+=1
	for(var/mob/M) if(M.client) Who+={"<html><center>
<head><title>Who's Online</title><body>
<body bgcolor="black"><font family='Comic Sans MS'><font size=2><font color="205099"><b>
<br><font color=205099>[M.name] ([M.key])
</body><html>"}
	Who+={"<html>
	<head><title></head></title><body>
	<body bgcolor="black"><font family='Comic Sans MS'><font size=2><font color=gray><b>
	<br><br><u>[amount] player(s) online</u>
	</body><html>"}
	usr<<browse(Who,"window=Who;size=200x400")
	Who={"<html><center>
<head><title>Who's Online</title><body>
<body bgcolor="black"><font family='Comic Sans MS'><font size=2><font color="#0099FF"><b>
</body><html>"}

mob/verb/Countdown()
	set category = "Commands"
	viewers()<< "<font color=red><font size=2>30"
	sleep(100)
	viewers()<< "<font color=red><font size=2>20"
	sleep(100)
	viewers()<< "<font color=red><font size=2>10"
	sleep(100)
	viewers()<< "<font color=red><font size=2>0"