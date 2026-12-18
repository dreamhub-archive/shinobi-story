mob/var
	Gain1=1
	Gain2=0
	Gain3=0
	Gain4=0
	Exp=1

	MGain1=1
	MGain2=0
	MGain3=0
mob/proc
	Jutsu_Gain2()
		MaxStamina += (1 *0.02*usr.Exp/0.5)
		MaxTaijutsu += (1 *0.0023*usr.Exp/1.5)
		if(src.Gain1)
			MaxStrength += (1 *0.0024*usr.Exp/3.5)
			MaxAgility += (1 *0.0024*usr.Exp/3.5)
			MaxDefence += (1 *0.0024*usr.Exp/3.5)
		if(src.Gain2)
			MaxStrength += (1 *0.0032*usr.Exp/3.8)
			MaxAgility += (1 *0.0021*usr.Exp/3.5)
			MaxDefence += (1 *0.0021*usr.Exp/3.5)
		if(src.Gain3)
			MaxStrength += (1 *0.0021*usr.Exp/3.5)
			MaxAgility += (1 *0.0032*usr.Exp/3.8)
			MaxDefence += (1 *0.0021*usr.Exp/3.5)
		if(src.Gain4)
			MaxStrength += (1 *0.0021*usr.Exp/3.5)
			MaxAgility += (1 *0.0021*usr.Exp/3.5)
			MaxDefence += (1 *0.0032*usr.Exp/3.8)

mob/proc
	Jutsu_Gain()
		MaxChakra += (1 *0.0021*usr.Exp)
		if(src.MGain1)
			MaxControl += (1 *0.0018*usr.Exp/3.5)
			MaxResistance += (1 *0.0018*usr.Exp/10.5)
		if(src.MGain2)
			MaxControl += (1 *0.0025*usr.Exp/0.8)
			MaxResistance += (1 *0.0015*usr.Exp/3.5)
		if(src.MGain3)
			MaxControl += (1 *0.0015*usr.Exp/3.5)
			MaxResistance += (1 *0.0025*usr.Exp/3.8)

mob/verb
	Change_Physical_Gain()
		set category = "Combat"
		switch(input("What would you like to focus on") in list("Equal Gains","Strength","Agility","Defence","Cancel"))
			if("Equal Gains")
				usr.Gain1=1
				usr.Gain2 = 0
				usr.Gain3 = 0
				usr.Gain4 = 0
			if("Strength")
				usr.Gain1=0
				usr.Gain2=1
				usr.Gain3 = 0
				usr.Gain4 = 0
			if("Agility")
				usr.Gain3=1
				usr.Gain1=0
				usr.Gain2 = 0
				usr.Gain4 = 0
			if("Defence")
				usr.Gain4=1
				usr.Gain1=0
				usr.Gain2 = 0
				usr.Gain3 = 0
	Change_Chakra_Gain()
		set category = "Combat"
		switch(input("What would you like to focus on") in list("Equal Gains","Control","Resistance","Cancel"))
			if("Equal Gains")
				usr.MGain1=1
				usr.MGain2 = 0
				usr.MGain3 = 0
			if("Control")
				usr.MGain1=0
				usr.MGain2=1
				usr.MGain3 = 0
			if("Resistance")
				usr.MGain3=1
				usr.MGain1=0
				usr.MGain2 = 0


