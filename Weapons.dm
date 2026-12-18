/* Weapons
Samehada
Kunai
Shuriken
Needles
Tanto
Katana
Staff?
*/
obj/items/Chakra_Paper
	icon='Paper.dmi'
	verb/Chakra_Test()
		set src in usr
		usr << "Your primary element is: [usr.PrimaryElement]"
		usr << "Your secondary element is: [usr.SecondaryElement]"
		del src
mob/Dead_Body

mob/var
	Weapon=0
	Weights=0
	Samehada=0
obj/Shuriken
	icon='Shuriken.dmi'
	density=1
	var/damage
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				if(M.Weapon&&M.attacking)
					if(get_step(M,src))
						walk(src,0)
						var/obj/items/Weapon/Shuriken/A = new
						A.loc = src.loc
						del(src)
					else
						M.Health -= damage
						M.Ko()
						del(src)
				else
					M.Health -= damage
					M.Ko()
					del(src)
		if(istype(M,/turf))
			if(M.density)
				walk(src,0)
				var/obj/items/Weapon/Shuriken/A = new
				A.loc = src.loc
				del(src)

obj/Explosive_Tag
	icon='Explosive tag.dmi'
	density=1
	var/damage
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				if(M.Weapon&&M.attacking)
					if(get_step(M,src))
						walk(src,0)
						var/obj/items/Weapon/Explosive_Tag/A = new
						A.loc = src.loc
						del(src)
					else
						M.Health -= damage
						M.Ko()
						spawn() flick('Explode.dmi',M)
						del(src)
				else
					M.Health -= damage
					spawn() flick('Explode.dmi',M)
					M.Ko()
					del(src)
		if(istype(M,/turf))
			if(M.density)
				walk(src,0)
				var/obj/items/Weapon/Explosive_Tag/A = new
				A.loc = src.loc
				del(src)




obj/Kunai
	icon='Kunai.dmi'
	icon_state="Throw"
	density=1
	var/damage
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				if(M.Weapon&&M.attacking)
					if(get_step(M,src))
						walk(src,0)
						var/obj/items/Weapon/Kunai/A = new
						A.loc = src.loc
						del(src)
					else
						M.Health -= damage
						M.Ko()
						del(src)
				else
					M.Health -= damage
					M.Ko()
					del(src)
		if(istype(M,/turf))
			if(M.density)
				walk(src,0)
				var/obj/items/Weapon/Kunai/A = new
				A.loc = src.loc
				del(src)
obj/Windmill
	icon='Windmill.dmi'
	density=1
	var/damage
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				if(M.Weapon&&M.attacking)
					if(get_step(M,src))
						walk(src,0)
						var/obj/items/Weapon/Windmill/A = new
						A.loc = src.loc
						del(src)
					else
						M.Health -= damage
						M.Ko()
						del(src)
				else
					M.Health -= damage
					M.Ko()
					del(src)
		if(istype(M,/turf))
			if(M.density)
				walk(src,0)
				var/obj/items/Weapon/Windmill/A = new
				A.loc = src.loc
				del(src)
obj/Senbon
	icon='Senbon.dmi'
	density=1
	var/damage
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				if(M.Weapon&&M.attacking)
					if(get_step(M,src))
						walk(src,0)
						var/obj/items/Weapon/Senbon/A = new
						A.loc = src.loc
						del(src)
					else
						M.Health -= damage
						M.Ko()
						del(src)
				else
					M.Health -= damage
					M.Ko()
					del(src)
		if(istype(M,/turf))
			if(M.density)
				walk(src,0)
				var/obj/items/Weapon/Senbon/A = new
				A.loc = src.loc
				del(src)

