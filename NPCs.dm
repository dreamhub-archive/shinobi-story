mob/NPC
	Shopkeeper
		icon='NPCs.dmi'
		icon_state="Shop"
		attackable=0
		verb/Talk()
			set src in view(2)
			switch(input("What can i help you with?") in list ("Clothes","Scrolls","Nothing"))
				if("Clothes")
					switch(input("What would you like to buy?") in list ("Weights","Shorts","Belt","Boots","Cloak","Coat","Robe","Facemask","Female Coat","Gloves","Long Sleeved Shirt","Pants","Scarf","Shirt","Shoes","Vest","Cigarette","Cancel"))
						if("Cloak")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Cloak
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Weights")
							if(usr.Yen>=250)
								usr.Yen-=250
								var/obj/A = new/obj/items/Weapon/Weights
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
							else
								usr << "Weight's cost 250 Yen!"
						if("Robe")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Robe
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Facemask")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Facemask
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Long Sleeved Shirt")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Long_Sleeved_Shirt
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Gloves")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Gloves
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Vest")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Vest
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Belt")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Belt
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Coat")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Coat
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Female Coat")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Female_Coat
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Pants")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Pants
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Scarf")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Scarf
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Shirt")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Shirt
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Shoes")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Shoes
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Shorts")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Shorts
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Boots")
							if(usr.Yen>=10)
								usr.Yen-=10
								var/obj/A = new/obj/items/Clothing/Boots
								var/red = input("How much red do you want to put into your clothes?") as num
								var/green = input("How much green do you want to put into your clothes?") as num
								var/blue = input("How much blue do you want to put into your clothes?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
				if("Scrolls")
					switch(input("What would you like to buy?") in list ("Empty Scroll","Weapon Scroll","Cancel"))
						if("Empty Scroll")
							if(usr.Yen>=50)
								usr.Yen-=50
								var/obj/A = new/obj/items/Scrolls/Scroll
								var/red = input("How much red do you want to put into your Scroll?") as num
								var/green = input("How much green do you want to put into your Scroll?") as num
								var/blue = input("How much blue do you want to put into your Scroll?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
						if("Weapon Scroll")
							if(usr.Yen>=200)
								usr.Yen-=200
								var/obj/A = new/obj/items/Scrolls/Weapon_Scroll
								var/red = input("How much red do you want to put into your Scroll?") as num
								var/green = input("How much green do you want to put into your Scroll?") as num
								var/blue = input("How much blue do you want to put into your Scroll?") as num
								A.icon += rgb(red,green,blue)
								usr.contents+=A
	Weapon_Supplier
		icon='NPCs.dmi'
		icon_state="Weapon"
		attackable=0
		verb/Talk()
			set src in view(2)
			switch(input("What would you like to buy?") in list ("Tanto","Kunai","Senbon","Shuriken","Explosive Tag","Windmill",/*"Training Log",*/"Cancel"))
				if("Tanto")
					if(usr.Yen>=300)
						usr.Yen-=300
						var/obj/A = new/obj/items/Weapon/Tanto
						usr.contents+=A
					else
						usr << "Tanto's cost 300 Yen!"
				if("Kunai")
					if(usr.Yen>=15)
						usr.Yen-=15
						var/obj/A = new/obj/items/Weapon/Kunai
						usr.contents+=A
					else
						usr << "Kunai's cost 15 Yen!"
				if("Explosive Tag")
					if(usr.Yen>=50)
						usr.Yen-=50
						var/obj/A = new/obj/items/Weapon/Explosive_Tag
						usr.contents+=A
					else
						usr << "Explosive Tag's cost 50 Yen!"
				if("Training Log")
					if(usr.Yen>=75)
						usr.Yen-=75
						var/obj/A = new/obj/items/Weapon/Log
						usr.contents+=A
					else
						usr << "Log's cost 75 Yen!"
				if("Senbon")
					if(usr.Yen>=5)
						usr.Yen-=5
						var/obj/A = new/obj/items/Weapon/Senbon
						var/amount = input("How many would you like to purchase?\n(An extra 5 yen is required per Senbon)") as num
						amount = amount*5
						if(amount<=usr.Yen)
							usr.Yen -= amount
							amount = amount/5
							A:senbon = amount
						usr.contents+=A
						A.suffix = "You current have [A:senbon] in this stack"
				if("Shuriken")
					if(usr.Yen>=10)
						usr.Yen-=10
						var/obj/A = new/obj/items/Weapon/Shuriken
						var/amount = input("How many would you like to purchase?\n(An extra 5 yen is required per Shuriken)") as num
						amount = amount*5
						if(amount<=usr.Yen)
							usr.Yen -= amount
							amount = amount/5
							A:shuriken = amount
						usr.contents+=A
						A.suffix = "You current have [A:shuriken] in this stack"
				if("Windmill")
					if(usr.Yen>=150)
						usr.Yen-=150
						var/obj/A = new/obj/items/Weapon/Windmill
						usr.contents+=A
					else
						usr << "Windmill's cost 150 Yen!"

	Flower_Seller
		icon='NPCs.dmi'
		icon_state="Flower"
		attackable=0

	Ramen_Chef
		icon='NPCs.dmi'
		icon_state="Ramen"
		attackable=0
		verb/Talk()
			set src in view(2)
			switch(input("What would you like to buy?") in list ("Ramen","Vegetable Ramen","Miso Ramen","Cancel"))
				if("Ramen")
					if(usr.Yen>=10)
						usr.Yen-=10
						var/obj/A = new/obj/items/Food/Ramen
						usr.contents+=A
					else
						usr << "Ramen's cost 10 Yen!"
				if("Vegetable Ramen")
					if(usr.Yen>=15)
						usr.Yen-=15
						var/obj/A = new/obj/items/Food/Vegetable_Ramen
						usr.contents+=A
					else
						usr << "Vegetable Ramen's cost 15 Yen!"
				if("Miso Ramen")
					if(usr.Yen>=30)
						usr.Yen-=30
						var/obj/A = new/obj/items/Food/Miso_Ramen
						usr.contents+=A
					else
						usr << "Miso Ramen's cost 30 Yen!"


	Tea_Shop_Owner
		icon='NPCs.dmi'
		icon_state="Tea"
		attackable=0

	Barber
		icon='turfx.dmi'
		icon_state="barber"
		attackable=0
		verb/Talk()
			set src in view(2)
			usr.Hair()
