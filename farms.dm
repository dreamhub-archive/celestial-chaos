mob/Farmer
	icon = 'player.dmi'
	icon_state="shopkeeper"
	NPC = 1
	item="Potion"
	summonable=0
	verb
		Shop()
			set src in oview(2)
			switch(input("Farmer: Howdy! What kin I do ya fer?","You have [usr.gold] gold")in list("Buy","Cancel"))
				if("Buy")
					switch(input("Farmer: What kin I get fer ya?","You have [usr.gold] gold")in list("Sheep 	  10000g","Cow 	  10000g","Chick 	  10000g","Cancel"))
						if("Sheep 	  10000g")
							if(usr.gold>=10000)
								switch(input("Farmer: Which farm should I have it sent ta?","Animal Shipping")in list("1","2","3","Cancel"))
									if("1")
										usr.loc=locate(18,6,21)
										new/obj/Sheep(usr.loc)
										usr << "Farmer says: Yall come back now ya hear!."
										usr.gold-=10000
										return
									if("2")
										usr.loc=locate(46,6,21)
										new/obj/Sheep(usr.loc)
										usr << "Farmer says: Yall come back now ya hear!."
										usr.gold-=10000
										return
									if("3")
										usr.loc=locate(74,6,21)
										new/obj/Sheep(usr.loc)
										usr << "Farmer says: Yall come back now ya hear!."
										usr.gold-=10000
										return
							else
								usr<<"Farmer says: You don't have enough gold fer that."
								return
						if("Cow 	  10000g")
							if(usr.gold>=10000)
								switch(input("Farmer: Which farm should I have it sent ta?","Animal Shipping")in list("1","2","3","Cancel"))
									if("1")
										usr.loc=locate(18,6,21)
										new/obj/Cow(usr.loc)
										usr << "Farmer says: Yall come back now ya hear!."
										usr.gold-=10000
										return
									if("2")
										usr.loc=locate(46,6,21)
										new/obj/Cow(usr.loc)
										usr << "Farmer says: Yall come back now ya hear!."
										usr.gold-=10000
										return
									if("3")
										usr.loc=locate(74,6,21)
										new/obj/Cow(usr.loc)
										usr << "Farmer says: Yall come back now ya hear!."
										usr.gold-=10000
										return
							else
								usr<<"Farmer says: You don't have enough gold fer that."
								return
						if("Chick 	  10000g")
							if(usr.gold>=10000)
								switch(input("Farmer: Which farm should I have it sent ta?","Animal Shipping")in list("1","2","3","Cancel"))
									if("1")
										usr.loc=locate(18,6,21)
										new/obj/Chick(usr.loc)
										usr << "Farmer says: Yall come back now ya hear!."
										usr.gold-=10000
										return
									if("2")
										new/obj/Chick(46,6,21)
										usr << "Farmer says: Yall come back now ya hear!."
										usr.gold-=10000
										return
									if("3")
										new/obj/Chick(74,6,21)
										usr << "Farmer says: Yall come back now ya hear!."
										usr.gold-=10000
										return
							else
								usr<<"Farmer says: You don't have enough gold fer that."
								return
obj/Sheep
	icon='pet.dmi'
	icon_state="sheep"
	density=1
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,15)
			sleep(5)
	verb
		Pet()
			set src in oview(2)
			view()<<"*[usr] pets the [src]*"
	verb
		Sheer()
			set src in oview(1)
			var/obj/O
			usr.fishing=0
			for(O in usr.contents)
				if(O.name=="Sheerer")
					usr.fishing+=1
			if(usr.fishing>=1)
				usr.overlays+=icon('playeroverlays.dmi',icon_state="sheering")
				usr<<"You buzz your sheerers over the sheep and get some wool"
				usr.Wool+=1
				new/obj/Wool(usr)
			else
				usr<<"You need some sheerers!!"
	verb
		Take()
			set src in oview(2)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"

