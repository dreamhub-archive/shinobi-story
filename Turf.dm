turf
	name="Konohagakure Online"
turf/Teleporter
	var/goto_x
	var/goto_y
	var/goto_z
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(goto_x,goto_y,goto_z)
turf/TeleporterKonOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(M.x,299,2)
turf/TeleporterKonIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(M.x,2,1)
turf/TeleporterKiriIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(2,M.y,3)
turf/TeleporterKiriOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(299,M.y,4)
turf/TeleporterForestIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(2,M.y,4)
turf/TeleporterForestOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(299,M.y,2)
turf/TeleporterSunaIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(299,M.y,9)
turf/TeleporterSunaOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(2,M.y,2)
turf/TeleporterValleyIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(2,M.y,6)
turf/TeleporterValleyOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(299,M.y,1)
turf/TeleporterSoundIn
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(2,M.y,7)
turf/TeleporterSoundOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				M.loc = locate(299,M.y,6)
turf/Tsukuyomi
	icon='Tsukuyomi.dmi'
	Floor
		icon_state="Black"
	Base
		icon_state="Base"
	Cross
		icon_state="Cross"
turf/Clan
	icon='SkillCard.dmi'
	Uchiha
		icon_state="Uchiha"
		layer = 15
	Nara
		icon_state="Nara"
		layer = 15
	Hyuuga
		icon_state="Hyuuga"
		layer = 15
	Inuzuka
		icon_state="Inuzuka"
		layer = 15
	Aburame
		icon_state="Aburame"
		layer = 15
	Akimichi
		icon_state="Akimichi"
		layer = 15
	Fire
		icon_state="Katon"
		layer = 15
	Water
		icon_state="Suiton"
		layer = 15
	Lightning
		icon_state="Raiton"
		layer = 15
	Earth
		icon_state="Doton"
		layer = 15
	Wind
		icon_state="Fuuton"
		layer = 15
turf
	Block
		opacity=1
	Dense
		density=1
turf/Terrain
	icon='Turf.dmi'

	Sand
		icon_state="Sand"


	Grass
		Dark
			icon_state="darkgrass"
		Center
			icon_state="grass"
		Horizon
			icon_state="horizon"
		Verticle
			icon_state="verticle"
		BL
			icon_state="bl"
		BR
			icon_state="br"
		TL
			icon_state="tl"
		TR
			icon_state="tr"
		C1
			icon_state="1"
		C2
			icon_state="2"
		C3
			icon_state="3"
		C4
			icon_state="4"
		Path
			icon_state="path"

turf/Interior
	Academy
		icon='AcademyInside.dmi'
		density=1
	Weapons
		icon='WeaponInside.dmi'
		density=1
	Tea
		icon='TeaInside.dmi'
		density=1
	Flowers
		icon='FlowersInside.dmi'
		density=1
	ClothesInside
		icon='ClothesInside.dmi'
		density=1
	Scrolls
		icon='Scroll.dmi'
		density=1
	Decoration
		icon='InteriorDeco.dmi'
		Photo
			icon_state="gikki"
			density = 1
		Mask
			icon_state="oopi"
			density = 1
		Paper
			icon_state="paper"
			density = 1
		Paper2
			icon_state="p2"
			density = 1
		Unrolled_Scroll
			icon_state="unrolled"
			density = 1
		Poster1
			icon_state="po1"
			density = 1
		Poster2
			icon_state="po2"
			layer=15
			density = 1
		Mat
			icon_state="mat"
		Cushion
			icon_state="cushion"

obj/items/Police_Badge
	icon='InteriorDeco.dmi'
	icon_state="Police"

obj/Prison_Door
	icon='InteriorDeco.dmi'
	icon_state="Celldoor"
	density=1
	var/open=0
	verb/Open_or_Close()
		set src in view(usr,2)
		if(locate(/obj/items/Police_Badge,usr.contents))
			if(!open)
				open=1
				density=0
				icon_state="Celldoor2"
				view() << "[usr] opens the door"
				return
			else
				open=0
				density=1
				icon_state="Celldoor"
				view() << "[usr] closes the door"
				return

