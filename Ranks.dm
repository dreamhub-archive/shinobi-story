var
	Hokage //Select Anbu Captain, Select Chuunin Intructor, Select Sannin, Select Jounin, Select Chuunin, Village Taxes?
	Mizukage
	Kazekage
	Leaf_Council //Select Jounin, Select Chuunin, Villages Taxes,
	Leaf_Council1 //Select Jounin, Select Chuunin, Villages Taxes,
	Leaf_Anbu_Captain //Select Anbu
	Leaf_Head_Chuunin_Instructor //Select Chuunin
	Toad_Sage //Sage Mode, Summon Toads
	Snake_Sage //Snake Body? Summon Snakes
	Slug_Sage //Creation Rebirth, Summon Slugs
	Nichibotsu_Leader //Choose Member(Comes With Ring), Create Outfit Scroll (Scroll for Nichibotsu Outfit)
	Sage_of_the_Six_Paths //Rinnengan,
	Police_Captain
	Academy_Headmaster
	/*
	rei - Pein
	sei - Deidara
	bta - Konan
	shu - Itachi
	gai - Zetsu
	kuu - Orchimaru
	nan - Kisame
	hoku - Kakuzu
	san - Hidan
	gyoku - Tobi
	*/


proc/SaveRanks()
	var/savefile/S=new("Ranks")
	S["A"]<<Hokage
	S["B"]<<Mizukage
	S["C"]<<Leaf_Council
	S["C1"]<<Leaf_Council1
	S["D"]<<Leaf_Anbu_Captain
	S["E"]<<Leaf_Head_Chuunin_Instructor
	S["F"]<<Toad_Sage
	S["G"]<<Snake_Sage
	S["H"]<<Slug_Sage
	S["I"]<<Nichibotsu_Leader
	S["J"]<<Sage_of_the_Six_Paths
	S["K"]<<Police_Captain
	S["L"]<<Academy_Headmaster

proc/LoadRanks()
	var/savefile/S=new("Ranks")
	S["A"]>>Hokage
	S["B"]<<Mizukage
	S["C"]>>Leaf_Council
	S["C1"]>>Leaf_Council1
	S["D"]>>Leaf_Anbu_Captain
	S["E"]>>Leaf_Head_Chuunin_Instructor
	S["F"]>>Toad_Sage
	S["G"]>>Snake_Sage
	S["H"]>>Slug_Sage
	S["I"]>>Nichibotsu_Leader
	S["J"]>>Sage_of_the_Six_Paths
	S["K"]>>Police_Captain
	S["L"]>>Academy_Headmaster

mob/Admin/verb
	Remove_Rank(mob/M in world)
		set category="Admin"
		if(M.key == Hokage)
			for(var/obj/Hokage/A in M.contents)
				del(A)
		if(M.key == Mizukage)
			for(var/obj/Mizukage/A in M.contents)
				del(A)
		if(M.key == Leaf_Council)
			for(var/obj/Leaf_Council/A in M.contents)
				del(A)
		if(M.key == Leaf_Council1)
			for(var/obj/Leaf_Council/A in M.contents)
				del(A)
		if(M.key == Leaf_Anbu_Captain)
			for(var/obj/Leaf_Anbu_Captain/A in M.contents)
				del(A)
		if(M.key == Leaf_Head_Chuunin_Instructor)
			for(var/obj/Leaf_Chuunin_Instructor/A in M.contents)
				del(A)
		if(M.key == Toad_Sage)
			for(var/obj/Toad_Sage/A in M.contents)
				del(A)
		if(M.key == Snake_Sage)
			for(var/obj/Snake_Sage/A in M.contents)
				del(A)
		if(M.key == Slug_Sage)
			for(var/obj/Slug_Sage/A in M.contents)
				del(A)
		if(M.key == Police_Captain)
			for(var/obj/Police_Captain/A in M.contents)
				del(A)
		if(M.key == Nichibotsu_Leader)
			for(var/obj/Nichibotsu_Leader/A in M.contents)
				del(A)
		if(M.key == Sage_of_the_Six_Paths)
			for(var/obj/Sage_of_the_Six_Paths/A in M.contents)
				del(A)
			for(var/obj/Doujutsu/Rinnegan/B in M.contents)
				del(B)
