obj/Ninjutsu/Amaterasu
	icon = 'Skillcard.dmi'
	icon_state = "Amaterasu"
	Click()
		if(src in usr.contents)
			var/obj/Amaterasu/A = new
			A.loc=usr.loc
			A.dir = usr.dir
			walk(A,usr.dir)
			A.loc=usr.loc
			A.dir = usr.dir
			walk(A,usr.dir)



obj/Ninjutsu/Surge
	icon = 'Skillcard.dmi'
	icon_state = "surge"
	Click()
		viewers()<<"You feel a rush of chakra emense from [usr]. Suddenly the the area begins to shake!"
		usr.PotentialSurge()


obj/Ninjutsu/Edo_Tensei
	icon='Skillcard.dmi'
	icon_state="Edo"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.Chakra<usr.MaxChakra*0.80)
					return
				usr.Chakra-=(usr.MaxChakra*0.80)
				usr.Health-=(usr.MaxHealth*0.30)
				var/list/V = new/list
				for(var/mob/M in oview())
					V.Add(M)
				var/mob/A=input("Who would you like to use Edo Tensei on?","Cancel") in V
				if(A==null)
					return
				if(usr.Ninjutsu >= A.Ninjutsu*1.1)
					A.move=0
					sleep(50)
					A.loc=locate(289,11,20)
					A.move=1
				for(var/mob/M in world)
					V.Add(M)
				var/mob/B=input("Who would you like to Ressurect while using Edo Tensei?","Cancel") in V
				if(B==null)
					return
				if(B.Dead)
					B << "[A] has revived you with Edo Tensei No Jutsu!"
					B.loc=locate(usr.x,usr.y,usr.z)
					B.y-=1
					B.onwater=0
					viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Edo Tensei no Jutsu!"
					usr.MaxNinjutsu += (1 *0.01)
				else
					usr << "[A] resists your Edo Tensei!"

obj/Ninjutsu/Jagei_Jubaku_no_Jutsu
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Jagei"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<10)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Jagei Jubaku no Jutsu has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=10
				var/obj/Snake_W/A = new
				A.damage = (usr.Ninjutsu/4)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Jagei Jubaku no Jutsu!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0

obj/Snake_W
	icon='Wire.dmi'
	icon_state="Head"
	density = 1
	var/damage
	New()
		spawn(100)
		del src
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				M.move=0
				M.overlays +='Wire.dmi'
				sleep(100)
				M.move=1
				M.overlays -='Wire.dmi'
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)
	Move()
		var/obj/SnakeTrail/A = new
		A.loc = src.loc
		A.dir = src.dir
		..()

obj/SnakeTrail
	icon='Wire.dmi'
	icon_state="Trail"
	density =0
	var/damage
	New()
		spawn(70)
		del src