mob/proc
	Step()
		if(usr.weights==0)
			if(usr.run==1)
				if(usr.Stamina<=usr.MaxStamina/25)
					usr.Run()
					usr<<"You have ran out of energy..."
					return
				if(usr.speed>=5)
					usr.Stamina-=usr.MaxStamina/250
					step(usr,usr.dir)
					sleep(1)
				if(usr.speed>=8)
					step(usr,usr.dir)
					sleep(2)
				if(usr.speed>=12)
					step(usr,usr.dir)
					sleep(2)
				if(usr.speed>=15)
					step(usr,usr.dir)
					sleep(2)
			step(usr,usr.dir)
			return
		if(usr.Stamina<=usr.MaxStamina/50)
			return
		if(usr.candash==1)
			usr.candash=0
			if(usr.speed>>8)
				step(usr,usr.dir)
			if(usr.speed>>16)
				step(usr,usr.dir)
			if(usr.speed>>32)
				step(usr,usr.dir)
			step(usr,usr.dir)
			return
		if(usr.stepping==0)
			usr.candash=1
			sleep(1)
			usr.candash=0
		if(usr.stepping==1)
			return
		usr.stepping=1
		if(usr.speed<<8)
			usr.speed*=1.00005
		else
			usr.speed*=1.000025
		usr.MaxAgility*=1.0001
		usr.MaxStamina*=1.0001
		usr.Exp += rand(0.050,0.068)
		sleep(8-usr.speed)
		usr.Stamina-=usr.MaxStamina/500
		if(usr.Stamina>=usr.MaxStamina)
			usr.Stamina=usr.MaxStamina
		step(usr,usr.dir)
		usr.stepping=0
mob/verb
	Run()
		if(usr.run==1)
			usr.run=0
			usr<<"You have stopped running!"
			return
		if(usr.Stamina<=usr.MaxStamina/25)
			usr<<"You are exhausted. Rest up before trying to run again."
			usr.run=0
			return
		usr.run=1
		usr<<"You have started to run! Be aware that you need to have trained using weights for a while before you can do so."
		return

mob/var
	stepping=0
	speed=4
	candash=0
	weights=0
	run

client
	North()
		usr.dir=NORTH
		usr.Step()



	South()
		usr.dir=SOUTH
		usr.Step()



	East()
		usr.dir=EAST
		usr.Step()



	West()
		usr.dir=WEST
		usr.Step()



	Northwest()
		usr.dir=NORTHWEST
		usr.Step()



	Northeast()
		usr.dir=NORTHEAST
		usr.Step()



	Southwest()
		usr.dir=SOUTHWEST
		usr.Step()



	Southeast()
		usr.dir=SOUTHEAST
		usr.Step()