mob/Admin/verb
	Remove_Jutsu(mob/M in world)
		set category="Admin"
		for(var/obj/Doujutsu/B in M.contents)
			var/Choice=input("Please select the Jutsu you would like to remove [M]","Cancel") in M.contents
			usr << "You Removed [Choice] from [M]"
			del(Choice)
			Admin_Logs+="<br>[usr] used Remove Jutsu [Choice] on [M]."
			SaveLogs()
			if("Cancel")
				return
		for(var/obj/Ninjutsu/B in M.contents)
			var/Choice=input("Please select the Jutsu you would like to remove [M]","Cancel") in M.contents
			usr << "You Removed [Choice] from [M]"
			del(Choice)
			Admin_Logs+="<br>[usr] used Remove Jutsu [Choice] on [M]."
			SaveLogs()
			if("Cancel")
				return
		for(var/obj/Genjutsu/B in M.contents)
			var/Choice=input("Please select the Jutsu you would like to remove [M]","Cancel") in M.contents
			usr << "You Removed [Choice] from [M]"
			del(Choice)
			Admin_Logs+="<br>[usr] used Remove Jutsu [Choice] on [M]."
			SaveLogs()
			if("Cancel")
				return
		for(var/obj/Taijutsu/B in M.contents)
			var/Choice=input("Please select the Jutsu you would like to remove [M]","Cancel") in M.contents
			usr << "You Removed [Choice] from [M]"
			del(Choice)
			Admin_Logs+="<br>[usr] used Remove Jutsu [Choice] on [M]."
			SaveLogs()
			if("Cancel")
				return
		for(var/obj/Senjutsu/B in M.contents)
			var/Choice=input("Please select the Jutsu you would like to remove [M]","Cancel") in M.contents
			usr << "You Removed [Choice] from [M]"
			del(Choice)
			Admin_Logs+="<br>[usr] used Remove Jutsu [Choice] on [M]."
			SaveLogs()
			if("Cancel")
				return

obj/Hokage // Make Sannin, Make Genin, Make Chuunin, Make Jounin, Make Anbu, Make Anbu Captain, Host Academy Exam, Host Chuunin, Host Jounin, Village Exile, Invite to Village , Make Squad(Player Squads are chosen by the Kage)
	verb
		Mission_Reward(mob/M in oview())
			set category = "Rank"
			var/reward=input("How much would you like to reward them?") as num
			M.Yen += reward
		Make_Clothing_Scroll()
			set category = "Rank"
			var/obj/items/Scrolls/Kage_Clothing/A = new()
			A.loc = usr.loc
		Make_Sannin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Sannin?") in V
			M.Class="Sannin"
			M.Cap=10000

		Make_Genin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Genin?") in V
			M.Class="Genin"
			M.Cap=500
			M.contents += new/obj/items/Clothing/Headband

		Make_Chuunin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Chuunin?") in V
			M.Class="Chuunin"
			M.Cap=2000
			M.contents += new/obj/items/Clothing/Leaf_Chuunin

		Make_Jounin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Jounin?") in V
			M.Class="Jounin"
			M.Cap=5000
			M.contents += new/obj/items/Clothing/Leaf_Jounin
			M.contents += new/obj/Jounin

		Make_Anbu()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Anbu?") in V
			M.Class="Anbu"
			M.Cap=7500
			if(prob(50))
				var/obj/items/Clothing/Anbu_Mask_Red/A = new()
				A.loc=M.contents
			else
				var/obj/items/Clothing/Anbu_Mask_Blue/A = new()
				A.loc=M.contents

		Make_Anbu_Captain()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					if(A.Class=="Anbu")
						V.Add(A)
			var/mob/M=input("Who would you like to make the Anbu Captain?") in V
			M.Class="Anbu Captain"

		Village_Announce(msg as text)
			set category = "Rank"
			if(msg=="")
				return
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "<center>---Village Announcement---"
					A << "<center>[msg]"
					A << "<center>--[usr]--"

		Host_Academy_Exam()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Genin exam shortly, please make your way to the academy for further instructions."

		Host_Chuunin()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Chuunin exam shortly, please make your way to the academy for further instructions."

		Host_Jounin()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Jounin exam shortly, please make your way to the academy for further instructions."

		Exile_From_Village()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to exile from the village?") in V
			M.Village = "None"
			M.Class = "Missing"

		Invite_To_Village()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village=="None")
					V.Add(A)
			var/mob/M=input("Who would you like to invite to the village?") in V
			M.Village = usr.Village

		Make_Medical_Ninja()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Medic?") in V
			M.Class="Medical Ninja"
			M.Cap=500
			M.contents += new/obj/items/Clothing/Medicsuit
			M.contents += new/obj/items/Clothing/Medichat