obj/Chuunin_Door
	icon='InteriorDeco.dmi'
	icon_state="Celldoor2"
	density=1
	var/open=0
	verb/Open_or_Close()
		set src in view(usr,2)
		if(!open)
			open=1
			density=0
			icon_state="Celldoor3"
			view() << "[usr] opens the door"
			return
		else
			open=0
			density=1
			icon_state="Celldoor2"
			view() << "[usr] closes the door"
			return

obj/Academy_Door
	icon='AcademyInside.dmi'
	icon_state="DoorClose"
	density=1
	opacity=1
	var/open=0
	verb/Open_or_Close()
		set src in view(usr,2)
		if(locate(/obj/items/Clothing/Leaf_Chuunin,usr.contents))
			if(!open)
				open=1
				density=0
				opacity=0
				icon_state="DoorOpen"
				view() << "[usr] opens the door"
				return
			else
				open=0
				density=1
				opacity=1
				icon_state="DoorClose"
				view() << "[usr] closes the door"
				return
obj/Academy_Door2
	icon='AcademyInside.dmi'
	icon_state="Close"
	density=1
	opacity=1
	var/open=0
	verb/Open_or_Close()
		set src in view(usr,2)
		if(locate(/obj/items/Clothing/Leaf_Chuunin,usr.contents))
			if(!open)
				open=1
				density=0
				opacity=0
				icon_state="Open"
				view() << "[usr] opens the door"
				return
			else
				open=0
				density=1
				opacity=1
				icon_state="Close"
				view() << "[usr] closes the door"
				return

obj/Decoration
	icon='InteriorDeco.dmi'
	Bed1
		icon_state="bed1"
		density = 1
	Bed2
		var/inuse=0
		icon_state="bed2"
		verb/Rest()
			set src in view(usr,2)
			if(inuse)
				return
			usr.loc=src.loc
			usr.dir=SOUTH
			src.inuse=1
			usr.bedresting=1
			usr.move=0
			usr.bedrest()
		verb/Stop_Resting()
			set src in view(usr,2)
			src.inuse=0
			usr.bedresting=0
			usr.move=1

	Bed3
		icon_state="bed3"
		density = 1
	Bed4
		var/inuse=0
		icon_state="bed4"
		verb/Rest()
			set src in view(usr,2)
			if(inuse)
				return
			usr.loc=src.loc
			usr.dir=SOUTH
			src.inuse=1
			usr.bedresting=1
			usr.move=0
			usr.bedrest()
		verb/Stop_Resting()
			set src in view(usr,2)
			src.inuse=0
			usr.bedresting=0
			usr.move=1
