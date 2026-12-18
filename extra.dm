mob/Magical_Well
	icon='turf.dmi'
	icon_state="well"
	density=1
	NPC=1
	player=0
	verb
		Take(var/obj/O in well)
			set src in oview(1)
			view()<<"[usr] takes the [O] from [src]"
			well.Remove(O)
			usr.contents.Add(O)
			O.value=1
			return
		Put(obj/O in usr.contents)
			set src in oview(1)
			if(O.value==0)
				usr<<"You cant put that in the well!"
				return
			if(usr.weapon==O)
				usr<<"You cant put equiped items in the well"
				return
			if(usr.armor==O)
				usr<<"You cant put equiped items in the well"
				return
			if(usr.shield==O)
				usr<<"You cant put equiped items in the well"
				return
			if(usr.helmet==O)
				usr<<"You cant put equiped items in the well"
				return
			if(usr.gloves==O)
				usr<<"You cant put equiped items in the well"
				return
			if(usr.boots==O)
				usr<<"You cant put equiped items in the well"
				return
			if(usr.cape==O)
				usr<<"You cant put equiped items in the well"
				return
			else
				view()<<"[usr] puts their [O] into the [src]"
				well.Add(O)
				usr.contents.Remove(O)
				return
			return
mob/DblClick()
	usr<<"Right Click To Bring Up The Menu"
mob/Click()
	usr<<"Right click to bring up the menu"
obj/Mining_Bag
	icon='items.dmi'
	icon_state="bag"
	verb
		Examine()
			usr << "\icon[/obj/Copper]<B>You Have [usr.Copper] pieces of Copper</B>"
			usr << "\icon[/obj/Iron]<B>You Have [usr.Iron] pieces of Iron</B>"
			usr << "\icon[/obj/Steel]<B>You Have [usr.Steel] pieces of Steel</B>"
			usr << "\icon[/obj/Titanium]<B>You Have [usr.Titanium] pieces of Titanium</B>"
			usr<<"[usr.Copper+usr.Iron+usr.Steel+usr.Titanium] out of [usr.Oremax] Ore"
	verb
		Give(mob/M in oview(1))
			switch(input("What would you like to give?","Give Ore")in list("Copper","Iron","Steel","Titanium","Cancel"))
				if("Copper")
					var/sellem = input("Give how much Copper to [M]?","You have [usr.Copper] Copper",usr.Copper) as num
					if(sellem>=0)
						if(usr.Copper>=sellem)
							usr.Copper-=sellem
							M.Copper+=sellem
							view()<<"[usr] gave [sellem] Copper to [M]!"
						else
							usr<<"You dont have that many!"
					else
						usr<<"You cant give negative amounts of ore!"
				if("Iron")
					var/sellem = input("Give how much Iron to [M]?","You have [usr.Iron] Iron",usr.Iron) as num
					if(sellem>=0)
						if(usr.Iron>=sellem)
							usr.Iron-=sellem
							M.Iron+=sellem
							view()<<"[usr] gave [sellem] Iron to [M]!"
						else
							usr<<"You dont have that many!"
					else
						usr<<"You cant give negative amounts of ore!"
				if("Steel")
					var/sellem = input("Give how much Steel to [M]?","You have [usr.Steel] Steel",usr.Steel) as num
					if(sellem>=0)
						if(usr.Steel>=sellem)
							usr.Steel-=sellem
							M.Steel+=sellem
							view()<<"[usr] gave [sellem] Steel to [M]!"
						else
							usr<<"You dont have that many!"
					else
						usr<<"You cant give negative amounts of ore!"
				if("Titanium")
					var/sellem = input("Give how much Titanium to [M]?","You have [usr.Titanium] Titanium",usr.Titanium) as num
					if(sellem>=0)
						if(usr.Titanium>=sellem)
							usr.Titanium-=sellem
							M.Titanium+=sellem
							view()<<"[usr] gave [sellem] Titanium to [M]!"
						else
							usr<<"You dont have that many!"
					else
						usr<<"You cant give negative amounts of ore!"
	verb
		Take()
			set src in oview(0)
			usr.Oremax=100
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			usr.Oremax=0
			view()<<"[usr] drops their [src]"
