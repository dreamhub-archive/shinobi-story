mob/verb/Guide()

	set name ="Guide"
	set category = "Commands"
	switch(input("What do you need? ","Help",) in list("Training","Walkthrough","Cancel"))
		if("Training")
			usr.Training()
		if("Walkthrough")
			usr << link("http://s1.zetaboards.com/Shinobi_Story_Online/forum/894454/")




mob/proc/Training()
	var/helptext = {"
		<html>
		<STYLE>BODY {font-family: Verdana}</STYLE>
		<head>
		<title>Training</title>
		</head>
		<body bgcolor=black text=red>
		<center><h2>Training</h2></center><hr>
		<p><font size=3> Cliff Climbing:</font><br>
		Health & Physical Stats
		<p>Water Walking:<br>
		Chakra & Chakra Stats
		<p>Sparring:<br>
		Stamina & Physical Stats & Taijutsu
		<p>Using Jutsu:<br>
		Chakra & Chakra Stats & Jtusu's Type Stats.

		<p>
		<br>
		</body>
		</html>
		"}
	usr << browse(helptext)