turf/Interior
	Hospital
		icon='HospitalInside.dmi'
		tb
			icon_state="tb"
			density = 1
		tl
			icon_state="tl"
			density = 1
		pb
			icon_state="pb"
			density = 1
		pt
			icon_state="pt"
			density = 1
		s1
			icon_state="s1"
			density = 1
		s2
			icon_state="s2"
			density = 1
		s3
			icon_state="s3"
			density = 1
		s4
			icon_state="s4"
			density = 1
		s5
			icon_state="s5"
			density = 1
		s6
			icon_state="s6"
			density = 1
		f1
			icon_state="f1"
			density = 1
		f2
			icon_state="f2"
			density = 1
		t1
			icon_state="1"
			density = 1
		t2
			icon_state="2"
			density = 1
		t3
			icon_state="3"
			density = 1
		t4
			icon_state="4"
			density = 1
		t5
			icon_state="5"
			density = 1
		t6
			icon_state="6"
			density = 1
		t13
			icon_state="13"
		t14
			icon_state="14"
		t15
			icon_state="15"
		t16
			icon_state="16"
		t17
			icon_state="17"
		t18
			icon_state="18"
		t19
			icon_state="19"
		t20
			icon_state="20"
		t21
			icon_state="21"
			density=1
		t22
			icon_state="22"
			density=1
		w1
			icon_state="w1"
			density=1
		w2
			icon_state="w2"
			density=1
		c1
			icon_state="c1"

	Desk
		icon='Desk.dmi'
		density=1
	HospitalRoom
		icon='RoomInside.dmi'
		t1
			icon_state="1"
		t2
			icon_state="2"
		t3
			icon_state="3"
		t4
			icon_state="4"
		t5
			icon_state="5"
		t6
			icon_state="6"
			density = 1
		t7
			icon_state="7"
			density = 1
		t8
			icon_state="8"
			density = 1
		t9
			icon_state="9"
			density = 1
		t10
			icon_state="10"
			density = 1
		t11
			icon_state="11"
		t12
			icon_state="12"
			density = 1
		t13
			icon_state="13"
			density = 1
		t14
			icon_state="14"
			density = 1
		t15
			icon_state="15"
			density = 1
		t16
			icon_state="16"
		t17
			icon_state="17"
		t18
			icon_state="18"
			density = 1
		t19
			icon_state="19"
			density = 1
		t20
			icon_state="20"
			density = 1
		t21
			icon_state="21"
	Ramen
		icon='RamenInside.dmi'
		tlwall
			icon_state="tlwall"
			density=1
		tbwall
			icon_state="tbwall"
			density=1
		lrwall
			icon_state="lrwall"
			density=1
		trwall
			icon_state="trwall"
			density=1
		wall1
			icon_state="wall1"
			density=1
		wall2
			icon_state="wall2"
		doorway2
			icon_state="doorway2"
			density=1
		doorway1
			icon_state="doorway1"
			density=1
		chair
			icon_state="chair"
		wallA
			icon_state="wallA"
			density=1
		wallB
			icon_state="wallB"
			density=1
		outside
			icon_state="outside"
			density=1
		bchair
			icon_state="bchair/floor"
		floor
			icon_state="floor"
		fridge1
			icon_state="fridge1"
			density=1
		fridge2
			icon_state="fridge2"
			density=1
		cabinet1
			icon_state="cabinet1"
			density=1
		cabinet2
			icon_state="cabinet2"
			density=1
		stove1
			icon_state="stove1"
			density=1
		stove2
			icon_state="stove2"
			density=1
		sink2
			icon_state="sink2"
			density=1
		sink1
			icon_state="sink1"
			density=1
		sign1
			icon_state="sign1"
			layer = MOB_LAYER+1
		sign2
			icon_state="sign2"
			layer = MOB_LAYER+1
		sign3
			icon_state="sign3"
			layer = MOB_LAYER+1
		sign4
			icon_state="sign4"
			layer = MOB_LAYER+1
		sign5
			icon_state="sign5"
			layer = MOB_LAYER+1
		pipe2
			icon_state="pipe2"
			density=1
		pipe1
			icon_state="pipe1"
			density=1
		doorside
			icon_state="doorside"
			density=1
		pipe3
			icon_state="pipe/doorside"
			density=1
		stuff1
			icon_state="stuff1"
			density=1
		stuff2
			icon_state="stuff2"
			density=1
		stuff3
			icon_state="stuff3"
			density=1
		stuff4
			icon_state="stuff4"
			density=1
		ramen
			icon_state="ramen"
			density=1
		counter
			icon_state="counter"
			density=1
		empty
			icon_state="empty"
			density=1
		stuff5
			icon_state="stuff5"
			density=1
	Shop
		icon='ShopInside.dmi'
		t1
			icon_state="1"
			density = 1
		t2
			icon_state="2"
			density = 1
		t3
			icon_state="3"
			density = 1
		t4
			icon_state="4"
			density = 1
		t5
			icon_state="5"
			density = 1
		t6
			icon_state="6"
			layer=MOB_LAYER+1
		t7
			icon_state="7"
			density = 1
		t8
			icon_state="8"
			density = 1
		t9
			icon_state="9"
			layer=MOB_LAYER+1
		t10
			icon_state="10"
			density = 1
		t11
			icon_state="11"
			density = 1
		t12
			icon_state="12"
			density = 1
		t13
			icon_state="13"
			density = 1
		t14
			icon_state="14"
			opacity=1
			density = 1
		t15
			icon_state="15"
			opacity=1
			density = 1
		t16
			icon_state="16"
			opacity=1
			density = 1
		t17
			icon_state="17"
			opacity=1
			density = 1
		t18
			icon_state="19"
			opacity=1
			density = 1
		t19
			icon_state="20"
			opacity=1
			density = 1
		t20
			icon_state="21"
			density = 1
		t21
			icon_state="22"
			density = 1