obj/Mizukage // Make Sannin, Make Genin, Make Chuunin, Make Jounin, Make Anbu, Make Anbu Captain, Host Academy Exam, Host Chuunin, Host Jounin, Village Exile, Invite to Village , Make Squad(Player Squads are chosen by the Kage)
	verb
		Mission_Reward(mob/M in oview())
			set category = "Rank"
			var/reward=input("How much would you like to reward them?") as num
			M.Yen += reward
		Make_Clothing_Scroll()
			set category = "Rank"
			var/obj/items/Scrolls/MizuKage_Clothing/A = new()
			A.loc = usr.loc
		Make_Sannin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Sannin?") in V
			M.Class="Sannin"
			M.Cap=10000


		Make_Genin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Genin?") in V
			M.Class="Genin"
			M.Cap=500

			M.contents += new/obj/items/Clothing/Headband

		Make_Chuunin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Chuunin?") in V
			M.Class="Chuunin"
			M.Cap=2000

			M.contents += new/obj/items/Clothing/Mist_Chuunin

		Make_Jounin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Jounin?") in V
			M.Class="Jounin"
			M.Cap=5000

			M.contents += new/obj/items/Clothing/Mist_Jounin
			M.contents += new/obj/Jounin

		Make_Anbu()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Anbu?") in V
			M.Class="Anbu"
			M.Cap=7500

			if(prob(50))
				var/obj/items/Clothing/Anbu_Mask_Red/A = new()
				A.loc=M.contents
			else
				var/obj/items/Clothing/Anbu_Mask_Blue/A = new()
				A.loc=M.contents

		Make_Anbu_Captain()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					if(A.Class=="Anbu")
						V.Add(A)
			var/mob/M=input("Who would you like to make the Anbu Captain?") in V
			M.Class="Anbu Captain"

		Village_Announce(msg as text)
			set category = "Rank"
			if(msg=="")
				return
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "<center>---Village Announcement---"
					A << "<center>[msg]"
					A << "<center>--[usr]--"

		Host_Academy_Exam()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Genin exam shortly, please make your way to the academy for further instructions."

		Host_Chuunin()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Chuunin exam shortly, please make your way to the academy for further instructions."

		Host_Jounin()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Jounin exam shortly, please make your way to the academy for further instructions."

		Exile_From_Village()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to exile from the village?") in V
			M.Village = "None"
			M.Class = "Missing"

		Invite_To_Village()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village=="None")
					V.Add(A)
			var/mob/M=input("Who would you like to invite to the village?") in V
			M.Village = usr.Village



obj/Kazekage // Make Sannin, Make Genin, Make Chuunin, Make Jounin, Make Anbu, Make Anbu Captain, Host Academy Exam, Host Chuunin, Host Jounin, Village Exile, Invite to Village , Make Squad(Player Squads are chosen by the Kage)
	verb
		Mission_Reward(mob/M in oview())
			set category = "Rank"
			var/reward=input("How much would you like to reward them?") as num
			M.Yen += reward
		Make_Clothing_Scroll()
			set category = "Rank"
			var/obj/items/Scrolls/Kazekage_Clothing/A = new()
			A.loc = usr.loc
		Make_Sannin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Sannin?") in V
			M.Class="Sannin"
			M.Cap=10000


		Make_Genin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Genin?") in V
			M.Class="Genin"
			M.Cap=500

			M.contents += new/obj/items/Clothing/Headband

		Make_Chuunin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Chuunin?") in V
			M.Class="Chuunin"
			M.Cap=2000

			M.contents += new/obj/items/Clothing/Kumo_Chuunin

		Make_Jounin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Jounin?") in V
			M.Class="Jounin"
			M.Cap=5000

			M.contents += new/obj/items/Clothing/Kumo_Jounin
			M.contents += new/obj/Jounin

		Make_Anbu()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Anbu?") in V
			M.Class="Anbu"
			M.Cap=7500

			if(prob(50))
				var/obj/items/Clothing/Anbu_Mask_Red/A = new()
				A.loc=M.contents
			else
				var/obj/items/Clothing/Anbu_Mask_Blue/A = new()
				A.loc=M.contents

		Make_Anbu_Captain()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					if(A.Class=="Anbu")
						V.Add(A)
			var/mob/M=input("Who would you like to make the Anbu Captain?") in V
			M.Class="Anbu Captain"

		Village_Announce(msg as text)
			set category = "Rank"
			if(msg=="")
				return
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "<center>---Village Announcement---"
					A << "<center>[msg]"
					A << "<center>--[usr]--"

		Host_Academy_Exam()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Genin exam shortly, please make your way to the academy for further instructions."

		Host_Chuunin()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Chuunin exam shortly, please make your way to the academy for further instructions."

		Host_Jounin()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Jounin exam shortly, please make your way to the academy for further instructions."

		Exile_From_Village()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to exile from the village?") in V
			M.Village = "None"
			M.Class = "Missing"

		Invite_To_Village()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village=="None")
					V.Add(A)
			var/mob/M=input("Who would you like to invite to the village?") in V
			M.Village = usr.Village