mob/Mine
	verb
		Mine()
			set src in oview(1)
			if(usr.pick>=1)
				usr.overlays+=icon('playeroverlays.dmi',icon_state="mining")
				usr<<"You swing your pick at the rocks..."
				var/find=rand(1,15)
				if(find==5)
					var/get=rand(1,10)
					if(get==1)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Copper!</SPAN>"
							usr.Copper+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Copper!</SPAN>"
					if(get==2)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Copper!</SPAN>"
							usr.Copper+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Copper!</SPAN>"
					if(get==3)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Copper!</SPAN>"
							usr.Copper+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Copper!</SPAN>"
					if(get==4)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Copper!</SPAN>"
							usr.Copper+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Copper!</SPAN>"
					if(get==5)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Iron!</SPAN>"
							usr.Iron+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Iron!</SPAN>"
					if(get==6)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Iron!</SPAN>"
							usr.Iron+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Iron!</SPAN>"
					if(get==7)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Iron!</SPAN>"
							usr.Iron+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Iron!</SPAN>"
					if(get==8)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Steel!</SPAN>"
							usr.Steel+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Steel!</SPAN>"
					if(get==9)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Steel!</SPAN>"
							usr.Steel+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Steel!</SPAN>"
					if(get==10)
						if(usr.Copper+usr.Iron+usr.Steel+usr.Titanium<=usr.Oremax)
							usr<<"<SPAN STYLE='color: blue'>You got some Titanium!</SPAN>"
							usr.Titanium+=1
						else
							usr<<"<SPAN STYLE='color: red'>You cant carry any more Titanium!</SPAN>"
				else
					usr<<"You dont find anything..."
				sleep(10)
				usr.overlays-=icon('playeroverlays.dmi',icon_state="mining")
			else
				usr<<"You need a pick to mine!"
obj/Pick
	icon='items.dmi'
	icon_state="pick"
	value=500
	verb
		Examine()
			usr<<"A pick needed for mining."
			usr.overlays-=icon('playeroverlays.dmi',icon_state="mining")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="mining")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="mining")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="mining")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="mining")
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			usr.pick+=1
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			usr.pick-=1
			view()<<"[usr] drops their [src]"
obj/Fishing_Pole
	icon='items.dmi'
	icon_state="fishingpole"
	value=500
	verb
		Examine()
			usr<<"A long sturdy fishing pole"
			usr.overlays-=icon('playeroverlays.dmi',icon_state="fishing")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="fishing")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="fishing")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="fishing")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="fishing")
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Bucket
	icon='items.dmi'
	icon_state="bucket"
	value=500
	verb
		Examine()
			usr<<"A small brown bucket"
			usr<<"Contains: [src.contents]"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Sheerer
	icon='items.dmi'
	icon_state="sheerer"
	value=500
	verb
		Examine()
			usr<<"A shaver for sheep"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Wool
	icon='items.dmi'
	icon_state="wool"
	value=500
	verb
		Examine()
			usr<<"White fuzzy wool from a sheep"
			usr<<"Used for making cloth items"
	verb
		Take()
			set src in oview(0)
			usr.Wool+=1
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			usr.Wool-=1
			view()<<"[usr] drops their [src]"
obj/Axe
	icon='items.dmi'
	icon_state="axe"
	value=500
	verb
		Examine()
			usr<<"An axe needed for choping trees."
			usr.overlays-=icon('playeroverlays.dmi',icon_state="choping")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="choping")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="choping")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="choping")
			usr.overlays-=icon('playeroverlays.dmi',icon_state="choping")
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			usr.axe+=1
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			usr.axe-=1
			view()<<"[usr] drops their [src]"

