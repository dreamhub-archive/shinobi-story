mob/var
	hair
	HairR
	HairG
	HairB
	Uchiha=0
	Hyuuga=0
	Uchiha1=0
	Inuzuka=0
	Nara=0
	Hozuki=0
	Kaguya=0
	Akimichi=0
	Aburame=0
	Fumma=0
	Dead


/*
Village
Clan
Age?
Skin Colour
Hair Style
Name
*/
mob/proc
	Start()
		switch(input("What would you like to do?") in list ("Create a New Character","Continue an Existing Character","Visit the Forum","Update Notes"))
			if("Create a New Character")
				usr.Creation()
				usr.Oname=usr.name
				world << "<font color=yellow>Server Information:[usr] has begun their adventure!"
				/*new/obj/hudMeters/health_01(src.client)
				new/obj/hudMeters/health_02(src.client)
				updateHealth()
				new/obj/hudMeters2/chakra_01(src.client)
				new/obj/hudMeters2/chakra_02(src.client)
				updateChakra()*/
			if("Continue an Existing Character")
				src.Load()
				world << "<font color=yellow>Server Information:[usr] has awoken!"
				usr.client.view="[usr.width]x[usr.height]"
				if(usr.loc==null&&usr.Village=="Konohagakure")
					usr.loc=locate(52,58,20)
				if(usr.loc==null&&usr.Village=="Kirigakure")
					usr.loc=locate(123,179,3)
				if(usr.loc==null&&usr.Village=="Sunagakure")
					usr.loc=locate(64,181,9)
				if(usr.loc==null&&usr.Village=="None")
					usr.loc=locate(65,103,2)
				if(usr.Dead)
					usr.loc=locate(289,11,20)
				if(usr.KO)
					spawn(1200)
					usr.UnKo()
				if(usr.onwater)
					usr.Water()
				usr.KawaDelay=0
				usr.ShunshinDelay=0
				usr.attacking=0
				usr.firing=0
				/*new/obj/hudMeters/health_01(src.client)
				new/obj/hudMeters/health_02(src.client)
				updateHealth()
				new/obj/hudMeters2/chakra_01(src.client)
				new/obj/hudMeters2/chakra_02(src.client)
				updateChakra()*/
				client.show_verb_panel=1
				src.stat=1
				src.attacking=0
				src.Regenerate()
				src.AutoSave()
			if("Vist the Forum")
				usr << link("Forums being Updated")
				usr.Start()
			if("Update Notes")
				alert("Sunagakure has been added, Agesystem, Yearsystem, new turfs.. See them for yourself!")
				usr.Start()

	Creation()

		usr.Village()
		usr.Skin()
		usr.Hair()
		usr.Name()
		usr.Traits()
		usr.Element()
		usr.Locate()
		usr.Savable=1
		client.show_verb_panel=1
		usr.stat=1
		usr.Oicon=usr.icon
		usr.Regenerate()
		AutoSave()
		usr.Hunger()



	Element()
		var/random=rand(1,5)
		if(random==1)
			usr.PrimaryElement="Fire"
		if(random==2)
			usr.PrimaryElement="Wind"
		if(random==3)
			usr.PrimaryElement="Lightning"
		if(random==4)
			usr.PrimaryElement="Earth"
		if(random==5)
			usr.PrimaryElement="Water"
		if(prob(25))
			random=rand(1,5)
			if(random==1)
				usr.SecondaryElement="Fire"
			if(random==2)
				usr.SecondaryElement="Wind"
			if(random==3)
				usr.SecondaryElement="Lightning"
			if(random==4)
				usr.SecondaryElement="Earth"
			if(random==5)
				usr.SecondaryElement="Water"
			if(usr.PrimaryElement==usr.SecondaryElement)
				usr.SecondaryElement=""

	Village()
		switch(input("Please choose which village you wish to be born in")in list("Konohagakure","Sunagakure","Kirigakure","Otogakure"))
			if("Konohagakure")
				usr.Village = "Konohagakure"
				usr.MaxChakra += rand(0.5,15)
				usr.Exp += rand(0.3,12)
			if("Kirigakure")
				usr.Village = "Kirigakure"
				usr.Exp += rand(0.3,20)
			if("Sunagakure")
				usr.Village = "Sunagakure"
				usr.MaxStamina += rand(0.5,15)
				usr.Exp += rand(0.3,10)
			if("Otogakure")
				usr.Village = "Otogakure"
				usr.MaxStamina+=rand(1.5,20)
				usr.Exp+=rand(1.3,15)
	Clan()
		if(usr.Village=="Konohagakure")
			usr.Clan="None"
			switch(input("Would you like to be the founder of your own clan?") in list ("Yes","No"))
				if("No")
					return
				if("Yes")
					var/clanname = input("Please choose a name for your clan.\n(This will also be your surname)") as text
					if(clanname=="")
						usr.Clan="None"
					else
						if(findtext("Uchiha",clanname)||findtext("Akimichi",clanname)||findtext("Aburame",clanname)||findtext("Hyuuga",clanname)||findtext("Hyuga",clanname)||findtext("Nara",clanname)||findtext("Uzumaki",clanname)||findtext("Inuzuka",clanname))
							alert("You cannot be the founder of one of the extinct clans.")
							usr.Clan()
							return
						usr.Clan="[clanname]"
						usr="[Clan],[usr]"
						usr.contents += new/obj/Clan
		if(usr.Village=="Sunagakure")
			usr.Clan="None"
			switch(input("Would you like to be the founder of your own clan?") in list ("Yes","No"))
				if("Yes")
					var/clanname = input("Please choose a name for your clan.\n(This will also be your surname)") as text
					if(clanname=="")
						usr.Clan="None"
					else
						if(findtext("Uchiha",clanname)||findtext("Akimichi",clanname)||findtext("Aburame",clanname)||findtext("Hyuuga",clanname)||findtext("Hyuga",clanname)||findtext("Nara",clanname)||findtext("Uzumaki",clanname)||findtext("Inuzuka",clanname))
							alert("You cannot be the founder of one of the extinct clans.")
							usr.Clan()
							return
						usr.Clan="[clanname]"
						usr.contents += new/obj/Clan
		if(usr.Village=="Kirigakure")
			usr.Clan="None"
			switch(input("Would you like to be the founder of your own clan?") in list ("Yes","No"))
				if("Yes")
					var/clanname = input("Please choose a name for your clan.\n(This will also be your surname)") as text
					if(clanname=="")
						usr.Clan="None"
					else
						if(findtext("Uchiha",clanname)||findtext("Akimichi",clanname)||findtext("Aburame",clanname)||findtext("Hyuuga",clanname)||findtext("Hyuga",clanname)||findtext("Nara",clanname)||findtext("Uzumaki",clanname)||findtext("Inuzuka",clanname))
							alert("You cannot be the founder of one of the extinct clans.")
							usr.Clan()
							return
						usr.Clan="[clanname]"
						usr.contents += new/obj/Clan



	Skin()
		var/sex = alert("Are you a male or a female?","","Male","Female")
		switch(sex)
			if("Male")
				var/skin = input("Please choose the skin color you would like") in list("White","Pale","Tan","Dark")
				switch(skin)
					if("White")
						usr.icon = 'Base_White.dmi'

					if("Pale")
						usr.icon = 'Base_Pale.dmi'

					if("Tan")
						usr.icon = 'Base_Tan.dmi'

					if("Dark")
						usr.icon = 'Base_Black.dmi'

			if("Female")
				var/skin = input("Please choose the skin color you would like") in list("White","Pale","Tan","Dark")
				switch(skin)
					if("White")
						usr.icon = 'Base_FemaleWhite.dmi'

					if("Pale")
						usr.icon = 'Base_FemalePale.dmi'

					if("Tan")
						usr.icon = 'Base_FemaleTan.dmi'

					if("Dark")
						usr.icon = 'Base_FemaleBlack.dmi'

	Hair()
		usr.overlays -= hair
		usr.hair = null
		switch(input("Please select a hair style") in list ("Bald","Bowl Cut","Cool Hair","Emo","Hinata","Loose Ponytail","Long","Ponytail","Sasuke","Spikey","Topknot","Untidy","Wild","Jiraiya"))
			if("Bald")
				usr.overlays -= hair
				usr.hair = null
			if("Bowl Cut")
				usr.overlays -= hair
				hair='Hair_Bowl.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Hinata")
				usr.overlays -= hair
				hair='Hair_Hinata.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Cool Hair")
				usr.overlays -= hair
				hair='hair1.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Jiraiya")
				usr.overlays -= hair
				hair='Jiraiya.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Emo")
				usr.overlays -= hair
				hair='Hair_Emo.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Wild")
				usr.overlays -= hair
				hair='Hair_Wild.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Loose Ponytail")
				usr.overlays -= hair
				hair='Hair_Loose_Ponytail.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Long")
				usr.overlays -= hair
				hair='Hair_Long.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Ponytail")
				usr.overlays -= hair
				hair='Hair_Ponytail.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Sasuke")
				usr.overlays -= hair
				hair='Hair_Sasuke.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Spikey")
				usr.overlays -= hair
				hair='Hair_Spikey.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Topknot")
				usr.overlays -= hair
				hair='Hair_Topknot.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
			if("Untidy")
				usr.overlays -= hair
				hair='Hair_Untidy.dmi'
				var/hairred=input("How much red do you want to put into your Hair?") as num
				var/hairgreen=input("How much green do you want to put into your Hair?") as num
				var/hairblue=input("How much blue do you want to put into your Hair?") as num
				hair += rgb(hairred,hairgreen,hairblue)
				HairR=hairred
				HairG=hairgreen
				HairB=hairblue
				overlays+=hair
	Name()
		if(usr.Clan=="None")
			name=input("Please choose a name for your character.") as text
			if(name=="")
				return
			usr.name=html_encode(name)
			if(prob(5))
				var/random=rand(1,85)
				if(random==15&&usr.Village=="Konohagakure")
					switch(input("Would you like to be born as an member of the Uchiha Clan?") in list ("Yes","No"))
						if("Yes")
							usr.Uchiha()
							Uchiha1+=1
							usr.name="Uchiha, [html_encode(name)]"
						if("No")
							return
				if(Uchiha1==4&&usr.Village=="Konohagakure")
					return
				usr.name=html_encode(name)
			if(prob(50))
				var/random2=rand(1,30)
				if(random2==1&&usr.Village=="Konohagakure")
					switch(input("Would you like to be born as an member of the Hyuuga Clan?") in list ("Yes","No"))
						if("Yes")
							usr.Hyuuga()
							usr.name="Hyuuga, [html_encode(name)]"
							var/random64=rand(1,5)
							if(random64==1)
								usr << "You are born in the Hyuuga Main Family."
								usr.contents += new/obj/Ninjutsu/Control_Branch
							else
								usr << "You are born in the Hyuuga Branch Family."
								usr.overlays += 'Mark.dmi'
								usr.Mark=1
						if("No")
							return
				usr.name=html_encode(name)
			if(prob(60))
				var/random3=rand(1,28)
				if(random3==4&&usr.Village=="Konohagakure")
					switch(input("Would you like to be born as an member of the Inuzuka Clan?") in list ("Yes","No"))
						if("Yes")
							usr.Inuzuka()
							usr.name="Inuzuka, [html_encode(name)]"
						if("No")
							return
			if(prob(60))
				usr.name=html_encode(name)
				var/random4=rand(1,28)
				if(random4==4&&usr.Village=="Konohagakure")
					switch(input("Would you like to be born as an member of the Aburame Clan?") in list ("Yes","No"))
						if("Yes")
							usr.Aburame()
							usr.name="Aburame, [html_encode(name)]"
						if("No")
							return
				usr.name=html_encode(name)
			if(prob(60))
				var/random6=rand(1,28)
				if(random6==4&&usr.Village=="Konohagakure")
					switch(input("Would you like to be born as an member of the Akimichi Clan?") in list ("Yes","No"))
						if("Yes")
							usr.Akimichi()
							usr.name="Akimichi, [html_encode(name)]"
						if("No")
							return
				usr.name=html_encode(name)
			/*var/random4=rand(1,20)
			if(random4==8&&usr.Village=="Konohagakure")
				switch(input("Would you like to be born as an member of the Nara Clan?") in list ("Yes","No"))
					if("Yes")
						usr.Nara()
						usr.name="Nara, [html_encode(name)]"
					if("No")
						return
			usr.name=html_encode(name)*/
			if(prob(5))
				var/random5=rand(1,100)
				if(random5==20&&usr.Village=="Kirigakure")
					switch(input("Would you like to be born as an member of the Kaguya Clan?") in list ("Yes","No"))
						if("Yes")
							usr.Kaguya()
							usr.name="Kaguya, [html_encode(name)]"
						if("No")
							return
				usr.name=html_encode(name)

	Traits()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.ControlGain = 1
			if(random==4)
				usr.Trait="Pacifist"
			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1

	Uchiha()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
			usr.Uchiha=1
			usr.PrimaryElement="Fire"
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
				usr.Uchiha=1
				usr.PrimaryElement="Fire"
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
				usr.Uchiha=1
				usr.PrimaryElement="Fire"
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.Uchiha=1
				usr.PrimaryElement="Fire"
			if(random==4)
				usr.Trait="Pacifist"
				usr.Uchiha=1
				usr.PrimaryElement="Fire"
			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1
				usr.Uchiha=1
				usr.PrimaryElement="Fire"
	Kaguya()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
			usr.Kaguya=1
			usr.overlays += 'Kaguya.dmi'
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
				usr.Kaguya=1
				usr.overlays += 'Kaguya.dmi'
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
				usr.Kaguya=1
				usr.overlays += 'Kaguya.dmi'
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.Kaguya=1
				usr.overlays += 'Kaguya.dmi'
			if(random==4)
				usr.Trait="Pacifist"
				usr.Kaguya=1
				usr.overlays += 'Kaguya.dmi'
			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1
				usr.Kaguya=1
				usr.overlays += 'Kaguya.dmi'
	Fuuma()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
			usr.Fumma=1
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
				usr.Fumma=1
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
				usr.Fumma=1
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.Fumma=1
			if(random==4)
				usr.Trait="Pacifist"
				usr.Fumma=1

			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1
				usr.Fumma=1

	Hozuki()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
			usr.Hozuki=1
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
				usr.Hozuki=1
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
				usr.Hozuki=1
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.Hozuki=1
			if(random==4)
				usr.Trait="Pacifist"
				usr.Hozuki=1

			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1
				usr.Hozuki=1


	Nara()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
			usr.Nara=1
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
				usr.Nara=1
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
				usr.Nara=1
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.Nara=1
			if(random==4)
				usr.Trait="Pacifist"
				usr.Nara=1
			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1
				usr.Nara=1
	Akimichi()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
			usr.Akimichi=1
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
				usr.Akimichi=1
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
				usr.Akimichi=1
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.Akimichi=1
			if(random==4)
				usr.Trait="Pacifist"
				usr.Akimichi=1
			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1
				usr.Akimichi=1
	Aburame()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
			usr.Aburame=1
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
				usr.Aburame=1
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
				usr.Aburame=1
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.Aburame=1
			if(random==4)
				usr.Trait="Pacifist"
				usr.Aburame=1
			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1
				usr.Aburame=1
	Inuzuka()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
			usr.Inuzuka=1
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
				usr.Inuzuka=1
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
				usr.Inuzuka=1
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.Inuzuka=1
			if(random==4)
				usr.Trait="Pacifist"
				usr.Inuzuka=1
			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1
				usr.Inuzuka=1
	Hyuuga()
		var/random=rand(1,5)
		if(prob(75))
			usr.Trait="Average"
			usr.Hyuuga=1
			usr.overlays += 'Hyuuga.dmi'
		else
			if(random==1)
				usr.Trait="Hard Worker"
				usr.ChakraGain = 1
				usr.ControlGain = 1
				usr.Hyuuga=1
				usr.overlays += 'Hyuuga.dmi'
			if(random==2)
				usr.Trait="Slacker"
				usr.StaminaGain = 1
				usr.Hyuuga=1
				usr.overlays += 'Hyuuga.dmi'
			if(random==3)
				usr.Trait="Genius"
				usr.HealthGain = 1
				usr.Hyuuga=1
				usr.overlays += 'Hyuuga.dmi'
			if(random==4)
				usr.Trait="Pacifist"
				usr.Hyuuga=1
				usr.overlays += 'Hyuuga.dmi'
			if(random==5)
				usr.Trait="Insomniac"
				usr.ControlGain = 1
				usr.StaminaGain = 1
				usr.Hyuuga=1
				usr.overlays += 'Hyuuga.dmi'

	Locate()
		if(usr.Village=="Konohagakure")
			usr.loc=locate(52,58,20)
			usr << "You wake up in the hospital, with no recollection as to how you got there."
		if(usr.Village=="Sunagakure")
			usr.loc=locate(64,181,9)
			usr << "Suddenly you awaken by the sun beaming onto the layers of your eye's with no recollection as to how you got there."
		if(usr.Village=="Kirigakure")
			usr << "You wake up near the school, with no recollection as to how you got there."
			usr.loc=locate(123,179,3)
		if(usr.Village=="Otogakure")
			usr<<"You wake up at a lonesome village in the south west of no where"
			usr.loc=locate(17,29,2)