obj/Leaf_Council // Make Sannin, Make Genin, Make Chuunin, Make Jounin, Village Exile, Invite to Village , Make Squad(Player Squads are chosen by the Kage)
	verb
		Mission_Reward(mob/M in oview())
			set category = "Rank"
			var/reward=input("How much would you like to reward them?") as num
			M.Yen += reward

		Make_Sannin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Sannin?") in V
			M.Class="Sannin"
			M.Cap=10000


		Make_Genin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Genin?") in V
			M.Class="Genin"
			M.Cap=500

			M.contents += new/obj/items/Clothing/Headband

		Make_Chuunin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Chuunin?") in V
			M.Class="Chuunin"
			M.Cap=2000

			M.contents += new/obj/items/Clothing/Leaf_Chuunin

		Make_Jounin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Jounin?") in V
			M.Class="Jounin"
			M.Cap=5000

			M.contents += new/obj/items/Clothing/Leaf_Jounin
			M.contents += new/obj/Jounin

		Exile_From_Village()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to exile from the village?") in V
			M.Village = "None"
			M.Class = "Missing"

		Invite_To_Village()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village=="None")
					V.Add(A)
			var/mob/M=input("Who would you like to invite to the village?") in V
			M.Village = usr.Village

obj/Leaf_Anbu_Captain //Make Anbu, Make Squad
	verb
		Mission_Reward(mob/M in oview())
			set category = "Rank"
			var/reward=input("How much would you like to reward them?") as num
			M.Yen += reward
		Make_Anbu()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Anbu?") in V
			M.Class="Anbu"
			M.Cap=7500

			if(prob(50))
				var/obj/items/Clothing/Anbu_Mask_Red/A = new()
				A.loc=M.contents
			else
				var/obj/items/Clothing/Anbu_Mask_Blue/A = new()
				A.loc=M.contents
obj/Leaf_Chuunin_Instructor //Make Chuunin, Fail Exam
	verb
		Host_Chuunin()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a Chuunin exam shortly, please make your way to the academy for further instructions."

		Make_Chuunin()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					V.Add(A)
			var/mob/M=input("Who would you like to make a Chuunin?") in V
			M.Class="Chuunin"
			M.Cap=2000

			M.contents += new/obj/items/Clothing/Leaf_Chuunin


		Fail_Exam()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village==usr.Village)
					if(A.Class=="Genin")
						V.Add(A)
			var/mob/M=input("Who would you like to remove from the exam?") in V
			viewers(M) << "[M] has been removed from the exam and has failed their Chuunin exam."

		Create_Earth_Scroll()
			set category = "Rank"
			var/obj/items/Scrolls/Earth_Scroll/A = new()
			A.loc = usr.loc

		Create_Heaven_Scroll()
			set category = "Rank"
			var/obj/items/Scrolls/Heaven_Scroll/A = new()
			A.loc = usr.loc


obj/Toad_Sage // Teach Jutsu, Make New Sage
	verb
		Make_New_Sage(mob/M in world)
			set category = "Rank"
			Toad_Sage=M.key
			for(var/obj/Toad_Sage/A in usr.contents)
				del(A)
			M.contents += new/obj/Toad_Sage

		Teach_Rasengan()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				V.Add(A)
			var/mob/M=input("Who would you like to teach a jutsu to?") in V
			switch(input("Which Jutsu would you like to teach to them?") in list("Rasengan","Cancel"))
				if("Rasengan")
					M.contents += new/obj/Ninjutsu/Rasengan


obj/Snake_Sage// Give Cursed Seal, Make New Sage, Living Corpse Reincarnation.
	verb
		Make_New_Sage(mob/M in world)
			set category = "Rank"
			Snake_Sage=M.key
			for(var/obj/Snake_Sage/A in usr.contents)
				del(A)
			M.contents += new/obj/Snake_Sage
			M.CurseSeal=1
			M.HasCurseSeal=1
			src.verbs += typesof(/obj/CurseSeal/verb/)



obj/Slug_Sage// Make New Sage, Creation Rebirth
	verb
		Make_New_Sage(mob/M in world)
			set category = "Rank"
			Slug_Sage=M.key
			for(var/obj/Slug_Sage/A in usr.contents)
				del(A)
			M.contents += new/obj/Slug_Sage

