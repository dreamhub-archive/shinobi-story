mob/var/oicon=null
mob/var/muted = 0
mob/var/Admin = 0
mob/var/Moderator = 0
mob/var/Musicon=1
mob/var/songplaying=0
var/adminlog={"<html><title>Admin log</title><body>
"}
mob/proc
	Add_Admin()
		src.Admin = 1
		src.verbs += typesof(/mob/Admin/verb/)
		src.verbs += typesof(/mob/Mod/verb/)

	Add_Mod()
		src.Moderator = 1
		src.verbs += typesof(/mob/Mod/verb/)

	Remove_Admin()
		src.Admin = 0
		src.verbs -= typesof(/mob/Admin/verb/)
		src.verbs -= typesof(/mob/Mod/verb/)

	Remove_Mod()
		src.Moderator = 0
		src.verbs -= typesof(/mob/Mod/verb/)


mob/Admin
	verb
		Send_To_Spawn(atom/O in world)
			if(usr.Village == "Konohagakure")
				A.loc=locate(52,58,20)
			if(usr.Village == "Kirigakure")
				A.loc=locate(123,179,3)
			if(usr.Village == "Sunagakure")
				A.loc=locate(64,181,9)
			if(usr.Class == "Missing")
				A.loc=locate(65,103,2)
			if(usr.Dead)
				A.loc=locate(289,11,20)

		Force_KO(mob/M in world)
			set category = "Admin"
			if(alert("Are you sure you want to cast death on [M]?","Death","Yes","No") == "Yes")
				A.Health = 0
				A.Ko(usr)
				if(A)
					A.KO=1
				A.icon += 'Base_Tan.dmi'
				A.icon_state += "KO"
				usr.move=0
				sleep(300)
				usr.move=1
		IP_Detect(mob/M in world)
			set category="Admin"
			usr << "[M]'s IP = [M.client.address]"
			for(var/mob/F in world)
				if(F.client.address==M.client.address)
					usr << "Matching IPs = [F]"

		TakeVerb(mob/M in world)
			set name = "Take Verb"
			set category = "Admin"
			var/varPeople = list()
			for(var/mob/T in world)
				varPeople += T
			input("Who would you to take a verb from?","Take Verb") in varPeople + list("Cancel")
			var/varVerb = input("What verb would you like to take from [A:name]?","Take Verb") in A:verbs + list("Cancel")
			if(varVerb != "Cancel" && M:key != null)
				A:verbs -= varVerb
			AutoSave()

		View_Admin_Log()
			set category = "Admin"
			usr<<browse(Admin_Logs)
		Give_Kyuubi(mob/M in world)
			set category = "Admin"
			M.contents += new/obj/Kyuubi


		Give_Sanbi(mob/M in world)
			set category = "Admin"
			M.contents += new/obj/Sanbi

		Admin_Who()
			set category = "Admin"
			for(var/mob/M in world)
				if(M.Admin)
					usr <<"[M] is an admin"
				if(M.Moderator)
					usr <<"[M] is a moderator"

		XYZ_Teleport(mob/M in world)
			set category="Admin"

			var/x = input("Please enter the X coordinate") as num
			var/y = input("Please enter the Y coordinate") as num
			var/z = input("Please enter the Z coordinate") as num
			switch(input("Are you sure you wish to teleport [M] to [x],[y],[z]?") in list ("Yes","No"))
				if("Yes")
					M.loc = locate(x,y,z)
				if("No")
					return

		Give_Admin(mob/M in world)
			set category="Admin"
			world << "<font color=yellow>Admin Information:<font color=silver>[M] has been given Admin status!"
			M.Add_Admin()
			M.Admin = 1
			Save()
			Admin_Logs+="<br>[usr] uses Give Admin on [M]."
			SaveLogs()

		Give_Mod(mob/M in world)
			set category="Admin"
			world << "<font color=yellow>Admin Information:<font color=silver>[M] has been given Moderator status!"
			M.Add_Mod()
			M.Moderator = 1
			Save()
			Admin_Logs+="<br>[usr] uses Give Mod on [M]."
			SaveLogs()

		Give_Jutsu(mob/M in world)
			set category="Admin"
			var/list/list1=new/list
			list1+=typesof(/obj/Doujutsu/)
			list1+=typesof(/obj/Ninjutsu/)
			list1+=typesof(/obj/Genjutsu/)
			list1+=typesof(/obj/Taijutsu/)
			list1+=typesof(/obj/Senjutsu/)
			var/Choice=input("Please select the Jutsu you would like to teach to [M]") in list1
			usr << "You gave [M] the ability to use [Choice]"
			M.contents+=new Choice
			Admin_Logs+="<br>[usr] uses Give Jutsu [Choice] on [M]."
			SaveLogs()

		Give_Rank(mob/M in world)
			set category="Admin"
			switch(input("What rank would you like to give [M]?") in list("Hokage","Mizukage","Kazekage","Leaf Councillor 1","Leaf Councillor 2","Leaf Anbu Captain","Academy Headmaster","Leaf Head Chuunin Instructor","Police Captain","Toad Sage","Snake Sage","Slug Sage","Nichibotsu Leader","Sage of the Six Paths","Farmer","Cancel"))
				if("Hokage")
					Hokage=M.key
					M.Class="Hokage"
					M.Cap=1200
					M.contents += new/obj/Hokage
					Admin_Logs+="<br>[usr] uses Give Rank (Hokage) on [M]."
				if("Mizukage")
					M.Class="Mizukage"
					Mizukage=M.key
					M.contents += new/obj/Mizukage
					Admin_Logs+="<br>[usr] uses Give Rank (Mizukage) on [M]."
					M.Cap=12000
				if("Kazekage")
					M.Class="Kazekage"
					Kazekage=M.key
					M.contents += new/obj/Kazekage
					Admin_Logs+="<br>[usr] uses Give Rank (Kazekage) on [M]."
					M.Cap=12000
				if("Farmer")
					M.Class="Farmer"
					Kazekage=M.key
					M.contents += new/obj/Farmer
					M.contents += new/obj/items/Food/Carrot_Seeds
					M.contents += new/obj/items/Food/Cabbage_Seeds
					M.contents += new/obj/items/Food/Turnip_Seeds
					M.contents += new/obj/items/Food/Tomato_Seeds
					Admin_Logs+="<br>[usr] uses Give Rank (Farmer) on [M]."
					M.Cap=80
				if("Leaf Councillor 1")
					Leaf_Council=M.key
					M.contents += new/obj/Leaf_Council
					Admin_Logs+="<br>[usr] uses Give Rank (Leaf Councillor 1) on [M]."
				if("Police Captain")
					Police_Captain=M.key
					M.contents += new/obj/Police_Captain
					Admin_Logs+="<br>[usr] uses Give Rank (Police Captain) on [M]."
				if("Leaf Councillor 2")
					Leaf_Council1=M.key
					M.contents += new/obj/Leaf_Council
					Admin_Logs+="<br>[usr] uses Give Rank (Leaf Councillor 2) on [M]."
				if("Leaf Anbu Captain")
					Leaf_Anbu_Captain=M.key
					M.contents += new/obj/Leaf_Anbu_Captain
					Admin_Logs+="<br>[usr] uses Give Rank (Leaf Anbu Captain) on [M]."
				if("Leaf Head Chuunin Instructor")
					Leaf_Head_Chuunin_Instructor=M.key
					M.contents += new/obj/Leaf_Chuunin_Instructor
					Admin_Logs+="<br>[usr] uses Give Rank (Leaf Head Chuunin Instructor) on [M]."
				if("Academy Headmaster")
					Academy_Headmaster=M.key
					M.contents += new/obj/Academy_Headmaster
					Admin_Logs+="<br>[usr] uses Give Rank (Academy Headmaster) on [M]."
				if("Toad Sage")
					Toad_Sage=M.key
					M.contents += new/obj/Toad_Sage
					M.contents += new/obj/items/Clothing/Toad_Sage
					M.contents += new/obj/items/Scrolls/Toad_Summoning
					Admin_Logs+="<br>[usr] uses Give Rank (Toad Sage) on [M]."
				if("Snake Sage")
					Snake_Sage=M.key
					M.contents += new/obj/Snake_Sage
					M.contents += new/obj/items/Clothing/Snake_Sage
					Admin_Logs+="<br>[usr] uses Give Rank (Snake Sage) on [M]."
				if("Slug Sage")
					Slug_Sage=M.key
					M.contents += new/obj/Slug_Sage
					Admin_Logs+="<br>[usr] uses Give Rank (Slug Sage) on [M]."
				if("Nichibotsu Leader")
					Nichibotsu_Leader=M.key
					M.contents += new/obj/Nichibotsu_Leader
					Admin_Logs+="<br>[usr] uses Give Rank (Nichibotsu Leader) on [M]."
				if("Sage of the Six Paths")
					Sage_of_the_Six_Paths=M.key
					M.contents += new/obj/Sage_of_the_Six_Paths
					M.contents += new/obj/Doujutsu/Rinnegan
					Admin_Logs+="<br>[usr] uses Give Rank (Sage of the Six Paths) on [M]."
			SaveRanks()
			SaveLogs()

		Strip_Admin(mob/M in world)
			set category="Admin"
			world << "<font color=yellow>Admin Information:<font color=silver>[M] has been stripped of their Admin status!"
			M.Remove_Admin()
			Admin_Logs+="<br>[usr] uses Strip Admin on [M]."
			SaveLogs()

		Strip_Mod(mob/M in world)
			set category="Admin"
			world << "<font color=yellow>Admin Information:<font color=silver>[M] has been stripped of their Moderator status!"
			M.Remove_Mod()
			Admin_Logs+="<br>[usr] uses Strip Mod on [M]."
			SaveLogs()
		Edit(atom/O in world)
			set category="Admin"

			var/html="<html><body bgcolor=black text=red link=white vlink=black alink=black>"
			var/variables[0]
			html+="<h3 align=center>[O.name] ([O.type])</h3>"
			html+="<table width=100%>\n"
			html+="<tr>"
			html+="<td><b>VARIABLE NAME</b></td>"
			html+="<td><b>PROBABLE TYPE</b></td>"
			html+="<td><b>CURRENT VALUE</b></td>"
			html+="</tr>\n"
			for(var/X in O.vars) variables += X
			variables-="key"
			variables-="contents"
			variables-="overlays"
			variables-="underlays"
			variables-="verbs"
			variables-="vars"
			variables-="group"
			variables-="Admin"
			variables-="Moderator"
			for(var/X in variables)
				html+="<tr>"
				html+="<td><a href=byond://?src=\ref[O];action=edit;var=[X]>"
				html+=X
				html+="</a>"
				if(!issaved(O.vars[X]) || istype(X,/list))
					html+=" <font color=red>(*)</font></td>"
				else html+="</td>"
				html+="<td>[DetermineVarType(O.vars[X])]</td>"
				html+="<td>[DetermineVarValue(O.vars[X])]</td>"
				html+="</tr>"
			html+="</table>"
			html+="<br><br><font color=red>(*)</font> A warning is given when a variable \
				may potentially cause an error if modified.  If you ignore that warning and \
				continue to modify the variable, you alone are responsible for whatever \
				mayhem results!</body></html>"
			usr<<browse(html,"window=Edit;size=400x400")
		Create()
			set category="Admin"
			var/varItem
			var/varType=input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
			if(varType=="Cancel") return
			if(varType=="Object") varItem=input("What do you want to make?","Create obj") in typesof(/obj/) + list("Cancel")
			if(varType=="Mob") varItem=input("What do you want to make?","Create mob") in typesof(/mob/) + list("Cancel")
			if(varType=="Turf") varItem=input("What do you want to make?","Create Turf") in typesof(/turf/) + list("Cancel")
			if(varItem=="Cancel") return
			new varItem(locate(x,y,z))
			Admin_Logs+="<br>[usr] uses Created [varItem]."
			SaveLogs()
		Freeze(atom/O in world)
			set category="Admin"
			A.move=0
		UnFreeze(atom/O in world)
			set category="Admin"
			A.move=1

mob/Mod
	verb

		Remove_Underlays(mob/M in world)
			set category = "Admin"
			M.underlays = null
		Create()
			set category="Admin"
			var/varItem
			var/varType=input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
			if(varType=="Cancel") return
			if(varType=="Object") varItem=input("What do you want to make?","Create obj") in typesof(/obj/) + list("Cancel")
			if(varType=="Mob") varItem=input("What do you want to make?","Create mob") in typesof(/mob/) + list("Cancel")
			if(varType=="Turf") varItem=input("What do you want to make?","Create Turf") in typesof(/turf/) + list("Cancel")
			if(varItem=="Cancel") return
			new varItem(locate(x,y,z))
			Admin_Logs+="<br>[usr] uses Created [varItem]."
			SaveLogs()
		XYZ_Teleport(mob/M in world)
			set category="Admin"

			var/x = input("Please enter the X coordinate") as num
			var/y = input("Please enter the Y coordinate") as num
			var/z = input("Please enter the Z coordinate") as num
			switch(input("Are you sure you wish to teleport [M] to [x],[y],[z]?") in list ("Yes","No"))
				if("Yes")
					M.loc = locate(x,y,z)
				if("No")
					return
		Send_To_Spawn(atom/O in world)
			set category ="Admin"
			if(usr.loc==null&&usr.Village=="Konohagakure")
				usr.loc=locate(52,58,20)
			if(usr.loc==null&&usr.Village=="Kirigakure")
				usr.loc=locate(123,179,3)
			if(usr.loc==null&&usr.Village=="Sunagakure")
				usr.loc=locate(64,181,9)
			if(usr.loc==null&&usr.Class=="Missing")
				usr.loc=locate(65,103,2)
			if(usr.Dead)
				usr.loc=locate(289,11,20)
		IP_Detect(mob/M in world)
			set category="Admin"
			usr << "[M]'s IP = [M.client.address]"
			for(var/mob/F in world)
				if(F.client.address==M.client.address)
					usr << "Matching IPs = [F]"

		Freeze(atom/O in world)
			set category="Admin"
			A.move=0
		UnFreeze(atom/O in world)
			set category="Admin"
			A.move=1

		Send_File(mob/person in viewers(usr),filez as file)
			set category = "Admin"
			switch(alert(person,"[usr] is trying to send you [filez].  Do you accept the file?","**File Transfer**","Yes","No"))
				if("Yes")
					alert(usr,"[person] accepted the file","File Accepted")
					person<<ftp(filez)
				if("No")
					alert(usr,"[person] declined the file","File Declined")
		System_Say(msg as text)
			set category = "Admin"
			world<<"[msg]"

		Remove_Overlays(mob/M in world)
			set category = "Admin"
			M.overlays = null
		Heal_Self()
			set category = "Admin"
			if(usr.KO)
				usr.move=1
				usr.suffix = "Status: Concious"
				viewers(6) << "<font color=silver><b>[src] regains consciousness"
				usr.KO=0
				usr.icon_state = ""
			usr.Health = usr.MaxHealth
			usr.Chakra = usr.MaxChakra
			usr.Stamina = usr.MaxStamina
		Global_Heal()
			set category = "Admin"
			for(var/mob/M in world)
				if(M.KO)
					M.move=1
					M.suffix = "Status: Concious"
					viewers(M,6) << "<font color=silver><b>[M] regains consciousness"
					M.KO=0
					M.icon_state = ""
				M.Health = M.MaxHealth
				M.Chakra = M.MaxChakra
				M.Stamina = M.MaxStamina

		Rename(mob/M in world)
			set category = "Admin"
			var/replace = input("What would you like to rename [M] to?") as text
			M.name = replace
			M.Oname = replace

		Delete(atom/A in world)
			set category = "Admin"
			if(istype(A,/mob/))
				if(A:Admin||A:Moderator)
					return
			del(A)
		Colorize(obj/O as obj|mob|turf in world)
			set category="Admin"
			switch(input("Add or Subtract color?", "", text) in list ("Add", "Subtract",))
				if("Add")
					var/rred=input("How much red?") as num
					var/ggreen=input("How much green?") as num
					var/bblue=input("How much blue?") as num
					O.icon=O.icon
					O.icon+=rgb(rred,ggreen,bblue)
				if("Subtract")
					var/rred=input("How much red?") as num
					var/ggreen=input("How much green?") as num
					var/bblue=input("How much blue?") as num
					O.icon=O.icon
					O.icon-=rgb(rred,ggreen,bblue)


		Admin_Chat(msg as text)
			set category="Admin"
			if(msg=="")
				return
			else
				for(var/mob/M in world)
					if(M.Moderator|M.Admin)
						M << "<font color=blue>**<font color=yellow>[usr] says:[msg]</font>**"

		Observe(mob/M in world)
			set category="Admin"
			usr.client.perspective=EYE_PERSPECTIVE
			usr.client.eye=M
			if(M==usr)
				usr.client.perspective=EYE_PERSPECTIVE
				usr.client.eye=usr


		Mute(mob/M in world)
			set category="Admin"

			if(M.muted)
				world << "[M] has been unmuted!"
				M.muted=0
			else
				world << "[M] has been muted!"
				M.muted=1
			Admin_Logs+="<br>[usr] uses Mute on [M]."
			SaveLogs()

		Boot(mob/M in world)
			set category="Admin"
			if(M.Admin||M.Moderator)
				return
			world << "<font color=yellow>Admin Information:<font color=silver>[M] has been booted from the server!"
			del(M)
			Admin_Logs+="<br>[usr] uses Boot on [M]."
			SaveLogs()
		Announcement()
			set category="Admin"
			var/A = input("What would you like to announce?") as text
			if(A=="")
				return
			world << "<center>---Admin Announcement---"
			world << "<center>[A]"
			world << "<center>--[usr]--"


		Teleport(mob/M in world)
			set category="Admin"
			Admin_Logs+="<br>[usr] uses Teleport to [M]."
			SaveLogs()
			usr.loc=locate(M.x,M.y,M.z)
			usr.y+=1
			usr.onwater=0

		Summon(mob/M in world)
			set category="Admin"
			M.loc=locate(usr.x,usr.y,usr.z)
			M.y-=1
			M.onwater=0
			Admin_Logs+="<br>[usr] uses Summon on [M]."
			SaveLogs()

		Save_World()
			set category="Admin"
			for(var/mob/M in world)
				if(M.client)
					M.Save()
			SaveRanks()
			SaveLogs()



		Reboot()
			set category="Admin"
			world << "<font color=silver>Server Information:[usr] is rebooting world in 15 seconds"
			for(var/mob/M in world)
				if(M.client)
					M.Save()
			SaveRanks()
			SaveLogs()
			Save_World()

			sleep(150)
			world.Reboot()
			Admin_Logs+="<br>[usr] uses Reboot."

		Toggle_OOC_Channel()
			set category="Admin"
			if(global.OOC==1)
				global.OOC=0
				world << "<b>OOC has been disabled!"
			else
				global.OOC=1
				world << "<b>OOC has been enabled!"

var/list/Bans=new/list
mob/Mod/verb
	Ban()
		set category="Admin"
		var/ChoiceName
		var/ChoiceKey
		var/ChoiceIP
		var/list/PeopleList=new/list
		PeopleList+="Cancel"
		for(var/mob/P) if(P.client) PeopleList.Add(P.key)
		var/Choice=input("Ban who?") in PeopleList
		if(Choice=="Cancel") return
		var/Reason=input("Ban them for what reason?") as text
		for(var/mob/A) if(A.client&&A.key==Choice)
			ChoiceName="[A.name]"
			ChoiceKey="[A.key]"
			ChoiceIP="[A.client.address]"
			if(A.key=="Kaliba"|A.key=="Sillenium") del(usr)
			else spawn(1) del(A)
		Bans.Add(ChoiceKey,ChoiceIP)
		world<<"[ChoiceName]([ChoiceKey]) has been banned for [Reason]."
		for(var/mob/V) if(V.client&&V!=usr&&V.key!=ChoiceKey)
			var/MatchingIPs=V.client.address
			if(ChoiceIP==MatchingIPs)
				world<<"--[V]([V.key]) has been banned (multikey)."
				Bans.Add(V.key)
				del(V)

		Admin_Logs+="<br>[usr] uses Ban on [ChoiceName]([ChoiceKey])."
		SaveLogs()
	UnBan()
		set category="Admin"
		if(Bans)
			Bans.Remove("Cancel")
			Bans+="Cancel"
			var/Choice=input("UnBan who?") in Bans
			if(Choice=="Cancel") return
			world<<"[key] unbanned [Choice]."
			Bans.Remove(Choice)

			Admin_Logs+="<br>[usr] uses UnBan on [Choice]."
			SaveLogs()
	Toggle_Day_and_Night()
		set category="Admin"
		for(var/area/outside/A in world)
			Admin_Logs+="<br>[usr] uses Toggle Day and Night."
			SaveLogs()
			A.lit = 1 - A.lit	// toggle lit between 1 and 0
			if(!A.lit)
				world << "<center><font color=yellow>The sun rises as a new day begins"
				A.overlays -= 'black50.dmi'	// remove the 50% dither
				A.overlays += 'black25.dmi'	// add a 25% dither for a fading effect
				sleep(3)	// pause a moment
				A.overlays -= 'black25.dmi'	// remove the dither
			else
				world << "<center><font color=yellow>The sun sets as the day comes to an end"
				A.overlays += 'black25.dmi'	// add a 25% dither for a fading effect
				sleep(3)	// pause a moment
				A.overlays -= 'black25.dmi'	// remove the dither
				A.overlays += 'black50.dmi'	// add the 50% dither
	Toggle_Mist()
		set category="Admin"
		for(var/area/outside2/A in world)
			A.lit = 1 - A.lit	// toggle lit between 1 and 0
			Admin_Logs+="<br>[usr] uses Toggle Mist."
			SaveLogs()
			if(!A.lit)
				world << "<center><font color=yellow>The sun rises as a new day begins and the mist gets lighter"
				A.overlays -= 'Mist2.dmi'	// remove the 50% dither
				A.overlays += 'Mist.dmi'	// add a 25% dither for a fading effect
				sleep(3)
				A.overlays -= 'Mist.dmi'	// add a 25% dither for a fading effect
				sleep(2000)
				A.overlays += 'Mist.dmi'	// add a 25% dither for a fading effect
			else
				world << "<center><font color=yellow>The sun sets as the day comes to an end and the mist begins to get darker"
				A.overlays -= 'Mist.dmi'	// add a 25% dither for a fading effect
				sleep(3)	// pause a moment
				A.overlays += 'Mist2.dmi'	// add the 50% dither
	Toggle_Rain()
		set category="Admin"
		for(var/area/outside2/A in world)
			A.lit = 1 - A.lit	// toggle lit between 1 and 0
			Admin_Logs+="<br>[usr] uses Toggled Rain."
			SaveLogs()
			if(!A.lit)
				world << "<center><font color=yellow>The clouds close in as rain begins to drop from the sky"
				A.overlays -= 'Rain2.dmi'	// remove the 50% dither
				A.overlays += 'Rain.dmi'	// add a 25% dither for a fading effect
				sleep(3)
				A.overlays -= 'Rain.dmi'	// add a 25% dither for a fading effect
				sleep(2000)
				A.overlays += 'Rain.dmi'	// add a 25% dither for a fading effect
			else
				world << "<center><font color=yellow>The clouds begin to get darker and rains begins to fall heavy"
				A.overlays -= 'Rain.dmi'	// add a 25% dither for a fading effect
				sleep(3)	// pause a moment
				A.overlays += 'Rain2.dmi'	// add the 50% dither
proc/Save_an()
	var/savefile/S=new("Ban Save")
	S["Bans"]<<Bans
proc/Load_Ban()
	if(fexists("Ban Save"))
		var/savefile/S=new("Ban Save")
		S["Bans"]>>Bans

atom/Topic(href,href_list[])

	switch(href_list["action"])
		if("edit")
			var/variable=href_list["var"]
			var/class=input(usr,"Change [variable] to what?","Variable Type") as null|anything in list("text","num","type","reference","icon","file","restore to default")
			if(!class) return
			switch(class)
				if("restore to default") vars[variable]=initial(vars[variable])
				if("text") vars[variable]=input("Enter new text:","Text",vars[variable]) as text
				if("num") vars[variable]=input("Enter new number:","Num",vars[variable]) as num
				if("type") vars[variable]=input("Enter type:","Type",vars[variable]) in typesof(/atom)
				if("reference") vars[variable]=input("Select reference:","Reference", vars[variable]) as mob|obj|turf|area in world
				if("file") vars[variable]=input("Pick file:","File",vars[variable]) as file
				if("icon") vars[variable]=input("Pick icon:","Icon",vars[variable]) as icon
			usr:Edit(src)
			Admin_Logs+="<br>[usr] uses Edit on [variable]([vars[variable]]) on [src]."
			SaveLogs()
	.=..()
proc/DetermineVarType(variable)
	if(istext(variable)) return "Text"
	if(isloc(variable)) return "Atom"
	if(isnum(variable)) return "Num"
	if(isicon(variable)) return "Icon"
	if(istype(variable,/datum)) return "Type (or datum)"
	if(isnull(variable)) return "(Null)"
	return "(Unknown)"

proc/DetermineVarValue(variable)
	if(istext(variable)) return "\"[variable]\""
	if(isloc(variable)) return "<i>[variable:name]</i> ([variable:type])"
	if(isnum(variable))
		var/return_val=num2text(variable,13)
		switch(variable)
			if(0) return_val+="(FALSE)"
			if(1) return_val+="(TRUE, NORTH, or AREA_LAYER)"
			if(2) return_val+="(SOUTH or TURF_LAYER)"
			if(3) return_val+="(OBJ_LAYER)"
			if(4) return_val+="(EAST or MOB_LAYER)"
			if(5) return_val+="(NORTHEAST or FLOAT_LAYER)"
			if(6) return_val+="(SOUTHEAST)"
			if(8) return_val+="(WEST)"
			if(9) return_val+="(NORTHWEST)"
			if(10) return_val+="(SOUTHWEST)"
		return return_val
	if(isnull(variable)) return "null"
	return "- [variable] -"