obj/items/Weapon
	Samehada
		icon='Samehada.dmi'
		icon_state="Inv"
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.Weapon=1
					usr.overlays += src.icon
					usr.Samehada=1
				else
					src.worn = 0
					src.suffix=""
					usr.Weapon=0
					usr.overlays -= src.icon
					usr.Samehada=0
	Raiga
		icon='Raiga.dmi'
		icon_state="Inv"
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.Weapon=1
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.Weapon=0
					usr.overlays -= src.icon
	Kubiriki
		icon='Kubiriki.dmi'
		icon_state="Inv"
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.Weapon=1
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.Weapon=0
					usr.overlays -= src.icon
	Kunai
		icon='Kunai.dmi'
		icon_state="Inv"
		var/Kunai=1
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.Weapon=1
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.Weapon=0
					usr.overlays -= src.icon

		verb/Throw()
			if(src.worn==0&&usr.Weapon==0)
				var/obj/Kunai/A = new
				A.damage = (usr.Ninjutsu/5)+2
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				if(Kunai==1)
					del(src)
					return
				Kunai-=1
	Explosive_Tag
		icon='Explosive Tag.dmi'
		icon_state="Inv"
		var/Tag=1
		/*Click()
			if(src in usr.contents)
				if(!src.worn)

				else*/


		verb/Throw()
			if(src.worn==0&&usr.Weapon==0)
				var/obj/Explosive_Tag/A = new
				A.damage = (usr.Ninjutsu/5)+2
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				if(Tag==1)
					del(src)
					return
				Tag-=1


	Log
		icon='Log.dmi'
		icon_state="Inv"
		Click()
			if(src in usr.contents)
				var/mob/A = new/mob/Log/Log
				A.loc=usr.loc
				A.Health=100
				A.MaxHealth=100
				A.Defence=usr.Defence/3
				A.attackable=1
				A.Savable=0
				del(src)


	Tanto
		icon='Tanto.dmi'
		icon_state="Inv"
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.Weapon=1
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.Weapon=0
					usr.overlays -= src.icon

	Shuriken
		icon='Shuriken.dmi'
		icon_state="Inv"
		var/shuriken=1
		verb/Throw()
			var/obj/Shuriken/A = new
			A.damage = (usr.Ninjutsu/5)+2
			A.loc=usr.loc
			A.dir = usr.dir
			walk(A,usr.dir)
			if(shuriken==1)
				del(src)
				return
			shuriken-=1
			src.suffix = "You current have [src.shuriken] in this stack"
	Windmill
		icon='Windmill.dmi'
		icon_state="Inv"
		var/Windmill=1
		verb/Throw()
			var/obj/Windmill/A = new
			A.damage = (usr.Ninjutsu/3)+2
			A.loc=usr.loc
			A.dir = usr.dir
			walk(A,usr.dir)
			if(Windmill==1)
				del(src)
				return
			Windmill-=1
			src.suffix = "You current have [src.Windmill] in this stack"

	Senbon
		icon='Senbon.dmi'
		icon_state="Inv"
		var/senbon=1
		verb/Throw()
			var/obj/Senbon/A = new
			A.damage = (usr.Ninjutsu/5)+2
			A.loc=usr.loc
			A.dir = usr.dir
			walk(A,usr.dir)
			if(senbon==1)
				del(src)
				return
			senbon-=1
			src.suffix = "You current have [src.senbon] in this stack"
	Weights
		icon='Weights.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
					//usr.Weights()
					usr.weights=1
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
					usr.weights=0


	ZenjuSword
		icon='missingsword.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.Weapon=1
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.Weapon=0
					usr.overlays -= src.icon
	/*Weights
		icon='Weights.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
					usr.Weights()
					usr.Weights=1
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
					usr.Weights=0


mob/proc
	Weights()
		if(!usr.Weights)
			usr.MaxStamina += (1 *0.015)
			if(usr.Stamina > 0)
				if(usr.MaxStamina >= 75)
					usr.Spar_Gain()
				else
					usr.Stamina -= rand(1,3)
					usr.Spar_Gain()
					usr.MaxStamina += (1 *0.018)
			else
				usr.Health -= rand(1,3)
				usr.Ko()
			usr.waterproc=0
			spawn(30)
			usr.Weights()
		else
			usr.Weights=0*/


