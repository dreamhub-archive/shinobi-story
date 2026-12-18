mob/var/Red=0
mob/var/Green=0
mob/var/Yellow=0
obj/items
	var/worn=0
	Nichibotsu_Ring
		icon='Akatsuki_Ring.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
				else
					src.worn = 0
					src.suffix=""
	verb
		Pick_Up()
			set src in oview(1)
			if(istype(src,/obj/items/Weapon/Shuriken))
				src.suffix = "You current have [src:shuriken] in this stack"
			if(istype(src,/obj/items/Weapon/Windmill))
				src.suffix = "You current have [src:Windmill] in this stack"
			if(istype(src,/obj/items/Weapon/Senbon))
				src.suffix = "You current have [src:senbon] in this stack"
			if(istype(src,/mob/Log/Log))
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]picks up the Log<font color = white>*)"
			src.Move(usr)

		Drop()
			set src in usr.contents
			if(istype(src,/obj/items/Weapon/Shuriken))
				var/amount = input("How many shuriken would you like to drop? you current have [src:shuriken] in this stack.\n(Enter 0 to cancel)") as num
				if(amount==0||amount>src:shuriken)
					return
				var/obj/items/Weapon/Shuriken/A = new
				A.shuriken=amount
				A.Move(usr.loc)
				if(amount>=src:shuriken)
					del(src)
			if(istype(src,/obj/items/Weapon/Log))
				var/mob/A = new/mob/Log/Log
				A.loc=usr.loc
				A.Health=100
				A.MaxHealth=100
				A.Defence=usr.Defence/2
				A.attackable=1
				A.Savable=0
				del(src)
			if(istype(src,/obj/items/Weapon/Senbon))
				var/amount = input("How many shuriken would you like to drop? you current have [src:senbon] in this stack.\n(Enter 0 to cancel)") as num
				if(amount==0||amount>src:senbon)
					return
				var/obj/items/Weapon/Senbon/A = new
				A.senbon=amount
				A.Move(usr.loc)
				if(amount>=src:senbon)
					del(src)
			if(!src.worn)
				src.Move(usr.loc)

	Nichibotsu_Cloak
		icon='Akatsuki_Cloak.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon

obj/items/Pills
	Akimichi_Pills
		icon='Pills.dmi'
		verb/Open()
			set src in usr.contents
			var/obj/items/Pills/Green/A = new()
			var/obj/items/Pills/Yellow/B = new()
			var/obj/items/Pills/Red/C = new()
			usr.contents += A
			usr.contents += B
			usr.contents += C
			del(src)
	Green
		icon='Pills.dmi'
		icon_state="1"
		Click()
			if(src in usr.contents)
				if(usr.Health<10)
					return
				if(usr.Yellow)
					return
				if(usr.Red)
					return
				usr.Health -=25
				usr.Taijutsu *= 2
				usr.Defence *= 2.7
				usr.contents += new/obj/Ninjutsu/Bubun_Baika_no_Jutsu
				usr.Green=1
				del(src)
				sleep(300)
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Defence = usr.MaxDefence
				usr.Green=0
	Yellow
		icon='Pills.dmi'
		icon_state="2"
		Click()
			if(src in usr.contents)
				if(usr.Health<10)
					return
				if(usr.Green)
					return
				if(usr.Red)
					return
				usr.Health -=50
				usr.Taijutsu *= 3.8
				usr.Defence *= 4
				usr.Yellow=1
				del(src)
				sleep(500)
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Defence = usr.MaxDefence
				usr.Yellow=0
	Red
		icon='Pills.dmi'
		icon_state="3"
		Click()
			if(src in usr.contents)
				if(usr.Health<10)
					return
				if(usr.Yellow)
					return
				if(usr.Green)
					return
				usr.Health -=75
				usr.Taijutsu *= 7.8
				usr.Defence *= 5
				usr.Agility *= 6
				usr.overlays += 'Wings.dmi'
				usr.Red=1
				usr.contents += new/obj/Taijutsu/Choudan_Bakugeki
				del(src)
				sleep(800)
				usr.overlays -= 'Wings.dmi'
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Defence = usr.MaxDefence
				usr.Agility = usr.MaxAgility
				usr.Red=0
				usr.contents -= /obj/Taijutsu/Choudan_Bakugeki