turf/Tree
	icon='Trees.dmi'
	T1
		icon_state="1"
		density=1
	T2
		icon_state="2"
		layer=MOB_LAYER+1
	T3
		icon_state="3"
		layer=MOB_LAYER+1
	T4
		icon_state="4"
		layer=MOB_LAYER+1
	T5
		icon_state="5"
		layer=MOB_LAYER+1
	T6
		icon_state="6"
		layer=MOB_LAYER+1
turf/Wood
	icon='Turf.dmi'
	icon_state="wood"
turf/Bridge
	icon='Turf.dmi'
	icon_state="Bridge"




turf/Climbing
	icon='Trees.dmi'
	Tree
		icon_state="7"
		Entered(mob/M)
			if(ismob(M)&&M.Convert)
				M.ontree=1
				M.Tree()
		Exited(mob/M)
			if(ismob(M)&&M.Convert)
				M.ontree=0

mob/proc/Tree()
	if(src.ontree&&!src.KO&&!src.waterproc)
		src.waterproc=1
		if(src.Chakra > 0)
			if(src.Control >= 50)
				src.Jutsu_Gain()
				var/random=rand(1,20)
				if(prob(75))
					usr.Exp += rand(0.018,0.037)
				else
					if(random==3)
						usr.Exp += rand(0.030,0.038)
			else
				src.Chakra -= rand(1,6)
				src.MaxChakra += (1 *0.014)
				src.MaxStamina += (1 *0.014)
				src.Jutsu_Gain()
				var/random=rand(1,18)
				if(prob(75))
					usr.Exp += rand(0.015,0.020)
				else
					if(random==3)
						usr.Exp += rand(0.024,0.035)
		else
			src.Health -= rand(1,3)
			src.Ko()
		src.waterproc=0
		spawn(30)
		src.Tree()
	else
		src.ontree=0


turf/Climbing
	icon='Trees.dmi'
	TreeBottom
		icon_state="8"
		Entered(mob/M)
			if(ismob(M))
				M.ontree=1
				M.Tree()
		Exited(mob/M)
			if(ismob(M))
				M.ontree=0
turf
	Suna
		SunaBuilding
			icon='Sand.dmi'
			density=1
		SunaAcademy
			icon='SunaAcademy.dmi'
			density=1
		c2
			icon='SunaAcademy.dmi'
			icon_state="c2"

