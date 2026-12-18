obj/Clan
	verb
		Recruit()
			set category = "Clan"
			var/list/V = new/list
			for(var/mob/M in oviewers())
				if(M.client)
					if(M.Clan ==""|M.Clan=="None")
						V.Add(M)
			var/mob/A=input("Who would you like to ask to join your clan?") in V
			if(A==null)
				return
			switch(alert(A,"[usr] has invited you to their clan, [usr.Clan]","","Accept","Deny"))
				if("Accept")
					A.Clan = "[usr.Clan]"
					A.verbs += /obj/Clan/verb/Leave_Clan
					for(var/mob/B in world)
						if(B.Clan=="[usr.Clan]")
							B << "[A] has joined [usr.Clan]"

		Rename()
			set category = "Clan"
			var/list/V = new/list
			for(var/mob/M in oviewers())
				if(M.client)
					if(M.Clan == usr.Clan)
						V.Add(M)
			var/mob/A=input("Who would you like to rename?") in V
			if(A==null)
				return
			var/newname = input(A,"Please choose a first name, your last name will be your new clan name") as text
			A.name = "[A.Clan],[newname]"
			A.Oname = "[A.Clan],[newname]"

		Exile()
			set category = "Clan"
			var/list/V = new/list
			for(var/mob/M in oviewers())
				if(M.client)
					if(M.Clan == usr.Clan)
						V.Add(M)
			var/mob/A=input("Who would you like to exile from [usr.Clan]?") in V
			if(A==null)
				return
			A.Clan="None"
			A.verbs -= /obj/Clan/verb/Leave_Clan

		Announce(msg as text)
			set category = "Clan"
			if(msg=="")
				return
			for(var/mob/M in world)
				if(M.Clan==usr.Clan)
					M << "<center>---Clan Announcement---"
					M << "<center>[msg]"
					M << "<center>--[usr]--"

		Make_Clan_Leader()
			set category = "Clan"
			var/list/V = new/list
			for(var/mob/M in oviewers())
				if(M.client)
					if(M.Clan == usr.Clan)
						V.Add(M)
			var/mob/A=input("Who would you like to make the leader of [usr.Clan]?") in V
			if(A==null)
				return
			usr.verbs -= /obj/Clan
			usr.verbs += /obj/Clan/verb/Leave_Clan
			A.verbs -= /obj/Clan/verb/Leave_Clan
			A.verbs += /obj/Clan

		Leave_Clan()
			set category = "Clan"
			switch(input("Are you sure you wish to leave your group?") in list("Yes","No"))
				if("Yes")
					usr.Clan = "None"
					usr.verbs -= /obj/Clan
