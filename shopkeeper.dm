mob/Shop_Keeper
	icon = 'player.dmi'
	icon_state="shopkeeper"
	item="Potion"
	NPC = 1
	summonable=0
	verb
		Shop()
			set src in oview(1)
			switch(input("Shop Keeper: How may I help you?","You have [usr.gold] gold")in list("Buy","Cancel"))
				if("Buy")
					switch(input("Shop Keeper: What can I interest you in?","You have [usr.gold] gold")in list("Weapons","Armor","Head Gear","Hand Wear","Foot Wear","Accessories","Shields","Cancel"))
						if("Weapons")
							switch(input("Shop Keeper: What would you like to buy?","You have [usr.gold] gold")in list("Soul Eater 	  20000g","Saber 	  8000g","Claymore 	  4000g","Dark Sword 	  2000g","Dual Swords 	  1000g","Ice Blade 	  500g","Scythe 	  300g","Sword 	  200g","Dagger 	  100g","Cancel"))
								if("Soul Eater 	  20000g")
									if(usr.gold>=20000)
										new/obj/Soul_Eater(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=20000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Saber 	  8000g")
									if(usr.gold>=8000)
										new/obj/Saber(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=8000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Claymore 	  4000g")
									if(usr.gold>=4000)
										new/obj/Claymore(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=4000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Dark Sword 	  2000g")
									if(usr.gold>=2000)
										new/obj/Dark_Sword(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=2000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Dual Swords 	  1000g")
									if(usr.gold>=1000)
										new/obj/Dual_Swords(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=1000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Sword 	  200g")
									if(usr.gold>=200)
										new/obj/Sword(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=200
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Ice Blade 	  500g")
									if(usr.gold>=500)
										new/obj/Ice_Blade(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=500
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Scythe 	  300g")
									if(usr.gold>=300)
										new/obj/Scythe(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=300
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Dagger 	  100g")
									if(usr.gold>=100)
										new/obj/Dagger(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=100
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
						if("Accessories")
							switch(input("Shop Keeper: What would you like to buy?","You have [usr.gold] gold")in list("Cape 	 50g","Cancel"))
								if("Cape 	 50g")
									if(usr.gold>=50)
										new/obj/Cape(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=50
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
						if("Armor")
							switch(input("Shop Keeper: What would you like to buy?","You have [usr.gold] gold")in list("Mail 	 100g","Armor 	 200g","Cloth Mail 	 400g","Cloth Armor 	 800g","Leather Mail 	 1600g","Leather Armor 	 3200g","Iron Mail 	 6400g","Iron Armor 	 12800g","Steel Mail 	 25000g","Steel Armor 	 50000g","Titanium Mail 	 100000g","Titanium Armor 	 200000g","Cancel"))
								if("Mail 	 100g")
									if(usr.gold>=100)
										new/obj/Mail(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=100
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Armor 	 200g")
									if(usr.gold>=200)
										new/obj/Armor(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=200
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Cloth Mail 	 400g")
									if(usr.gold>=400)
										new/obj/Cloth_Mail(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=400
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Cloth Armor 	 800g")
									if(usr.gold>=800)
										new/obj/Cloth_Armor(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=800
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Leather Mail 	 1600g")
									if(usr.gold>=1600)
										new/obj/Leather_Mail(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=1600
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Leather Armor 	 3200g")
									if(usr.gold>=3200)
										new/obj/Leather_Armor(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=3200
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Iron Mail 	 6400g")
									if(usr.gold>=6400)
										new/obj/Iron_Mail(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=6400
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Iron Armor 	 12800g")
									if(usr.gold>=12800)
										new/obj/Iron_Armor(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=12800
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Steel Mail 	 25000g")
									if(usr.gold>=25000)
										new/obj/Steel_Mail(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=25000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Steel Armor 	 50000g")
									if(usr.gold>=50000)
										new/obj/Steel_Armor(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=50000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Titanium Mail 	 100000g")
									if(usr.gold>=100000)
										new/obj/Titanium_Mail(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=100000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Titanium Armor 	 200000g")
									if(usr.gold>=200000)
										new/obj/Titanium_Armor(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=200000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
						if("Hand Wear")
							switch(input("Shop Keeper: What would you like to buy?","You have [usr.gold] gold")in list("Gloves 	 50g","Gauntlets 	 100g","Cloth Gloves 	 200g","Cloth Gauntlets 	 400g","Leather Gloves 	 800g","Leather Gauntlets 	 1600g","Iron Gloves 	 3200g","Iron Gauntlets 	 6400g","Steel Gloves 	 12800g","Steel Gauntlets 	 25000g","Titanium Gloves 	 50000g","Titanium Gauntlets 	 100000g","Cancel"))
								if("Gloves 	 50g")
									if(usr.gold>=50)
										new/obj/Gloves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=50
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Gauntlets 	 100g")
									if(usr.gold>=100)
										new/obj/Gauntlets(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=100
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Cloth Gloves 	 200g")
									if(usr.gold>=200)
										new/obj/Cloth_Gloves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=200
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Cloth Gauntlets 	 400g")
									if(usr.gold>=400)
										new/obj/Cloth_Gauntlets(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=400
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Leather Gloves 	 800g")
									if(usr.gold>=800)
										new/obj/Leather_Gloves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=800
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Leather Gauntlets 	 1600g")
									if(usr.gold>=1600)
										new/obj/Leather_Gauntlets(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=1600
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Iron Gloves 	 3200g")
									if(usr.gold>=3200)
										new/obj/Iron_Gloves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=3200
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Iron Gauntlets 	 6400g")
									if(usr.gold>=6400)
										new/obj/Iron_Gauntlets(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=6400
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Steel Gloves 	 12800g")
									if(usr.gold>=12800)
										new/obj/Steel_Gloves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=12800
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Steel Gauntlets 	 25000g")
									if(usr.gold>=25000)
										new/obj/Steel_Gauntlets(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=25000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Titanium Gloves 	 50000g")
									if(usr.gold>=50000)
										new/obj/Titanium_Gloves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=50000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Titanium Gauntlets 	 100000g")
									if(usr.gold>=100000)
										new/obj/Titanium_Gauntlets(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=100000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
						if("Foot Wear")
							switch(input("Shop Keeper: What would you like to buy?","You have [usr.gold] gold")in list("Boots 	 50g","Greaves 	 100g","Cloth Boots 	 200g","Cloth Greaves 	 400g","Leather Boots 	 800g","Leather Greaves 	 1600g","Iron Boots 	 3200g","Iron Greaves 	 6400g","Steel Boots 	 12800g","Steel Greaves 	 25000g","Titanium Boots 	 50000g","Titanium Greaves 	 100000g","Cancel"))
								if("Boots 	 50g")
									if(usr.gold>=50)
										new/obj/Boots(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=50
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Greaves 	 100g")
									if(usr.gold>=100)
										new/obj/Greaves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=100
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Cloth Boots 	 200g")
									if(usr.gold>=200)
										new/obj/Cloth_Boots(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=200
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Cloth Greaves 	 400g")
									if(usr.gold>=400)
										new/obj/Cloth_Greaves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=400
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Leather Boots 	 800g")
									if(usr.gold>=800)
										new/obj/Leather_Boots(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=800
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Leather Greaves 	 1600g")
									if(usr.gold>=1600)
										new/obj/Leather_Greaves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=1600
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Iron Boots 	 3200g")
									if(usr.gold>=3200)
										new/obj/Iron_Boots(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=3200
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Iron Greaves 	 6400g")
									if(usr.gold>=6400)
										new/obj/Iron_Greaves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=6400
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Steel Boots 	 12800g")
									if(usr.gold>=12800)
										new/obj/Steel_Boots(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=12800
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Steel Greaves 	 25000g")
									if(usr.gold>=25000)
										new/obj/Steel_Greaves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=25000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Titanium Boots 	 50000g")
									if(usr.gold>=50000)
										new/obj/Titanium_Boots(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=50000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Titanium Greaves 	 100000g")
									if(usr.gold>=100000)
										new/obj/Titanium_Greaves(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=100000
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
						if("Head Gear")
							switch(input("Shop Keeper: What would you like to buy?","You have [usr.gold] gold")in list("Helmet 	 50g","Cloth Helmet 	 100g","Leather Helmet 	 200g","Iron Helmet 	 400g","Iron Helm 	 800g","Steel Helmet 	 1600g","Steel Helm 	 3200g","Titanium Helmet 	 6400g","Titanium Helm 	 12800g","Cancel"))
								if("Helmet 	 50g")
									if(usr.gold>=50)
										new/obj/Helmet(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=50
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Cloth Helmet 	 100g")
									if(usr.gold>=100)
										new/obj/Cloth_Helmet(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=100
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Leather Helmet 	 200g")
									if(usr.gold>=200)
										new/obj/Leather_Helmet(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=200
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Iron Helmet 	 400g")
									if(usr.gold>=400)
										new/obj/Iron_Helmet(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=400
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Iron Helm 	 800g")
									if(usr.gold>=800)
										new/obj/Iron_Helm(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=800
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Steel Helmet 	 1600g")
									if(usr.gold>=1600)
										new/obj/Steel_Helmet(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=1600
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Steel Helm 	 3200g")
									if(usr.gold>=3200)
										new/obj/Steel_Helm(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=3200
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Titanium Helmet 	 6400g")
									if(usr.gold>=6400)
										new/obj/Titanium_Helmet(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=6400
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
								if("Titanium Helm 	 12800g")
									if(usr.gold>=12800)
										new/obj/Titanium_Helm(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=12800
										return
									else
										usr<<"Shop Keeper says: You don't have enough gold for that."
										return
						if("Shields")
							switch(input("Shop Keeper: What would you like to buy?","You have [usr.gold] gold")in list("Shield 	 200g","Padded Shield 	 400g","Cloth Shield 	 800g","Padded Cloth Shield 	 1600g","Leather Shield 	 3200g","Padded Leather Shield 	 6400g","Iron Shield 	 12800g","Reinforced Iron Shield 	 25000g","Steel Shield 	 50000g","Reinforced Steel Shield 	 100000g","Titanium Shield 	 200000g","Reinforced Titanium Shield 	 400000g","Cancel"))
								if("Shield 	 200g")
									if(usr.gold>=200)
										new/obj/Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=200
										return
								if("Padded Shield 	 400g")
									if(usr.gold>=400)
										new/obj/Padded_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=400
										return
								if("Cloth Shield 	 800g")
									if(usr.gold>=800)
										new/obj/Cloth_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=800
										return
								if("Padded Cloth Shield 	 1600g")
									if(usr.gold>=1600)
										new/obj/Padded_Cloth_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=1600
										return
								if("Leather Shield 	 3200g")
									if(usr.gold>=3200)
										new/obj/Leather_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=3200
										return
								if("Padded Leather Shield 	 6400g")
									if(usr.gold>=6400)
										new/obj/Padded_Leather_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=6400
										return
								if("Iron Shield 	 12800g")
									if(usr.gold>=12800)
										new/obj/Iron_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=12800
										return
								if("Reinforced Iron Shield 	 25000g")
									if(usr.gold>=25000)
										new/obj/Reinforced_Iron_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=25000
										return
								if("Steel Shield 	 50000g")
									if(usr.gold>=50000)
										new/obj/Steel_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=50000
										return
								if("Reinforced Steel Shield 	 100000g")
									if(usr.gold>=100000)
										new/obj/Reinforced_Steel_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=100000
										return
								if("Titanium Shield 	 200000g")
									if(usr.gold>=200000)
										new/obj/Titanium_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=200000
										return
								if("Reinforced Titanium Shield 	 400000g")
									if(usr.gold>=400000)
										new/obj/Reinforced_Titanium_Shield(usr)
										usr << "Shop Keeper says: Thanks for buyin."
										usr.gold-=400000
										return

		Sell(obj/O in usr.contents)
			set src in oview(1)
			switch(alert("Sell [O] for [O.value] gold?","Sell Item","Yes","No"))
				if("Yes")
					if(O.value==0)
						usr<<"You cant sell that"
						return
					if(usr.helmet==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.cape==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.armor==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.gloves==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.boots==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.shield==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.weapon==O)
						usr<<"You cant sell items while theyre equiped"
						return
					else
						usr<<"You sell your [O] for [O.value] gold"
						usr.gold+=O.value
						del O
				if("No")
					usr<<"You decide not to sell your [O]"


mob/Item_Seller
	icon = 'player.dmi'
	icon_state="shopkeeper"
	NPC = 1
	item="Potion"
	summonable=0
	verb
		Shop()
			set src in oview(2)
			switch(input("Item Seller: How may I help you?","You have [usr.gold] gold")in list("Buy","Cancel"))
				if("Buy")
					switch(input("Item Seller: What would you like to buy?","You have [usr.gold] gold")in list("Potion 	  100g","Ether 	  100g","Remedy 	  100g","Cancel"))
						if("Potion 	  100g")
							if(usr.gold>=100)
								new/obj/Potion(usr)
								usr << "Item Seller says: Thanks for buying."
								usr.gold-=100
								return
							else
								usr<<"Item Seller says: You don't have enough gold for that."
								return
						if("Ether 	  100g")
							if(usr.gold>=100)
								new/obj/Ether(usr)
								usr << "Item Seller says: Thanks for buying."
								usr.gold-=100
								return
							else
								usr<<"Item Seller says: You don't have enough gold for that."
								return
						if("Remedy 	  100g")
							if(usr.gold>=100)
								new/obj/Remedy(usr)
								usr << "Item Seller says: Thanks for buying."
								usr.gold-=100
								return
							else
								usr<<"Item Seller says: You don't have enough gold for that."
								return
						if("Frog Legs 	  100g")
							if(usr.gold>=100)
								new/obj/Frog_Legs(usr)
								usr << "Item Seller says: Thanks for buying."
								usr.gold-=100
								return
							else
								usr<<"Item Seller says: You don't have enough gold for that."
								return

		Sell(obj/O in usr.contents)
			set src in oview(2)
			switch(alert("Sell [O] for [O.value] gold?","Sell Item","Yes","No"))
				if("Yes")
					if(O.value==0)
						usr<<"You cant sell that"
						return
					if(usr.helmet==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.cape==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.armor==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.gloves==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.boots==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.shield==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.weapon==O)
						usr<<"You cant sell items while theyre equiped"
						return
					else
						usr<<"You sell your [O] for [O.value] gold"
						usr.gold+=O.value
						del O
				if("No")
					usr<<"You decide not to sell your [O]"

mob/Trainer
	icon = 'monsters.dmi'
	icon_state="lizardman"
	NPC = 1
	item="Potion"
	summonable=0
	verb
		Train()
			set src in oview(2)
			switch(input("Trainer: I can increase your stats... for a price that is?","You have [usr.gold] gold")in list("Train","Cancel"))
				if("Train")
					switch(input("Trainer: Ill increase any stat by 1 for 10,000 gold","You have [usr.gold] gold")in list("HP","MP","Strength","Defense","Magic","Speed","Cancel"))
						if("HP")
							if(usr.gold>=10000)
								usr << "Trainer says: Heh heh heh."
								usr<<"Your max HP increased by 1"
								usr.MHP+=1
								usr.gold-=10000
								return
							else
								usr<<"Trainer says: Hmph! Im not teaching you anything unless you got the gold!"
								return
						if("MP")
							if(usr.gold>=10000)
								usr << "Trainer says: Heh heh heh."
								usr<<"Your max MP increased by 1"
								usr.MMP+=1
								usr.gold-=10000
								return
							else
								usr<<"Trainer says: Hmph! Im not teaching you anything unless you got the gold!"
								return
						if("Strength")
							if(usr.gold>=10000)
								usr << "Trainer says: Heh heh heh."
								usr<<"Your Strength increased by 1"
								usr.Str+=1
								usr.gold-=10000
								return
							else
								usr<<"Trainer says: Hmph! Im not teaching you anything unless you got the gold!"
								return
						if("Defense")
							if(usr.gold>=10000)
								usr << "Trainer says: Heh heh heh."
								usr<<"Your Defense increased by 1"
								usr.Def+=1
								usr.gold-=10000
								return
							else
								usr<<"Trainer says: Hmph! Im not teaching you anything unless you got the gold!"
								return
						if("Speed")
							if(usr.gold>=10000)
								usr << "Trainer says: Heh heh heh."
								usr<<"Your Speed increased by 1"
								usr.Speed+=1
								usr.gold-=10000
								return
							else
								usr<<"Trainer says: Hmph! Im not teaching you anything unless you got the gold!"
								return
						if("Magic")
							if(usr.gold>=10000)
								usr << "Trainer says: Heh heh heh."
								usr<<"Your Magic increased by 1"
								usr.Magic+=1
								usr.gold-=10000
								return
							else
								usr<<"Trainer says: Hmph! Im not teaching you anything unless you got the gold!"
								return
mob/Shop_Keeper1
	icon='player.dmi'
	icon_state="shopkeeper"
	verb
		Buy(var/obj/O in PS1stock)
			set src in oview(2)
			switch(alert("Buy [O] for [O.value] gold?","Buy Item","Yes","No"))
				if("Yes")
					if(usr.gold>=O.value)
						PS1stock.Remove(O)
						usr.contents.Add(O)
						usr.gold-=O.value
						PS1cash+=O.value
						O.value/=2
						usr<<"You bought the [O]"
						return
					else
						usr<<"You dont have enough gold!"
				if("No")
					return
	verb
		Stock(obj/O in usr.contents)
			set src in oview(2)
			if(PS1==usr.name)
				if(O.value==0)
					usr<<"You cant put that in your store!"
					return
				if(usr.weapon==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.armor==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.shield==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.helmet==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.gloves==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.boots==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.cape==O)
					usr<<"You cant put equiped items in your store"
					return
				else
					O.value=input("Sell the [O] for how much?","Selling Price") as num
					usr<<"Added the [O] to your stores stock, Selling for [O.value] gold"
					PS1stock.Add(O)
					usr.contents.Remove(O)
					return
			else
				usr<<"Only the owner can add stock to this store"
		Unstock(var/obj/O in PS1stock)
			set src in oview(2)
			if(PS1==usr.name)
				switch(alert("Remove [O] from your store?","Take Item","Yes","No"))
					if("Yes")
						O.value=1
						usr.contents.Add(O)
						PS1stock.Remove(O)
						usr<<"You have taken the [O] from your shop"
						return
					if("No")
						return
			else
				usr<<"Only the owner can remove stock from this store"
				return
		Manage()
			set src in oview(2)
			if(PS1==usr.name)
				switch(input("What are you going to do?","Store Management") in list ("Manage Gold","Cancel"))
					if("Manage Gold")
						switch(input("You have [PS1cash] gold in your shop","Manage Gold")in list("Withdraw","Deposit","Balance"))
							if("Withdraw")
								var/out=input("Withdraw how much?","You have [PS1cash] gold in your shop")as num
								if(out>PS1cash)
									usr<<"There isnt that much gold in your store"
									return
								else
									usr<<"You withdraw [PS1cash] gold from your store"
									usr.gold+=out
									PS1cash-=out
									usr<<"You have [PS1cash] gold left in your shop"
			else
				usr<<"Only the owner can manage the store"

mob/Shop_Keeper2
	icon='player.dmi'
	icon_state="shopkeeper"
	verb
		Buy(var/obj/O in PS2stock)
			set src in oview(2)
			switch(alert("Buy [O] for [O.value] gold?","Buy Item","Yes","No"))
				if("Yes")
					if(usr.gold>=O.value)
						PS2stock.Remove(O)
						usr.contents.Add(O)
						usr.gold-=O.value
						PS2cash+=O.value
						O.value/=2
						usr<<"You bought the [O]"
						return
					else
						usr<<"You dont have enough gold!"
				if("No")
					return
	verb
		Stock(obj/O in usr.contents)
			set src in oview(2)
			if(PS2==usr.name)
				if(O.value==0)
					usr<<"You cant put that in your store!"
					return
				if(usr.weapon==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.armor==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.shield==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.helmet==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.gloves==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.boots==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.cape==O)
					usr<<"You cant put equiped items in your store"
					return
				else
					O.value=input("Sell the [O] for how much?","Selling Price") as num
					usr<<"Added the [O] to your stores stock, Selling for [O.value] gold"
					PS2stock.Add(O)
					usr.contents.Remove(O)
					return
			else
				usr<<"Only the owner can add stock to this store"
		Unstock(var/obj/O in PS2stock)
			set src in oview(2)
			if(PS2==usr.name)
				switch(alert("Remove [O] from your store?","Take Item","Yes","No"))
					if("Yes")
						O.value=1
						usr.contents.Add(O)
						PS2stock.Remove(O)
						usr<<"You have taken the [O] from your shop"
						return
					if("No")
						return
			else
				usr<<"Only the owner can remove stock from this store"
				return
		Manage()
			set src in oview(2)
			if(PS2==usr.name)
				switch(input("What are you going to do?","Store Management") in list ("Manage Gold","Cancel"))
					if("Manage Gold")
						switch(input("You have [PS2cash] gold in your shop","Manage Gold")in list("Withdraw","Deposit","Balance"))
							if("Withdraw")
								var/out=input("Withdraw how much?","You have [PS2cash] gold in your shop")as num
								if(out>PS2cash)
									usr<<"There isnt that much gold in your store"
									return
								else
									usr<<"You withdraw [PS2cash] gold from your store"
									usr.gold+=out
									PS2cash-=out
									usr<<"You have [PS2cash] gold left in your shop"
			else
				usr<<"Only the owner can manage the store"
mob/Shop_Keeper3
	icon='player.dmi'
	icon_state="shopkeeper"
	verb
		Buy(var/obj/O in PS3stock)
			set src in oview(2)
			switch(alert("Buy [O] for [O.value] gold?","Buy Item","Yes","No"))
				if("Yes")
					if(usr.gold>=O.value)
						PS3stock.Remove(O)
						usr.contents.Add(O)
						usr.gold-=O.value
						PS3cash+=O.value
						O.value/=2
						usr<<"You bought the [O]"
						return
					else
						usr<<"You dont have enough gold!"
				if("No")
					return
	verb
		Stock(obj/O in usr.contents)
			set src in oview(2)
			if(PS3==usr.name)
				if(O.value==0)
					usr<<"You cant put that in your store!"
					return
				if(usr.weapon==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.armor==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.shield==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.helmet==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.gloves==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.boots==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.cape==O)
					usr<<"You cant put equiped items in your store"
					return
				else
					O.value=input("Sell the [O] for how much?","Selling Price") as num
					usr<<"Added the [O] to your stores stock, Selling for [O.value] gold"
					PS3stock.Add(O)
					usr.contents.Remove(O)
					return
			else
				usr<<"Only the owner can add stock to this store"
		Unstock(var/obj/O in PS3stock)
			set src in oview(2)
			if(PS3==usr.name)
				switch(alert("Remove [O] from your store?","Take Item","Yes","No"))
					if("Yes")
						O.value=1
						usr.contents.Add(O)
						PS3stock.Remove(O)
						usr<<"You have taken the [O] from your shop"
						return
					if("No")
						return
			else
				usr<<"Only the owner can remove stock from this store"
				return
		Manage()
			set src in oview(2)
			if(PS3==usr.name)
				switch(input("What are you going to do?","Store Management") in list ("Manage Gold","Cancel"))
					if("Manage Gold")
						switch(input("You have [PS3cash] gold in your shop","Manage Gold")in list("Withdraw","Deposit","Balance"))
							if("Withdraw")
								var/out=input("Withdraw how much?","You have [PS3cash] gold in your shop")as num
								if(out>PS3cash)
									usr<<"There isnt that much gold in your store"
									return
								else
									usr<<"You withdraw [PS3cash] gold from your store"
									usr.gold+=out
									PS3cash-=out
									usr<<"You have [PS3cash] gold left in your shop"
			else
				usr<<"Only the owner can manage the store"
mob/Shop_Keeper4
	icon='player.dmi'
	icon_state="shopkeeper"
	verb
		Buy(var/obj/O in PS4stock)
			set src in oview(2)
			switch(alert("Buy [O] for [O.value] gold?","Buy Item","Yes","No"))
				if("Yes")
					if(usr.gold>=O.value)
						PS4stock.Remove(O)
						usr.contents.Add(O)
						usr.gold-=O.value
						PS4cash+=O.value
						O.value/=2
						usr<<"You bought the [O]"
						return
					else
						usr<<"You dont have enough gold!"
				if("No")
					return
	verb
		Stock(obj/O in usr.contents)
			set src in oview(2)
			if(PS4==usr.name)
				if(O.value==0)
					usr<<"You cant put that in your store!"
					return
				if(usr.weapon==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.armor==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.shield==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.helmet==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.gloves==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.boots==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.cape==O)
					usr<<"You cant put equiped items in your store"
					return
				else
					O.value=input("Sell the [O] for how much?","Selling Price") as num
					usr<<"Added the [O] to your stores stock, Selling for [O.value] gold"
					PS4stock.Add(O)
					usr.contents.Remove(O)
					return
			else
				usr<<"Only the owner can add stock to this store"
		Unstock(var/obj/O in PS4stock)
			set src in oview(2)
			if(PS4==usr.name)
				switch(alert("Remove [O] from your store?","Take Item","Yes","No"))
					if("Yes")
						O.value=1
						usr.contents.Add(O)
						PS4stock.Remove(O)
						usr<<"You have taken the [O] from your shop"
						return
					if("No")
						return
			else
				usr<<"Only the owner can remove stock from this store"
				return
		Manage()
			set src in oview(2)
			if(PS4==usr.name)
				switch(input("What are you going to do?","Store Management") in list ("Manage Gold","Cancel"))
					if("Manage Gold")
						switch(input("You have [PS4cash] gold in your shop","Manage Gold")in list("Withdraw","Deposit","Balance"))
							if("Withdraw")
								var/out=input("Withdraw how much?","You have [PS4cash] gold in your shop")as num
								if(out>PS4cash)
									usr<<"There isnt that much gold in your store"
									return
								else
									usr<<"You withdraw [PS4cash] gold from your store"
									usr.gold+=out
									PS4cash-=out
									usr<<"You have [PS4cash] gold left in your shop"
			else
				usr<<"Only the owner can manage the store"
mob/Shop_Keeper5
	icon='player.dmi'
	icon_state="shopkeeper"
	verb
		Buy(var/obj/O in PS5stock)
			set src in oview(2)
			switch(alert("Buy [O] for [O.value] gold?","Buy Item","Yes","No"))
				if("Yes")
					if(usr.gold>=O.value)
						PS5stock.Remove(O)
						usr.contents.Add(O)
						usr.gold-=O.value
						PS5cash+=O.value
						O.value/=2
						usr<<"You bought the [O]"
						return
					else
						usr<<"You dont have enough gold!"
				if("No")
					return
	verb
		Stock(obj/O in usr.contents)
			set src in oview(2)
			if(PS5==usr.name)
				if(O.value==0)
					usr<<"You cant put that in your store!"
					return
				if(usr.weapon==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.armor==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.shield==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.helmet==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.gloves==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.boots==O)
					usr<<"You cant put equiped items in your store"
					return
				if(usr.cape==O)
					usr<<"You cant put equiped items in your store"
					return
				else
					O.value=input("Sell the [O] for how much?","Selling Price") as num
					usr<<"Added the [O] to your stores stock, Selling for [O.value] gold"
					PS5stock.Add(O)
					usr.contents.Remove(O)
					return
			else
				usr<<"Only the owner can add stock to this store"
		Unstock(var/obj/O in PS5stock)
			set src in oview(2)
			if(PS5==usr.name)
				switch(alert("Remove [O] from your store?","Take Item","Yes","No"))
					if("Yes")
						O.value=1
						usr.contents.Add(O)
						PS5stock.Remove(O)
						usr<<"You have taken the [O] from your shop"
						return
					if("No")
						return
			else
				usr<<"Only the owner can remove stock from this store"
				return
		Manage()
			set src in oview(2)
			if(PS5==usr.name)
				switch(input("What are you going to do?","Store Management") in list ("Manage Gold","Cancel"))
					if("Manage Gold")
						switch(input("You have [PS5cash] gold in your shop","Manage Gold")in list("Withdraw","Deposit","Balance"))
							if("Withdraw")
								var/out=input("Withdraw how much?","You have [PS5cash] gold in your shop")as num
								if(out>PS5cash)
									usr<<"There isnt that much gold in your store"
									return
								else
									usr<<"You withdraw [PS5cash] gold from your store"
									usr.gold+=out
									PS5cash-=out
									usr<<"You have [PS5cash] gold left in your shop"
			else
				usr<<"Only the owner can manage the store"
mob/Miner
	icon = 'player.dmi'
	icon_state="shopkeeper"
	NPC = 1
	item="Potion"
	summonable=0
	verb
		Shop()
			set src in oview(1)
			switch(input("Miner: How may I help you?","You have [usr.gold] gold")in list("Buy","Cancel"))
				if("Buy")
					switch(input("Miner: What would you like to buy?","You have [usr.gold] gold")in list("Axe 	  1000g","Pick 	  1000g","Mining Bag 	  500g","Cancel"))
						if("Axe 	  1000g")
							if(usr.gold>=1000)
								new/obj/Axe(usr)
								usr << "Miner says: Thanks for buying."
								usr.gold-=1000
								usr.axe+=1
								return
							else
								usr<<"Miner says: You don't have enough gold for that."
								return
						if("Pick 	  1000g")
							if(usr.gold>=1000)
								new/obj/Pick(usr)
								usr << "Miner says: Thanks for buying."
								usr.gold-=1000
								usr.pick+=1
								return
							else
								usr<<"Miner says: You don't have enough gold for that."
								return
						if("Mining Bag 	  500g")
							if(usr.gold>=500)
								new/obj/Mining_Bag(usr)
								usr << "Miner says: Thanks for buying."
								usr.Oremax=100
								usr.gold-=500
								return
							else
								usr<<"Miner says: You don't have enough gold for that."
								return

		Sell()
			set src in oview(1)
			switch(input("What would you like to sell?","Miner")in list("Copper","Iron","Steel","Titanium","Cancel"))
				if("Copper")
					var/sellem = input("Copper sells for 5 gold a piece","You have [usr.Copper] Copper",usr.Copper) as num
					if(usr.Copper>=sellem)
						usr.gold+=(sellem*5)
						usr.Copper-=sellem
						usr<<"You sold [sellem] pieces of Copper for [sellem*5] gold"
					else
						usr<<"Miner: You dont have that many!"
				if("Iron")
					var/sellem = input("Iron sells for 10 gold a piece","You have [usr.Iron] Iron",usr.Iron) as num
					if(usr.Iron>=sellem)
						usr.gold+=(sellem*10)
						usr.Iron-=sellem
						usr<<"You sold [sellem] pieces of Iron for [sellem*10] gold"
					else
						usr<<"Miner: You dont have that many!"
				if("Steel")
					var/sellem = input("Steel sells for 15 gold a piece","You have [usr.Steel] Steel",usr.Steel) as num
					if(usr.Steel>=sellem)
						usr.gold+=(sellem*15)
						usr.Steel-=sellem
						usr<<"You sold [sellem] pieces of Steel for [sellem*15] gold"
					else
						usr<<"Miner: You dont have that many!"
				if("Titanium")
					var/sellem = input("Titanium sells for 20 gold a piece","You have [usr.Titanium] Titanium",usr.Titanium) as num
					if(usr.Titanium>=sellem)
						usr.gold+=(sellem*20)
						usr.Titanium-=sellem
						usr<<"You sold [sellem] pieces of Titanium for [sellem*20] gold"
					else
						usr<<"Miner: You dont have that many!"
mob/Elemental_Arms_Dealer
	icon = 'player.dmi'
	icon_state="shopkeeper"
	NPC = 1
	item="Potion"
	summonable=0
	verb
		Shop()
			set src in oview(2)
			switch(input("Elemental Arms Dealer: How may I help you?","You have [usr.gold] gold")in list("Buy","Cancel"))
				if("Buy")
					switch(input("Elemental Arms Dealer says: What would you like to buy?","You have [usr.gold] gold")in list("Lightning Mail 	  300000g","Lightning Armor 	  400000g","Ice Mail 	  300000g","Ice Armor 	  400000g","Holy Mail 	  300000g","Holy Armor 	  400000g","Shadow Mail 	  300000g","Shadow Armor 	  400000g","Wind Mail 	  300000g","Wind Armor 	  400000g","Earth Mail 	  300000g","Earth Armor 	  400000g","Fire Mail 	  300000g","Fire Armor 	  400000g","Water Mail 	  300000g","Water Armor 	  400000g","Cancel"))
						if("Lightning Mail 	  300000g")
							if(usr.gold>=300000)
								new/obj/Lightning_Mail(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=300000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Lightning Armor 	  400000g")
							if(usr.gold>=400000)
								new/obj/Lightning_Armor(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=400000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Ice Mail 	  300000g")
							if(usr.gold>=300000)
								new/obj/Ice_Mail(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=300000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Ice Armor 	  400000g")
							if(usr.gold>=400000)
								new/obj/Ice_Armor(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=400000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Holy Mail 	  300000g")
							if(usr.gold>=300000)
								new/obj/Holy_Mail(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=300000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Holy Armor 	  400000g")
							if(usr.gold>=400000)
								new/obj/Holy_Armor(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=400000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Shadow Mail 	  300000g")
							if(usr.gold>=300000)
								new/obj/Shadow_Mail(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=300000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Shadow Armor 	  400000g")
							if(usr.gold>=400000)
								new/obj/Shadow_Armor(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=400000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Wind Mail 	  300000g")
							if(usr.gold>=300000)
								new/obj/Wind_Mail(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=300000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Wind Armor 	  400000g")
							if(usr.gold>=400000)
								new/obj/Wind_Armor(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=400000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Earth Mail 	  300000g")
							if(usr.gold>=300000)
								new/obj/Earth_Mail(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=300000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Earth Armor 	  400000g")
							if(usr.gold>=400000)
								new/obj/Earth_Armor(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=400000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Fire Mail 	  300000g")
							if(usr.gold>=300000)
								new/obj/Fire_Mail(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=300000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Fire Armor 	  400000g")
							if(usr.gold>=400000)
								new/obj/Fire_Armor(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=400000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Water Mail 	  300000g")
							if(usr.gold>=300000)
								new/obj/Water_Mail(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=300000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return
						if("Water Armor 	  400000g")
							if(usr.gold>=400000)
								new/obj/Water_Armor(usr)
								usr << "Elemental Arms Dealer says: Thanks for buying."
								usr.gold-=400000
								return
							else
								usr<<"Elemental Arms Dealer says: You don't have enough gold for that."
								return

		Sell(obj/O in usr.contents)
			set src in oview(2)
			switch(alert("Sell [O] for [O.value] gold?","Sell Item","Yes","No"))
				if("Yes")
					if(O.value==0)
						usr<<"You cant sell that"
						return
					if(usr.helmet==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.cape==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.armor==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.gloves==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.boots==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.shield==O)
						usr<<"You cant sell items while theyre equiped"
						return
					if(usr.weapon==O)
						usr<<"You cant sell items while theyre equiped"
						return
					else
						usr<<"You sell your [O] for [O.value] gold"
						usr.gold+=O.value
						del O
				if("No")
					usr<<"You decide not to sell your [O]"
mob/Furniture_Salesman
	icon = 'player.dmi'
	icon_state="shopkeeper"
	NPC = 1
	item="Potion"
	summonable=0
	verb
		Shop()
			set src in oview(2)
			switch(input("Furniture Salesman: How may I help you?","You have [usr.gold] gold")in list("Buy","Cancel"))
				if("Buy")
					switch(input("Furniture Salesman: What would you like to buy?","You have [usr.gold] gold")in list("Sleeping Bag 	  10000g","Bed 	  5000g","Dresser 	  5000g","Desk 	  5000g","Book Shelf 	  5000g","Cancel"))
						if("Sleeping Bag 	  10000g")
							if(usr.gold>=10000)
								new/obj/Sleeping_Bag(usr)
								usr << "Furniture Salesman says: Thanks for buying."
								usr.gold-=10000
								return
							else
								usr<<"Furniture Salesman says: You don't have enough gold for that."
								return
						if("Bed 	  5000g")
							if(usr.gold>=5000)
								new/obj/Bed_(usr)
								usr << "Furniture Salesman says: Thanks for buying."
								usr.gold-=5000
								return
							else
								usr<<"Furniture Salesman says: You don't have enough gold for that."
								return
						if("Dresser 	  5000g")
							if(usr.gold>=5000)
								new/obj/Dresser(usr)
								usr << "Furniture Salesman says: Thanks for buying."
								usr.gold-=5000
								return
							else
								usr<<"Furniture Salesman says: You don't have enough gold for that."
								return
						if("Desk 	  5000g")
							if(usr.gold>=5000)
								new/obj/Desk(usr)
								usr << "Furniture Salesman says: Thanks for buying."
								usr.gold-=5000
								return
							else
								usr<<"Furniture Salesman says: You don't have enough gold for that."
								return
						if("Book Shelf 	  5000g")
							if(usr.gold>=5000)
								new/obj/Book_Shelf(usr)
								usr << "Furniture Salesman says: Thanks for buying."
								usr.gold-=5000
								return
							else
								usr<<"Furniture Salesman says: You don't have enough gold for that."
								return
mob/General_Store_Owner
	icon = 'player.dmi'
	icon_state="shopkeeper"
	NPC = 1
	item="Potion"
	summonable=0
	verb
		Shop()
			set src in oview(2)
			switch(input("General Store Owner: How may I help you?","You have [usr.gold] gold")in list("Buy","Cancel"))
				if("Buy")
					switch(input("General Store Owner: What would you like to buy?","You have [usr.gold] gold")in list("Fishing Pole 	  1000g","Sheerer 	  1000g","Bucket 	  1000g","Cancel"))
						if("Fishing Pole 	  1000g")
							if(usr.gold>=1000)
								new/obj/Fishing_Pole(usr)
								usr << "General Store Owner says: Thanks for buying."
								usr.gold-=1000
								return
							else
								usr<<"General Store Owner says: You don't have enough gold for that."
								return
						if("Sheerer 	  1000g")
							if(usr.gold>=1000)
								new/obj/Sheerer(usr)
								usr << "General Store Owner says: Thanks for buying."
								usr.gold-=1000
								return
							else
								usr<<"General Store Owner says: You don't have enough gold for that."
								return
						if("Bucket 	  1000g")
							if(usr.gold>=1000)
								new/obj/Sheerer(usr)
								usr << "General Store Owner says: Thanks for buying."
								usr.gold-=1000
								return
							else
								usr<<"General Store Owner says: You don't have enough gold for that."
								return