mob/Ice_Goddess
	icon='player.dmi'
	icon_state="fairy1"
	monster=0
	NPC=1
	verb
		Talk()
			set src in oview(1)
			usr<<"Ice Goddess: I am the watcher of the ice caverns..."
mob/Woman
	icon='player.dmi'
	icon_state="warrior1"
	monster=1
	NPC=1
	player=0
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,15)
			sleep(5)
	verb
		Talk()
			set src in oview(2)
			usr<<"Woman: What nice weather weve been having lately"
mob/Rosa
	icon='player.dmi'
	icon_state="archer1"
	monster=1
	NPC=1
	player=0
	verb
		Talk()
			set src in oview(1)
			if(usr.quest=="A Sick Old Man")
				if(usr.asickoldman==0)
					usr<<"Rosa says: Your the one they sent to help us?"
					sleep(20)
					usr<<"Rosa says: My grandfather was stung by the Grand Scorpion and now he is dying from the poison."
					sleep(20)
					usr<<"[usr.name] says: So what exactly do you need me to do?"
					sleep(20)
					usr<<"Rosa says: To the east of here there is a mine, In the back is the Grand Scorpion."
					usr<<"Rosa says: I need you to kill it and bring me its tail and some of its blood."
					usr.asickoldman=1
					return
				if(usr.asickoldman==1)
					usr<<"Rosa says: Please hurry"
					return
				if(usr.asickoldman==2)
					usr<<"[usr.name] says: This is what you needed right?"
					sleep(20)
					usr<<"Rosa says: Yes, thank you so much!"
					sleep(20)
					usr<<"Rosa says: Here grandpa drink this"
					usr<<"*Rosa pours the blood into her grandfathers mouth*"
					sleep(20)
					usr<<"Rosa says: Ok, now he just needs some time to rest"
					sleep(20)
					usr<<"Rosa says: Here, my Grandfather wants you to have this"
					usr<<"*Rosa hands you The Celestial Sword!*"
					new/obj/Celestial_Sword(usr)
					usr.asickoldman="Complete"
					usr.quest=0
					return
				if(usr.asickoldman=="Complete")
					usr<<"Rosa says: Thanks for all your help before"
					sleep(20)
					usr<<"Rosa says: My grandfather should be fully recovered soon"
			else
				usr<<"Rosa says: Hold on grandfather..."
				return
mob/Grandpa
	icon='player.dmi'
	icon_state="grandpa"
	monster=1
	NPC=1
	player=0

mob/Guy
	icon='player.dmi'
	icon_state="thief"
	monster=1
	NPC=1
	player=0
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,15)
			sleep(5)
	verb
		Talk()
			set src in oview(2)
			usr<<"Guy: This place is too big! I always wander off the road and get lost."
mob/Arena_Master
	icon='player.dmi'
	icon_state="thief"
	monster=1
	NPC=1
	player=0
	verb
		Register()
			set src in oview(2)
			switch(alert(usr,"Arena Master: There is a 100 gold fee to register for the arena","You have [usr.gold] gold","Pay","Cancel"))
				if("Pay")
					if(usr.gold>=100)
						switch(input("Arena Master: How may I help you?","You have [usr.gold] gold")in list("Challenge Player","Survival Run","Single Battle","Cancel"))
							if("Challenge Player")
								usr.gold-=100
							if("Survival Run")
								usr.gold-=100
							if("Single Battle")
								usr.gold-=100
mob/Man
	icon='player.dmi'
	icon_state="warrior"
	monster=1
	NPC=1
	player=0
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,15)
			sleep(5)
	verb
		Talk()
			set src in oview(2)
			usr<<"Man: Wow! your level [usr.level]! One day I hope to be as strong as you."