obj/Cow
	icon='pet.dmi'
	icon_state="cow"
	density=1
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,15)
			sleep(5)
	verb
		Pet()
			set src in oview(2)
			view()<<"*[usr] pets the [src]*"
	verb
		Milk()
			set src in oview(2)
			usr<<"You need a bucket!"
			return
	verb
		Take()
			set src in oview(2)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Chick
	icon='pet.dmi'
	icon_state="chick"
	density=1
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,15)
			sleep(5)
	verb
		Pet()
			set src in oview(2)
			view()<<"*[usr] pets the [src]*"
	verb
		Take()
			set src in oview(2)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"

obj/Chicken
	icon='pet.dmi'
	icon_state="chicken"
	density=1
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,15)
			sleep(5)
	verb
		Pet()
			set src in oview(2)
			view()<<"*[usr] pets the [src]*"
	verb
		Take()
			set src in oview(2)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
turf
	Farmer
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(47,63,2)
	Farm_House1
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy Farm 	 100000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==FH1)
							usr.loc=locate(6,2,21)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy Farm 	 100000g")
						if(FH1==0)
							if(usr.farm==0)
								if(usr.gold>=100000)
									usr.gold-=100000
									FH1=usr.name
									usr.farm=1
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a farm!"
						else
							usr<<"[FH1] already owns this farm!"
							return
						return
					if("View Owner")
						usr<<"Farm owner: [FH1]"
						return
					if("Owner Options")
						if(FH1==usr.name)
							switch(input("What would you like to do?","Your Farm")in list("Set Users","Name Farm","Sell Farm","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name Farm")
									src.name=input("Name your farm or put a message on door!","Farm Name",src.name)
									return
								if("Sell Farm")
									usr.gold+=100000
									usr.farm=0
									world<<"[usr] has put [src] up for sale!"
									FH1=0
									return
						else
							usr<<"You dont own this farm!"

	Farm_House1_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(9,15,20)
	Farm_House2
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy Farm 	 100000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==FH2)
							usr.loc=locate(34,2,21)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy Farm 	 100000g")
						if(FH2==0)
							if(usr.farm==0)
								if(usr.gold>=100000)
									usr.gold-=100000
									FH2=usr.name
									usr.farm=1
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a farm!"
						else
							usr<<"[FH2] already owns this farm!"
							return
						return
					if("View Owner")
						usr<<"Farm owner: [FH2]"
						return
					if("Owner Options")
						if(FH2==usr.name)
							switch(input("What would you like to do?","Your Farm")in list("Set Users","Name Farm","Sell Farm","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name Farm")
									src.name=input("Name your farm or put a message on door!","Farm Name",src.name)
									return
								if("Sell Farm")
									usr.gold+=100000
									usr.farm=0
									world<<"[usr] has put [src] up for sale!"
									FH2=0
									return
						else
							usr<<"You dont own this farm!"

	Farm_House2_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(23,15,20)
	Farm_House3
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy Farm 	 100000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==FH3)
							usr.loc=locate(34,2,21)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy Farm 	 100000g")
						if(FH3==0)
							if(usr.farm==0)
								if(usr.gold>=100000)
									usr.gold-=100000
									FH3=usr.name
									usr.farm=1
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a farm!"
						else
							usr<<"[FH3] already owns this farm!"
							return
						return
					if("View Owner")
						usr<<"Farm owner: [FH3]"
						return
					if("Owner Options")
						if(FH3==usr.name)
							switch(input("What would you like to do?","Your Farm")in list("Set Users","Name Farm","Sell Farm","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name Farm")
									src.name=input("Name your farm or put a message on door!","Farm Name",src.name)
									return
								if("Sell Farm")
									usr.gold+=100000
									usr.farm=0
									world<<"[usr] has put [src] up for sale!"
									FH3=0
									return
						else
							usr<<"You dont own this farm!"

	Farm_House3_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(23,15,20)
