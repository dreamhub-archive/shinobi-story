mob/var
	Class = "Villager"
	Clan = "None"
	Village = ""
	Trait = ""
	PrimaryElement = ""
	SecondaryElement = ""
	Yen = 100
	displaykey = ""
	attackable = 1
	stat = 0
	Age = ""

	Hunger = 0
	MaxHunger= 100
	Health = 100
	MaxHealth = 100
	HealthGain = 1.5

	Stamina = 5
	MaxStamina = 5
	StaminaGain = 1.5

	Chakra = 10
	MaxChakra = 10
	ChakraGain = 1.5

	Strength = 1
	MaxStrength = 1
	Agility = 1
	MaxAgility = 1
	Defence = 1
	MaxDefence = 1

	Control = 1
	ControlGain = 1.5
	MaxControl = 1
	Resistance = 1
	MaxResistance = 1

	Taijutsu = 1
	MaxTaijutsu = 1
	Ninjutsu = 1
	MaxNinjutsu = 1
	Genjutsu = 1
	MaxGenjutsu = 1

	Squad = ""
	SquadName = ""
	SquadLeader = 0
	SquadMember = 0

	Cap = 100 // Acad - 100, Genin - 500, Chuunin - 2000, Jounin - 5000, Anbu - 7500, Sannin - 10000.

mob/Stat()
	if(usr.stat)
		statpanel("[usr]")
		stat(usr)
		stat("*Basic Information*","")
		if(usr.Clan=="None"|usr.Clan=="")
			stat("Clan","You are not apart of a Clan")
		else
			stat("Clan","You are part of the [Clan] Clan")
		stat("Village","You are a shinobi of [Village] no Sato")
		stat("Ninja Rank","You are a [Class]")
		stat("*Status Information*","")
		stat("Health","You are [round((usr.Health/usr.MaxHealth)*100)]% healthy")
		stat("Hunger","[round((usr.Hunger/usr.MaxHunger)*100)]%")
		stat("Stamina","You are at [round((Stamina/MaxStamina)*100)]% of your maximum stamina")
		stat("Chakra","You are at [round((Chakra/MaxChakra)*100)]% of your maximum chakra")
		stat("Age","You are [usr.Age] years old")
		stat("Year","It is now year [year]")
		stat("*Physical Atrributes*","")
		stat("[round(strpcnt)]% Strength")
		stat("[round(agipcnt)]% Agility")
		stat("[round(defpcnt)]% Defence")
		stat("*Chakra Atrributes*","")
		stat("[round(conpcnt)]% Control")
		stat("[round(respcnt)]% Resistance")
		stat("*Jutsu Atrributes*","")
		stat("[round(taipcnt)]% Taijutsu")
		stat("[round(ninpcnt)]% Ninjutsu")
		stat("[round(genpcnt)]% Genjutsu")
		stat("*Other Information*","")
		stat("Yen","You currently have [Yen]")

		stat("*Inventory*","")
		for(var/obj/items/O in usr.contents)
			stat(O)

		if(!SquadName=="")
			statpanel("Squad")
			stat("**[SquadName]**")
			for(var/mob/M in world)
				if(M.Squad==usr.Squad)
					if(M.SquadLeader)
						stat(M)
					if(M.SquadMember)
						stat(M)

		statpanel("Jutsu")
		stat("*Doujutsu*","")
		for(var/obj/Doujutsu/D in contents)
			stat(D)

		stat("*Genjutsu*","")
		for(var/obj/Genjutsu/A in contents)
			stat(A)

		stat("*Ninjutsu*","")
		for(var/obj/Ninjutsu/B in contents)
			stat(B)

		stat("*Taijutsu*","")
		for(var/obj/Taijutsu/C in contents)
			stat(C)

		stat("*Senjutsu*","")
		for(var/obj/Senjutsu/C in contents)
			stat(C)