//QUEST STUFFORZ
mob/Quest_Master
	icon='player.dmi'
	icon_state="mage"
	NPC=1
	player=0
	verb
		Quest()
			set src in oview(2)
			if(usr.quest==0)
				switch(input("Which quest would you like to undertake?","Quest Master")in list("A Sick Old Man","Cancel"))
					if("The Eight Orbs")
						if(usr.theeightorbs=="Complete")
							usr<<"Quest Master says: Youve already completed that quest"
							return
						else
							usr<<"Quest Master says:  It seems somebody from Arial has requested help finding some items of his.  He didnt provide us with much information so youll hafta go see him to get more details. His name is Xadin lives at the south tip of the island."
							usr.quest="The Eight Orbs"
							return
					if("A Sick Old Man")
						if(usr.asickoldman=="Complete")
							usr<<"Quest Master says: Youve already completed that quest"
							return
						else
							usr<<"Quest Master says: This request was sent in by and old man's grand daughter, She Writes:"
							usr<<"Dear Alta Quest Master,"
							usr<<"	My grandfather has fallen ill.  I beleive he has been poisoned by the Grand Scorpion!  The only way to cure his illness is to have him drink the blood of the scorpion from its tail, I havent the abilities to accomplish what is needed to get the items for this... Please send somebody to help."
							usr<<"		Sincerely"
							usr<<"			Rosa"
							usr<<"Quest Master says: The Grand Scorpion resides in the Thunder Field.  If you need any more information talk to Rosa, she lives just past the Thunder Field."
							usr.quest="A Sick Old Man"
							return
					if("The Crazy Witch")
						if(usr.thecrazywitch=="Complete")
							usr<<"Quest Master says: Youve already completed that quest"
							return
						else
							usr<<"Quest Master says:  This is a request from the old witch that lives in the Kingdom of the Dark Elf,  She needs somebody to bring her some items.  Talk to her for more information."
							usr.quest="The Crazy Witch"
							return
			else
				switch(alert("Quit the quest of [usr.quest]","Quest Master","Yes","No"))
					if("Yes")
						usr.quest=0
						return
					if("No")
						return
				return
mob/Xadin
	icon='player.dmi'
	icon_state="warrior"
	NPC=1
	player=0
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,15)
			sleep(5)
	verb
		Talk()
			set src in oview(1)
			if(usr.theeightorbs=="Complete")
				usr<<"Xadin says: Thanks so much for your help before"
				return
			if(usr.theeightorbs==1)
				if(/obj/Earth_Orb in usr.contents)
					usr<<"Xadin says: I see youve found the earth orb"
				else
					usr<<"You still need to find the earth orb"
				if(/obj/Fire_Orb in usr.contents)
					usr<<"Xadin says: I see youve found the fire orb"
				else
					usr<<"You still need to find the fire orb"
				if(/obj/Wind_Orb in usr.contents)
					usr<<"Xadin says: I see youve found the wind orb"
				else
					usr<<"You still need to find the wind orb"
				if(/obj/Water_Orb in usr.contents)
					usr<<"Xadin says: I see youve found the water orb"
				else
					usr<<"You still need to find the water orb"
				if(/obj/Ice_Orb in usr.contents)
					usr<<"Xadin says: I see youve found the ice orb"
				else
					usr<<"You still need to find the ice orb"
				if(/obj/Lightning_Orb in usr.contents)
					usr<<"Xadin says: I see youve found the lightning orb"
				else
					usr<<"You still need to find the lightning orb"
				if(/obj/Shadow_Orb in usr.contents)
					usr<<"Xadin says: I see youve found the shadow orb"
				else
					usr<<"You still need to find the shadow orb"
				if(/obj/Holy_Orb in usr.contents)
					usr<<"Xadin says: I see youve found the holy orb"
				else
					usr<<"You still need to find the holy orb"
				return
			if(usr.quest=="The Eight Orbs")
				usr<<"[usr.name] says: Im here to help find your lost items"
				sleep(20)
				usr<<"Xadin says: Finally they sent somebody!"
				sleep(20)
				usr<<"[usr.name] says: So what is it that you lost exactly?"
				sleep(20)
				usr<<"Xadin says: The Eight Elemental Orbs!"
				sleep(20)
				usr<<"Xadin says: And I didnt really lose them... I had my brother hide them so they wouldnt fall into the wrong hands!"
				sleep(20)
				usr<<"Xadin says: But sadly he was killed before he could tell me where he hid them"
				sleep(20)
				usr<<"Xadin says: All I know is that theyre hidden in a location corresponding to their element"
				sleep(20)
				usr<<"Xadin says: Theres Earth, Fire, Wind, Water, Shadow, Holy, Ice, and Lightning"
				sleep(20)
				usr<<"Xadin says: Thats all I can tell you, Please return the orbs to me."
				usr.theeightorbs=1
				return
			else
				usr<<"Xadin says: Where oh where could I have put them!?..."
				return
