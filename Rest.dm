mob/var/resting=0
mob/var/allowmed=1
mob/verb
	Meditate()
		set category = "Combat"
		if(usr.KO)
			return
		if(usr.onwater||usr.oncliff)
			usr << "You cant Meditate while your training!"
			return
		if(!usr.resting&&usr.move&&usr.allowmed)
			usr.resting=1
			usr.meditate=1
			usr.icon_state="Focus"
			usr.move=0
			usr.rest()
			usr.meditate()
		else
			usr.resting=0
			usr.icon_state=""
			usr.move=1
			usr.meditate=0
			usr.allowmed=0
			sleep(50)
			usr.allowmed=1
mob/proc
	rest()
		spawn(20)
		if(usr.resting)

			if(usr.Chakra < usr.MaxChakra)
				usr.Chakra += (usr.RegenChakra*1.3)
				if(usr.Chakra > usr.MaxChakra)
					usr.Chakra = usr.MaxChakra

			if(usr.Stamina < usr.MaxStamina)
				usr.Stamina += (usr.MaxStamina/20)
				if(usr.Stamina > usr.MaxStamina)
					usr.Stamina = usr.MaxStamina


			if(usr.Health < usr.MaxHealth)
				usr.Health += (usr.RegenHealth*1.3)
				if(usr.Health > usr.MaxHealth)
					usr.Health = usr.MaxHealth

			if(usr.Strength < usr.MaxStrength)
				usr.Strength += (usr.MaxStrength/20)
				if(usr.Strength > usr.MaxStrength)
					usr.Strength = usr.MaxStrength

			if(usr.Agility < usr.MaxAgility)
				usr.Agility += (usr.MaxAgility/20)
				if(usr.Agility > usr.MaxAgility)
					usr.Agility = usr.MaxAgility

			if(usr.Defence < usr.MaxDefence)
				usr.Defence += (usr.MaxDefence/20)
				if(usr.Defence > usr.MaxDefence)
					usr.Defence = usr.MaxDefence

			if(usr.Control < usr.MaxControl)
				usr.Control += (usr.MaxControl/20)
				if(usr.Control > usr.MaxControl)
					usr.Control = usr.MaxControl

			if(usr.Resistance < usr.MaxResistance)
				usr.Resistance += (usr.MaxResistance/20)
				if(usr.Resistance > usr.MaxResistance)
					usr.Resistance = usr.MaxResistance

			if(usr.Taijutsu < usr.MaxTaijutsu)
				usr.Taijutsu += (usr.MaxTaijutsu/20)
				if(usr.Taijutsu > usr.MaxTaijutsu)
					usr.Taijutsu = usr.MaxTaijutsu

			if(usr.Ninjutsu < usr.MaxNinjutsu)
				usr.Ninjutsu += (usr.MaxNinjutsu/20)
				if(usr.Ninjutsu > usr.MaxNinjutsu)
					usr.Ninjutsu = usr.MaxNinjutsu

			if(usr.Genjutsu < usr.MaxGenjutsu)
				usr.Genjutsu += (usr.MaxGenjutsu/20)
				if(usr.Genjutsu > usr.MaxGenjutsu)
					usr.Genjutsu = usr.MaxGenjutsu
			usr.rest()
mob/var/bedresting=1
mob/proc
	bedrest()
		spawn(20)
		if(usr.bedresting)
			if(usr.Chakra < usr.MaxChakra)
				usr.Chakra += (usr.RegenChakra*3)
				if(usr.Chakra > usr.MaxChakra)
					usr.Chakra = usr.MaxChakra

			if(usr.Stamina < usr.MaxStamina)
				usr.Stamina += (usr.MaxStamina/20)
				if(usr.Stamina > usr.MaxStamina)
					usr.Stamina = usr.MaxStamina


			if(usr.Health < usr.MaxHealth)
				usr.Health += (usr.RegenHealth*3)
				if(usr.Health > usr.MaxHealth)
					usr.Health = usr.MaxHealth

			if(usr.Strength < usr.MaxStrength)
				usr.Strength += (usr.MaxStrength/20)
				if(usr.Strength > usr.MaxStrength)
					usr.Strength = usr.MaxStrength

			if(usr.Agility < usr.MaxAgility)
				usr.Agility += (usr.MaxAgility/20)
				if(usr.Agility > usr.MaxAgility)
					usr.Agility = usr.MaxAgility

			if(usr.Defence < usr.MaxDefence)
				usr.Defence += (usr.MaxDefence/20)
				if(usr.Defence > usr.MaxDefence)
					usr.Defence = usr.MaxDefence

			if(usr.Control < usr.MaxControl)
				usr.Control += (usr.MaxControl/20)
				if(usr.Control > usr.MaxControl)
					usr.Control = usr.MaxControl

			if(usr.Resistance < usr.MaxResistance)
				usr.Resistance += (usr.MaxResistance/20)
				if(usr.Resistance > usr.MaxResistance)
					usr.Resistance = usr.MaxResistance

			if(usr.Taijutsu < usr.MaxTaijutsu)
				usr.Taijutsu += (usr.MaxTaijutsu/20)
				if(usr.Taijutsu > usr.MaxTaijutsu)
					usr.Taijutsu = usr.MaxTaijutsu

			if(usr.Ninjutsu < usr.MaxNinjutsu)
				usr.Ninjutsu += (usr.MaxNinjutsu/20)
				if(usr.Ninjutsu > usr.MaxNinjutsu)
					usr.Ninjutsu = usr.MaxNinjutsu

			if(usr.Genjutsu < usr.MaxGenjutsu)
				usr.Genjutsu += (usr.MaxGenjutsu/20)
				if(usr.Genjutsu > usr.MaxGenjutsu)
					usr.Genjutsu = usr.MaxGenjutsu
			usr.bedrest()


mob/var/meditate=0
mob/proc
	meditate()
		spawn(100)
		if(usr.resting)
			usr.MaxChakra += (1 *0.01)
			usr.Exp += (1 *0.0015)
			usr.meditate()