obj/items/Scrolls
	Nichibotsu_Clothing
		icon='Scrolls.dmi'
		icon_state="5"
		verb/Summon_Clothing()
			set src in usr.contents
			var/obj/items/Clothing/Nichibotsu_Cloak/A = new()
			var/obj/items/Clothing/Nichibotsu_Hat/B = new()
			usr.contents += A
			usr.contents += B
	Earth_Scroll
		icon='scroll1.dmi'
		icon_state="Earth"
	Heaven_Scroll
		icon='scroll1.dmi'
		icon_state="Heaven"
	Scroll
		icon='Mscroll.dmi'
		var/profile2={"<html><head><center><title>Scroll</title></center></head><body>Text goes here</body>"}
		verb/Write_Scroll()
			profile2=input(usr,"Edit","Edit Profile",profile2) as message
		Click()
			if(src in usr.contents)
				usr<<browse(src.profile2,"window=[src];size=500x350")
				icon_state="read"
				sleep(50)
				icon_state=""
	Weapon_Scroll
		icon='Mscroll.dmi'
		Click()
			if(src in usr.contents)
				var/obj/items/Weapon/Kunai/A = new()
				var/obj/items/Weapon/Windmill/B = new()
				var/obj/items/Weapon/Shuriken/C = new()
				usr.contents += A
				usr.contents += B
				usr.contents += C
				icon_state="read"
				sleep(25)
				icon_state=""
				del(src)




	Kage_Bunshin_Scroll
		icon='Scrolls.dmi'
		icon_state="5"
		verb/Summon_Clothing()
			set src in usr.contents
			var/obj/items/Clothing/Nichibotsu_Cloak/A = new()
			var/obj/items/Clothing/Nichibotsu_Hat/B = new()
			usr.contents += A
			usr.contents += B
	Kage_Clothing
		icon='Scrolls.dmi'
		icon_state="3"
		verb/Summon_Clothing()
			set src in usr.contents
			var/obj/items/Clothing/Kage_Suit/A = new()
			var/obj/items/Clothing/Kage_Hat/B = new()
			usr.contents += A
			usr.contents += B
	MizuKage_Clothing
		icon='Scrolls.dmi'
		icon_state="1"
		verb/Summon_Clothing()
			set src in usr.contents
			var/obj/items/Clothing/MizuKage_Suit/A = new()
			var/obj/items/Clothing/MizuKage_Hat/B = new()
			usr.contents += A
			usr.contents += B
	Kazekage_Clothing
		icon='Scrolls.dmi'
		icon_state="1"
		verb/Summon_Clothing()
			set src in usr.contents

			var/obj/items/Clothing/RaiKage_Hat/B = new()

			usr.contents += B
	Toad_Summoning
		icon='scroll1.dmi'
		icon_state="Tscroll"
		var/Kuchiyoseskill=1
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
		verb/Summon_Toad()
			set src in usr.contents
			for(var/mob/Toad/E in world)
				if(E.Owner==usr.key)
					usr << "You may only summon one Toad at a time."
					return
			if(usr.Chakra<500)
				return
			if(!usr.move)
				return
				if(prob(10/Kuchiyoseskill/Kuchiyoseskill/Kuchiyoseskill))
					usr<<"Your understanding of the Kuchiyose no Jutsu has increased."
					Kuchiyoseskill+=1
			usr.Jutsu_Gain()
			usr.MaxNinjutsu += (1 *0.002)
			usr.Chakra-=usr.MaxChakra*(0.8/Kuchiyoseskill)
			var/mob/Toad/E = new()
			E.Owner = usr.key
			E.loc = usr.loc
			E.Health=100
			E.MaxHealth=100
			E.Chakra=usr.Chakra/5
			E.MaxChakra=usr.MaxChakra/5
			E.Strength=usr.Strength/4
			E.Agility=usr.Agility/3
			E.Defence=usr.Defence/6
			E.Control=usr.Control/7
			E.Resistance=usr.Resistance/7
			E.Taijutsu=usr.Taijutsu/5
			E.Ninjutsu=usr.Ninjutsu/2
			E.Genjutsu=usr.Genjutsu/1

			icon_state="Tread"
			sleep(50)
			icon_state="Tscroll"