obj/Nichibotsu_Leader// Make New Leader, Invite Member,Create Ring, Create Clothes Scroll
	verb
		Mission_Reward(mob/M in oview())
			set category = "Rank"
			var/reward=input("How much would you like to reward them?") as num
			M.Yen += reward
		Invite_To_Nichibotsu()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				if(A.Village=="None")
					V.Add(A)
			var/mob/M=input("Who would you like to invite to the village?") in V
			M.Village = "Nichibotsu"

		Create_Ring()
			set category = "Rank"
			var/M=input("Which ring would you like to create?")in list("Rei","Byaku","Kai","Sei","Shu","Sora","Minami","Hoku","San","Tama")
			var/obj/items/Nichibotsu_Ring/A = new()
			A.name = M
			A.loc = usr.loc

		Create_Clothing_Scroll()
			set category = "Rank"
			var/obj/items/Scrolls/Nichibotsu_Clothing/A = new()
			A.loc = usr.loc

obj/Sage_of_the_Six_Paths// Make New Sage, Rinnengan
	verb
		Make_New_Sage(mob/M in world)
			set category = "Rank"
			Sage_of_the_Six_Paths=M.key
			for(var/obj/Sage_of_the_Six_Paths/A in usr.contents)
				del(A)
			M.contents += new/obj/Sage_of_the_Six_Paths
			M.contents += new/obj/Doujutsu/Rinnegan

obj/Jounin
	verb
		Teach_Basic_Jutsu()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				V.Add(A)
			var/mob/M=input("Who would you like to teach a jutsu to?") in V
			switch(input("Which Jutsu would you like to teach to them?") in list("Bunshin no Jutsu","Kawarimi no Jutsu","Henge no Jutsu","Shunshin no Jutsu","Suimen Hokou no Waza","Cancel"))
				if("Bunshin no Jutsu")
					M.contents += new/obj/Genjutsu/Bunshin
				if("Kawarimi no Jutsu")
					M.contents += new/obj/Ninjutsu/Kawarimi
				if("Suimen Hokou no Waza")
					M.contents += new/obj/Ninjutsu/Suimen_Hokou_no_Waza
				if("Henge no Jutsu")
					M.contents += new/obj/Genjutsu/Henge
				if("Shunshin no Jutsu")
					M.contents += new/obj/Ninjutsu/Shunshin

		Create_Chakra_Paper()
			set category = "Rank"
			var/obj/items/Chakra_Paper/A = new()
			A.loc = usr.loc

		Announce_Class()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a class held shortly, any students would be advised to head to the academy."

obj/Police_Captain
	verb
		Create_Badge()
			set category = "Rank"
			var/obj/items/Police_Badge/A = new()
			A.loc = usr.loc
		Bounty_Reward(mob/M in oview())
			set category = "Rank"
			var/reward=input("How much would you like to reward them?") as num
			M.Yen += reward

obj/Academy_Headmaster
	verb
		Teach_Basic_Jutsu()
			set category = "Rank"
			var/list/V = new/list
			for(var/mob/A in viewers())
				V.Add(A)
			var/mob/M=input("Who would you like to teach a jutsu to?") in V
			switch(input("Which Jutsu would you like to teach to them?") in list("Bunshin no Jutsu","Kawarimi no Jutsu","Henge no Jutsu","Shunshin no Jutsu","Suimen Hokou no Waza","Cancel"))
				if("Bunshin no Jutsu")
					M.contents += new/obj/Genjutsu/Bunshin
				if("Suimen Hokou no Waza")
					M.contents += new/obj/Ninjutsu/Suimen_Hokou_no_Waza
				if("Kawarimi no Jutsu")
					M.contents += new/obj/Ninjutsu/Kawarimi
				if("Henge no Jutsu")
					M.contents += new/obj/Genjutsu/Henge
				if("Shunshin no Jutsu")
					M.contents += new/obj/Ninjutsu/Shunshin
		Invite_to_Academy(mob/M in oview())
			set category = "Rank"
			if(M.Village==usr.Village)
				M.Class = "Academy Student"

		Expell_from_Academy(mob/M in oview())
			set category = "Rank"
			if(M.Village==usr.Village)
				M.Class = "Academy Student"

		Announce_Class()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "There will be a class held shortly, any students would be advised to head to the academy."

		Announce_Meeting()
			set category = "Rank"
			for(var/mob/A in world)
				if(A.Village==usr.Village)
					A << "Please can all Academy Teachers report to the head office."