turf
	Konoha
		Stand
			icon='Turf.dmi'
			Part1
				icon_state="b1"
				layer=MOB_LAYER+1
			Part2
				icon_state="b2"
				layer=MOB_LAYER+1
			Part3
				icon_state="b3"
				layer=MOB_LAYER+1
			Part4
				icon_state="b4"
				density=1
				layer=MOB_LAYER+1
			Part5
				icon_state="b5"
				density=1
				layer=MOB_LAYER+1
		Building1
			icon='Building1.dmi'
			density=1
		Grave
			icon='Grave.dmi'
			density=1
		Building2
			icon='Building2.dmi'
			layer=15
			density=1
		Building3
			icon='Building3.dmi'
			density=1
		Building4
			icon='Building4.dmi'
			density=1
		Building5
			icon='Building5.dmi'
			density=1
		Building6
			icon='Building6.dmi'
			density=1
		Building7
			icon='Building7.dmi'
			density=1
		Building8
			icon='Building8.dmi'
			density=1
		Academy
			icon='Academy.dmi'
			density=1
		AcademyEnt
			icon='Academy.png'
			density=1
		Hospital
			icon='Hospital.dmi'
			density=1
		Shop
			icon='Shop.dmi'
			density=1
		Ramen
			icon='Ramen.dmi'
			density=1
		Kage
			icon='hokage.png'
			density=1
		Tree
			icon='Tree.png'
			density=1
		Police
			icon='Police.png'
			density=1
		Food
			icon='Tea.png'
			density=1
		WeaponShop
			icon='WeaponShop.png'
			density=1
		Floor
			icon='Turf.dmi'
			Stone1
				icon_state="stone1"
			Stone2
				icon_state="stone2"
			Stone3
				icon_state="stone3"
	Fence
		icon='Turf.dmi'
		density=1


	Wall
		icon='Wall.dmi'
		density=1
	Gate
		icon='Gate.dmi'
		G1
			icon_state="1"
			density=1
		G2
			icon_state="2"
			layer= MOB_LAYER+1
		G3
			icon_state="3"
			layer= MOB_LAYER+1
		G4
			icon_state="4"
			layer= MOB_LAYER+1
		G5
			icon_state="5"
			density=1
		G6
			icon_state="6"
			density=1
		G7
			icon_state="7"
			density=1
		G8
			icon_state="8"
			layer= MOB_LAYER+1
		G9
			icon_state="9"
			layer= MOB_LAYER+1
		G10
			icon_state="10"
			layer= MOB_LAYER+1
		G11
			icon_state="11"
			density=1
		G12
			icon_state="12"
			density=1
		G13
			icon_state="13"
			density=1
		G14
			icon_state="14"
			density=1
		G15
			icon_state="15"
			density=1
		G16
			icon_state="16"
			layer= MOB_LAYER+1
		G17
			icon_state="17"
			density=1
		G18
			icon_state="18"
			density=1
		G19
			icon_state="19"
			density=1
		G20
			icon_state="20"
			density=1
		G21
			icon_state="21"
			density=1
		G22
			icon_state="22"
			density=1
		G23
			icon_state="23"
			density=1
		G24
			icon_state="24"
			density=1
		G25
			icon_state="25"
			density=1
		G26
			icon_state="26"
			density=1
		G27
			icon_state="27"
			density=1
		G28
			icon_state="28"
			density=1
		G29
			icon_state="29"
			density=1
		G30
			icon_state="30"
			density=1
		G31
			icon_state="31"
			density=1

	TreeClimbing
		icon='Tree.dmi'
		T1
			icon_state="1"
			layer= MOB_LAYER+1
		T2
			icon_state="2"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T3
			icon_state="3"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T4
			icon_state="4"
			layer= MOB_LAYER+1
		T5
			icon_state="5"
			layer= MOB_LAYER+1
		T6
			icon_state="6"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T7
			icon_state="7"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T8
			icon_state="8"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T9
			icon_state="9"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T10
			icon_state="10"
			layer= MOB_LAYER+1
		T11
			icon_state="11"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0

		T12
			icon_state="12"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T13
			icon_state="13"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T14
			icon_state="14"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T15
			icon_state="15"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T16
			icon_state="16"
			layer= MOB_LAYER+1
		T17
			icon_state="17"
			density=1
		T18
			icon_state="18"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T19
			icon_state="19"
			density=1
		T20
			icon_state="20"
			density=1
		T21
			icon_state="21"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T22
			icon_state="22"
			density=1
		T23
			icon_state="23"
			density=1
		T24
			icon_state="24"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T25
			icon_state="25"
			density=1
		T26
			icon_state="26"
			density=1
		T27
			icon_state="27"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T28
			icon_state="28"
			density=1
		T29
			icon_state="29"
			density=0
		T30
			icon_state="30"
			Entered(mob/M)
				if(ismob(M))
					M.ontree=1
					M.Tree()
			Exited(mob/M)
				if(ismob(M))
					M.ontree=0
		T31
			icon_state="31"
			density=0
		T32
			icon_state="32"
			density=0
		T33
			icon_state="33"
			density=0
		T34
			icon_state="34"
			density=0
turf/barricade
	icon = 'barricade.dmi'
	density=1
turf/oil
	icon = 'oil.dmi'
	icon_state = "oil"
turf/oilfall
	icon = 'oil.dmi'
	icon_state = "ofall"
turf/toadstatue
	icon = 'ToadStat.dmi'
	density=1
turf/flagpole1
	icon='flag.dmi'
	icon_state="1"
	density=1
turf/flagpole2
	icon='flag.dmi'
	icon_state="2"
turf/flagleaf
	icon='flag.dmi'
	icon_state="Leaf"
turf/flagsuna
	icon='flag.dmi'
	icon_state="Sand"
turf/flagmist
	icon='flag.dmi'
	icon_state="Mist"