obj/items/Clothing
	Nichibotsu_Cloak
		icon='Akatsuki_Cloak.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Nichibotsu_Hat
		icon='Akatsuki_Hat.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.name = "**Concealed Figure**"
					usr.overlays -= usr.hair
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.name = usr.Oname
					usr.overlays += usr.hair
					usr.overlays -= src.icon

	Sound_Outfit
		icon='Clothing_Sound.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon

	Coat
		icon='Clothing_Coat.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon


	Hoodie
		icon='Hoodie.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Female_Coat
		icon='Clothing_Coat2.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon

	Gloves
		icon='Clothing_Gloves.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Vest
		icon='Clothing_Vest.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Belt
		icon='Clothing_Belt.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Leaf_Jounin
		icon='Clothing_Jounin.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Toad_Sage
		icon='Toad_Sage.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Snake_Sage
		icon='Snake_Sage.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Leaf_Chuunin
		icon='Clothing_LeafChuunin.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Pants
		icon='Clothing_Pants.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Kumo_Jounin
		icon='Clothing_SandJounin.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Kumo_Chuunin
		icon='Clothing_SandChuunin.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon

	Mist_Jounin
		icon='Clothing_MistJounin.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Mist_Chuunin
		icon='Clothing_MistChuunin.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Shirt
		icon='Clothing_Shirt.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Scarf
		icon='Clothing_Scarf.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Shoes
		icon='Clothing_Shoes.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Shorts
		icon='Shorts.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon

	Headband
		icon='Headband.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
		verb/Change_Headband()
			switch(input(" How would you like to wear your Headband?") in list("Normal","Neck","Leg",/*"Bandanna",*/"Kakashi","Waist",/*"Arm",*/"Cancel"))
				if("Kakashi")
					src.icon='Kakashi.dmi'
				if("Normal")
					src.icon='Headband.dmi'
				if("Leg")
					src.icon='Leg.dmi'
				if("Waist")
					src.icon='Waist.dmi'

				if("Neck")
					src.icon='Neck.dmi'
	Cloak
		icon='Clothing_Cloak.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Robe
		icon='Clothing_Cloak2.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Boots
		icon='Clothing_Boots.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Anbu_Mask_Red
		icon='Clothing_AnbuMask.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Anbu_Armor
		icon='Clothing_Anbu.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Anbu_Mask_Blue
		icon='Clothing_AnbuMask2.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Long_Sleeved_Shirt
		icon='Clothing_LongShirt.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Facemask
		icon='Clothing_Facemask.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Kage_Suit
		icon='Clothing_KageLeaf.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	Kage_Hat
		icon='Kage_Hat.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays -= usr.hair
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays += usr.hair
					usr.overlays -= src.icon

	MizuKage_Suit
		icon='Clothing_KiriKage.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	MizuKage_Hat
		icon='KiriKage_Hat.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays -= usr.hair
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays += usr.hair
					usr.overlays -= src.icon

	RaiKage_Suit
		icon='Clothing_KumoKage.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays -= src.icon
	RaiKage_Hat
		icon='Suna_Hat.dmi'
		Click()
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.suffix = "**Equipped**"
					usr.overlays -= usr.hair
					usr.overlays += src.icon
				else
					src.worn = 0
					src.suffix=""
					usr.overlays += usr.hair
					usr.overlays -= src.icon



obj/Clothing/medicsuit
	icon = 'medicsuit.dmi'
	var/worn=0
	Click()
		if(src in usr.contents)
			if(!src.worn)
				src.worn=1
				src.suffix = "**Equipped**"
				usr.overlays += 'medicsuit.dmi'
			else
				src.worn = 0
				src.suffix= ""
				usr.overlays -= 'medicsuit.dmi'

	verb
		Pick_Up()
			set src in oview(1)
			if(istype(src,/obj/Clothing/medicsuit))
				src.suffix = ""
				src.Move(usr)

		Drop()
			set src in usr.contents
			if(istype(src,/obj/Clothing/medicsuit))


				A.Move(usr.loc)