//QUEST ITEMS
obj/Fire_Orb
	icon='items.dmi'
	icon_state="fireorb"
	value=0
	verb
		Use()
			src.z=9999
			var/obj/S=new/obj/Fire_Ball
			S.loc=(usr.loc)
			S.damage=usr.Magic
			S.owner=usr
			walk(S,usr.dir,2)
			sleep(20)
			LvlCheck(usr)
			del S
			return
	verb
		Examine()
			usr<<"Can be used to cast Fire Ball"
			usr<<"Quest Item"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Earth_Orb
	icon='items.dmi'
	icon_state="earthorb"
	value=0
	verb
		Use()
			src.z=9999
			var/obj/S=new/obj/Quake
			S.loc=(usr.loc)
			S.damage=usr.Magic
			S.owner=usr
			walk(S,usr.dir,2)
			sleep(20)
			LvlCheck(usr)
			del S
			return
	verb
		Examine()
			usr<<"Can be used to cast Quake"
			usr<<"Quest Item"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Wind_Orb
	icon='items.dmi'
	icon_state="windorb"
	value=0
	verb
		Examine()
			usr<<"A wind elemental orb, Quest Item"
	verb
		Take()
			set src in oview(0)
			usr<<"You take the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			usr<<"You drop your [src]"
obj/Ice_Orb
	icon='items.dmi'
	icon_state="iceorb"
	value=0
	verb
		Use()
			src.z=9999
			var/obj/S=new/obj/Ice_Ball
			S.loc=(usr.loc)
			S.damage=usr.Magic
			S.owner=usr
			walk(S,usr.dir,2)
			sleep(20)
			LvlCheck(usr)
			del S
			return
	verb
		Examine()
			usr<<"Can be used to cast Ice Ball"
			usr<<"Quest Item"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Shadow_Orb
	icon='items.dmi'
	icon_state="shadoworb"
	value=0
	verb
		Examine()
			usr<<"A shadow elemental orb, Quest Item"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Holy_Orb
	icon='items.dmi'
	icon_state="holyorb"
	value=0
	verb
		Examine()
			usr<<"A holy elemental orb, Quest Item"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Lightning_Orb
	icon='items.dmi'
	icon_state="lightningorb"
	value=0
	verb
		Examine()
			usr<<"A lightning elemental orb, Quest Item"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Water_Orb
	icon='items.dmi'
	icon_state="waterorb"
	value=0
	verb
		Examine()
			usr<<"A water elemental orb, Quest Item"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
//all
obj/arrowup
	icon='items.dmi'
	icon_state="arrowup"
obj/arrowdown
	icon='items.dmi'
	icon_state="arrowdown"
obj/arrowleft
	icon='items.dmi'
	icon_state="arrowleft"
obj/arrowright
	icon='items.dmi'
	icon_state="arrowright"
obj/ball
	icon='items.dmi'
	icon_state="ball"

obj/Sign
	icon='turf.dmi'
	icon_state="sign"
	density=1
	verb
		Read_()
			set src in oview(1)
			usr<<"The Cross Roads Of Lands:"
			usr<<"\icon[/obj/arrowright] Zydoc"
			usr<<"\icon[/obj/arrowleft] Dark Elves Forest"
			usr<<"\icon[/obj/arrowdown] Ice Caverns"
			usr<<"\icon[/obj/arrowup] Lightning Field"
