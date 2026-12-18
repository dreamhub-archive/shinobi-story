obj/items/Food
	Ramen
		icon='Ramen1.dmi'
		icon_state=""
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.3,1.5)
				icon_state="Empty"
				sleep(20)
				del(src)


	Vegetable_Ramen
		icon='Ramen1.dmi'
		icon_state="1"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.4,2)
				icon_state="Empty"
				sleep(20)
				del(src)
	Miso_Ramen
		icon='Ramen1.dmi'
		icon_state="2"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.5,2.7)
				icon_state="Empty"
				sleep(20)
				del(src)

	Big_Fish
		icon='Fish.dmi'
		icon_state="26"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.7,4.7)
				icon_state="Done"
				sleep(20)
				del(src)

	Med_Fish
		icon='Fish.dmi'
		icon_state="65"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.5,3.4)
				icon_state="Done"
				sleep(20)
				del(src)

	Small_Fish
		icon='Fish.dmi'
		icon_state="54"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.2,1.7)
				icon_state="Done1"
				sleep(20)
				del(src)
	Carrot_Seeds
		icon='Farm.dmi'
		icon_state="seeds"
	Turnip_Seeds
		icon='Farm.dmi'
		icon_state="Tuseeds"
	Cabbage_Seeds
		icon='Farm.dmi'
		icon_state="Cseeds"
	Tomato_Seeds
		icon='Farm.dmi'
		icon_state="Tseeds"
		/*verb
			Plant()
				if(var/obj/items/Food/Carrot_Seeds in usr.contents)
					set src in oview(0)
					var/obj/items/Food/Carrot_Seeds/S = new/obj/items/Food/Carrot_Seeds(usr.loc)
					sleep(100)//time until it is fully grown!
					del(S)
					new/obj/items/Food/Carrot(src.loc)*/




	Carrot
		icon='Farm.dmi'
		icon_state="carrot2"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.15,0.7)
				sleep(20)
				del(src)
				if(prob(70))
					usr.contents += new/obj/items/Food/Carrot_Seeds
				if(prob(30))
					usr.contents += new/obj/items/Food/Carrot_Seeds
					usr.contents += new/obj/items/Food/Carrot_Seeds
					usr.contents += new/obj/items/Food/Carrot_Seeds

	Turnip
		icon='Farm.dmi'
		icon_state="turnip2"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.15,0.7)
				sleep(20)
				del(src)
				if(prob(60))
					usr.contents += new/obj/items/Food/Turnip_Seeds
				if(prob(25))
					usr.contents += new/obj/items/Food/Turnip_Seeds
					usr.contents += new/obj/items/Food/Turnip_Seeds

	Cabbage
		icon='Farm.dmi'
		icon_state="cabbage2"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.15,0.7)
				sleep(20)
				del(src)
				if(prob(60))
					usr.contents += new/obj/items/Food/Cabbage_Seeds
				if(prob(25))
					usr.contents += new/obj/items/Food/Cabbage_Seeds
					usr.contents += new/obj/items/Food/Cabbage_Seeds
	Tomato
		icon='Farm.dmi'
		icon_state="tomato2"
		Click()
			if(src in usr.contents)
				if(usr.Hunger<1)
					return
				usr.Hunger -=rand(0.15,0.7)
				sleep(20)
				del(src)
				if(prob(60))
					usr.contents += new/obj/items/Food/Tomato_Seeds

obj/Farmer


obj
	Soil
		icon = 'Dirt.dmi'
		verb
			Plant()
				switch(input("What would you like to Plant?") in list ("Carrots","Turnips","Cabbages","Tomatos","Cancel"))
					if("Carrots")
						if(locate(/obj/items/Food/Carrot_Seeds,usr.contents))
							set src in oview(0)
							for(var/obj/items/Food/Carrot_Seeds/B in usr.contents)
								del(B)
							var/obj/items/Food/Carrot_Seeds/S = new/obj/items/Food/Carrot_Seeds(usr.loc)
							sleep(rand(800,1200))//time until it is fully grown!
							del(S)
							new/obj/items/Food/Carrot(src.loc)

					if("Turnips")
						if(locate(/obj/items/Food/Turnip_Seeds,usr.contents))
							set src in oview(0)
							for(var/obj/items/Food/Turnip_Seeds/B in usr.contents)
								del(B)
							var/obj/items/Food/Turnip_Seeds/S = new/obj/items/Food/Turnip_Seeds(usr.loc)
							sleep(rand(800,1000))//time until it is fully grown!
							del(S)
							new/obj/items/Food/Turnip(src.loc)

					if("Tomatos")
						if(locate(/obj/items/Food/Tomato_Seeds,usr.contents))
							set src in oview(0)
							for(var/obj/items/Food/Tomato_Seeds/B in usr.contents)
								del(B)
							var/obj/items/Food/Tomato_Seeds/S = new/obj/items/Food/Tomato_Seeds(usr.loc)
							sleep(rand(800,1000))//time until it is fully grown!
							del(S)
							new/obj/items/Food/Tomato(src.loc)

					if("Cabbages")
						if(locate(/obj/items/Food/Cabbage_Seeds,usr.contents))
							set src in oview(0)
							for(var/obj/items/Food/Cabbage_Seeds/B in usr.contents)
								del(B)
							var/obj/items/Food/Cabbage_Seeds/S = new/obj/items/Food/Cabbage_Seeds(usr.loc)
							sleep(rand(800,1000))//time until it is fully grown!
							del(S)
							new/obj/items/Food/Cabbage(src.loc)