turf/kagedesk

	kdesk1
		icon='kagedesk.dmi'
		icon_state="1"
	kdesk2
		icon='kagedesk.dmi'
		icon_state="2"
	kdesk3
		icon='kagedesk.dmi'
		icon_state="3"
	kdesk4
		icon='kagedesk.dmi'
		icon_state="4"
	kdesk5
		icon='kagedesk.dmi'
		icon_state="5"
	kdesk6
		icon='kagedesk.dmi'
		icon_state="6"
	kdesk7
		icon='kagedesk.dmi'
		icon_state="7"
	kdesk8
		icon='kagedesk.dmi'
		icon_state="8"
	kdesk9
		icon='kagedesk.dmi'
		icon_state="9"
	kdesk10
		icon='kagedesk.dmi'
		icon_state="10"
	kdesk11
		icon='kagedesk.dmi'
		icon_state="11"
	kdesk12
		icon='kagedesk.dmi'
		icon_state="12"



	density=1
turf/house3
	icon='4.png'
	density=1
turf/tree
	icon='tree1.dmi'
	density=1

turf/Shukaku
	Sanbi1
		icon='Shukaku.dmi'
		icon_state="1"
	Sanbi2
		icon='Shukaku.dmi'
		icon_state="2"
	Sanbi3
		icon='Shukaku.dmi'
		icon_state="3"
	Sanbi4
		icon='Shukaku.dmi'
		icon_state="4"
	Sanbi5
		icon='Shukaku.dmi'
		icon_state="5"
	Sanbi6
		icon='Shukaku.dmi'
		icon_state="6"
	Sanbi7
		icon='Shukaku.dmi'
		icon_state="7"
	Sanbi8
		icon='Shukaku.dmi'
		icon_state="8"
	Sanbi9
		icon='Shukaku.dmi'
		icon_state="9"


turf/Sanbi

	Sanbi1
		icon='Sanbi.dmi'
		icon_state="1"
	Sanbi2
		icon='Sanbi.dmi'
		icon_state="2"
	Sanbi3
		icon='Sanbi.dmi'
		icon_state="3"
	Sanbi4
		icon='Sanbi.dmi'
		icon_state="4"
	Sanbi5
		icon='Sanbi.dmi'
		icon_state="5"
	Sanbi6
		icon='Sanbi.dmi'
		icon_state="6"
	Sanbi7
		icon='Sanbi.dmi'
		icon_state="7"
	Sanbi8
		icon='Sanbi.dmi'
		icon_state="8"
	Sanbi9
		icon='Sanbi.dmi'
		icon_state="9"


turf/sign
	icon = 'turfx.dmi'
	icon_state = "sign"
	Click()
		usr<<"<font color=red>Sign Reads:</font>The shop is down for repairmet."

turf/plant
	icon = 'turfx.dmi'
	icon_state = "plant"

turf/garbadge
	icon = 'turfx.dmi'
	icon_state = "garb"
	Click()
		usr<< "You dig through the garbadge and find one yen.."
		usr.Yen += 1

turf/bullentinboard
	icon = 'turfx.dmi'
	icon_state = "bulletinboard"
	Click()
		usr<<browse("Academy Classes are to be held here")

turf/blueprint
	icon = 'turfx.dmi'
	icon_state = "blueprints01"
	Click()
		usr<<browse("Nothing to see here")

turf/flowers
	icon= 'turfx.dmi'
	icon_state = "flowers"

turf/grain2
	icon= 'turfx.dmi'
	icon_state = "grain2"

turf/lamp1
	icon= 'turfx.dmi'
	icon_state = "lamp1"

turf/lamp
	icon= 'turfx.dmi'
	icon_state = "lamp"

turf/Tsucross
	icon= 'Mangekyou.dmi'
	icon_state = "Tsukiyomi"
turf/Tsubase
	icon= 'Mangekyou.dmi'
	icon_state = "Tsukiyomi Base"
turf/Tsuturf
	icon= 'Mangekyou.dmi'
	icon_state = "Tsukiyomi Turf"

turf/barber
	icon= 'turfx.dmi'
	icon_state = "barber"

turf/bruteray
	icon='turfx.dmi'
	icon_state = "bruteray"
	Click()
		var/random=rand(1,5)
		if(random==1)
			usr<< "You have tried to use the bruteray but it has shocked you."
			usr.Health -=2
		if(random==2)
			usr<< "You are getting the hang of it!"
			usr.ChakraGain+=1
		if(random==3)
			usr<< "You completed the bruteray operation"
			usr.Yen +=12
		if(random==4)
			usr<< "You have mastered the Bruteray operation"
			usr.ChakraGain+=10
		if(random==5)
			usr<< "You have become fluent with bruteray operations"