area/Block
	density=1

mob/fluf
	verb
		Change()
			if(PS1==usr.name)
				src.name = input("What is your shop keepers name?","Shop Keeper Name",src.name)
				switch(input("Choose sex.","Shop Keeper Sex")in list("Male","Female"))
					if("Male")
						src.sex="Male"
						switch(input("Choose hair style","Shop Keeper Hair")in list("Bald","Normal Brown","Normal Blonde","Normal Black","Long Black&Red"))
							if("Bald")
								src.hair="Bald"
							if("Normal Brown")
								src.hair="Normal Brown"
							if("Normal Blonde")
								src.hair="Normal Blonde"
							if("Normal Black")
								src.hair="Normal Black"
							if("Long Black&Red")
								src.hair="Long Black&Red"
					if("Female")
						src.sex="Female"
						switch(input("Choose hair style","Shop Keeper Hair")in list("Bald","Long Blonde","Long Black"))
							if("Bald")
								src.hair="Bald"
							if("Long Blonde")
								src.hair="Long Blonde"
							if("Long Black")
								src.hair="Long Black"
				switch(input("Choose race","Shop Keeper Race")in list("Human","Elf","Dark Elf","Vampire","Merfolk"))
					if("Human")
						src.race="Human"
					if("Elf")
						src.race="Elf"
					if("Dark Elf")
						src.race="Dark Elf"
					if("Vampire")
						src.race="Vampire"
					if("Merfolk")
						src.race="Merfolk"
				switch(input("Choose eye color","Shop Keeper Eyes")in list("Blue","Red"))
					if("Blue")
						src.eyes="Blue"
					if("Red")
						src.eyes="Red"
				if(src.race=="Human")
					if(src.sex=="Male")
						src.icon_state="human"
					if(src.sex=="Female")
						src.icon_state="human1"
				if(src.race=="Elf")
					src.overlays+=/obj/overlay/elfears
					if(src.sex=="Male")
						src.icon_state="elf"
					if(src.sex=="Female")
						src.icon_state="elf1"
					if(src.race=="Dark Elf")
						src.overlays+=/obj/overlay/darkelfears
					if(src.sex=="Male")
						src.icon_state="darkelf"
					if(src.sex=="Female")
						src.icon_state="darkelf1"
				if(src.race=="Vampire")
					src.overlays+=/obj/overlay/vampireears
					if(src.sex=="Male")
						src.icon_state="vampire"
					if(src.sex=="Female")
						src.icon_state="vampire1"
				if(src.race=="Merfolk")
					src.overlays+=/obj/overlay/merears
					if(src.sex=="Male")
						src.icon_state="mer"
					if(src.sex=="Female")
						src.icon_state="mer1"
				if(src.hair=="Normal Brown")
					src.overlays+=icon('playeroverlays.dmi',icon_state="normalbrown")
				if(src.hair=="Normal Blonde")
					src.overlays+=icon('playeroverlays.dmi',icon_state="normalblonde")
				if(src.hair=="Normal Black")
					src.overlays+=icon('playeroverlays.dmi',icon_state="normalblack")
				if(src.hair=="Long Black&Red")
					src.overlays+=icon('playeroverlays.dmi',icon_state="longblackred")
				if(src.hair=="Long Blonde")
					src.overlays+=icon('playeroverlays.dmi',icon_state="longblonde")
				if(src.hair=="Long Black")
					src.overlays+=icon('playeroverlays.dmi',icon_state="longblack")
				if(src.eyes=="Blue")
					src.overlays+=icon('playeroverlays.dmi',icon_state="blueeyes")
				if(src.eyes=="Red")
					src.overlays+=icon('playeroverlays.dmi',icon_state="redeyes")
				src.overlays+=usr.overlays
				return
			else
				usr<<"Only the owner can change the shop keeper."
				return