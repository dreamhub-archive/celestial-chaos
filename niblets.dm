mob/niblet/verb/Dance()
	set src in oview(5)
	set category="Niblet"
	if(src.owner==usr)
		if(src.dance==0)
			usr<<"You tell [usr.niblet] to dance!"
			src.dance=1
			while(src.dance==1)
				src.icon='player.dmi'
				src.icon_state="pet"
				src.dir=rand(0,9)
				sleep(1)
		if(src.dance==1)
			usr<<"You tell [usr.niblet] to stop dancing"
			src.dance=0
			src.icon='pet.dmi'
			src.icon_state="purple"
			return
	else
		usr<<"[src.niblet]: your not my owner!"
		return

mob/Niblet_Trainer
	icon = 'player.dmi'
	icon_state="shopkeeper"
	NPC = 1
	summonable=0
	verb
		Shop()
			set src in oview(2)
			var/mob/M
			if(usr.niblet!=0)
				switch(input("Niblet Trainer: What can I do for you?","You have [usr.gold] gold")in list("Train","Buy","Cancel"))
					if("Train")
						switch(input("Niblet Trainer: What should I teach it?","You have [usr.gold] gold")in list("Dance 	 5000g","Cancel"))
							if("Dance 	 5000g")
								if(usr.dance==1)
									usr<<"Niblet Trainer: Your niblet already knows how to dance"
									return
								if(usr.gold>=5000)
									usr<<"[usr.niblet] can dance now!"
									usr.dance=1
									usr.gold-=5000
									for(M in world)
										if(M.owner==usr)M.verbs+=/mob/niblet/verb/Dance
								else
									usr<<"Not enough gold"
			else
				usr<<"You dont own a niblet yet"

mob/Niblet_Master
	icon = 'player.dmi'
	icon_state="shopkeeper"
	NPC = 1
	summonable=0
	verb
		Shop()
			set src in oview(2)
			switch(input("Niblet Master: How may I help you?","You have [usr.gold] gold")in list("Buy","Sell","Cancel"))
				if("Buy")
					switch(input("Niblet Master: What would you like to buy?","You have [usr.gold] gold")in list("Niblet 	  1000g","Cancel"))
						if("Niblet 	  1000g")
							if(usr.niblet!=0)
								usr<<"Niblet Master: You already own a niblet."
								return
							else
								if(usr.gold>=1000)
									var/mob/N=new/mob/Nib
									N.owner=usr
									N.niblet=input("What would you like your niblets name to be?","Niblet Namer","[usr.name]")
									N.name=N.niblet
									N.loc=(usr.loc)
									usr.niblet=N.niblet
									usr.niblet=N.niblet
									usr.nibhp=N.HP
									usr.nibmhp=N.MHP
									usr.nibmp=N.MP
									usr.nibmmp=N.MMP
									usr.nibstr=N.Str
									usr.nibdef=N.Def
									usr.niblevel=N.level
									usr.nibform=N.icon_state
									usr.nibmexp=N.Mexp
									usr.nibtexp=N.Texp
									usr.nibexp=N.Exp
									usr.gold-=1000
									usr<<"Niblet Master: And heres a niblet flute, you can play this anywhere in the world and your niblet will be warped to you"
									new/obj/Niblet_Flute(usr)
									switch(input("What color would you like your niblet to be?","Niblet Color")in list("Blue","Red","Green","Yellow","Purple","Black","White",))
										if("Blue")
											N.icon_state="blue"
											return
										if("Red")
											N.icon_state="red"
										if("Green")
											N.icon_state="green"
											return
										if("Yellow")
											N.icon_state="yellow"
											return
										if("Purple")
											N.icon_state="purple"
											return
										if("Black")
											N.icon_state="black"
											return
										if("White")
											N.icon_state="white"
									return
								else
									usr<<"Niblet Master: You dont have enough for that"
				if("Sell")
					usr<<"Niblet Master: Sorry were not buying any niblets at this time."

mob/Nib
	icon='pet.dmi'
	icon_state="purple"
	HP = 25
	MHP = 25
	player = 1
	Str = 10
	Def = 5
	pet=1
	Mexp=5
	Exp=0
	Expg=1
	Texp=0
	follow=0
	wander=0
	attack=0
	name
	owner
	niblet
	level = 1
	monster = 0
	PK = 1
	NPC=1
	summonable=1
	verb
		Stay()
			set category="Niblet"
			set src in oview(5)
			if(src.owner==usr)
				usr<<"You tell [src.niblet] to stay put."
				src.follow=0
				src.wander=0
				src.attack=0
				return
			else
				usr<<"[src.niblet]: your not my owner!"
				return
	verb
		Follow()
			set category="Niblet"
			set src in oview(5)
			if(src.owner==usr)
				usr<<"You tell [src.niblet] to follow you."
				src.follow=1
				src.wander=0
				while(src.follow==1)
					step_to(src,src.owner,2)
					sleep(1)
					if(usr.z!=src.z)
						src.loc=locate(usr.x,usr.y,usr.z)
				return
			else
				usr<<"[src.niblet]: your not my owner!"
				return

	verb
		Wander()
			set category="Niblet"
			set src in oview(5)
			if(src.owner==usr)
				usr<<"You tell [src.niblet] to wander about."
				src.follow=0
				src.attack=0
				src.wander=1
				while(src.wander==1)
					step_rand(src)
					sleep(10)
				return
			else
				usr<<"[src.niblet]: your not my owner!"
				return
	verb
		Assist()
			set category="Niblet"
			set src in oview(5)
			usr<<"You tell the niblet to help you battle."
			src.attack=1
			Battle()
	proc/Battle(mob/E in world)
		while(src.attack==1)
			if(E in view(5,src))
				step_towards(src,E)
				for(E in view(1,src))
					step_towards(src,E)
					break
				for(E in view(2,src))
					step_towards(src,E)
					break
				for(E in view(3,src))
					step_towards(src,E)
					break
				for(E in view(4,src))
					step_towards(src,E)
					break
			else
				step_rand(src)
				sleep(5)
				for(E in oview(5))
					break
			sleep(5)
		spawn(5)
			Battle()
	Bump(mob/E in world)
		if(E.monster == 1)
			Fight(E)
		else
			return
	proc/Fight()
		for(var/mob/M in get_step(src,usr.dir))
			var/damage = (src.Str+rand(0,3))
			var/mob/E
			M.HP -= damage
			view()<<"<SPAN STYLE='color: blue'>[src.niblet] attacks [M] for [damage] damage!</SPAN>"
			if(M.HP<=0)
				owner<<"<I><small>[src.niblet] killed the [M]!"
				owner<<"<I><small>You both gained [M.Expg/2] exp and [M.gold/2] gold"
				for(E in world)
					if(E==usr.owner)
						E.Exp+=(M.Expg/2)
						LvlCheck(E)
				usr.gold+=(M.gold/2)
				usr.Exp+=(M.Expg/2)
				usr.Texp+=(M.Expg/2)
				Petlevel(usr)
				M.loc=locate(1,1,1)
				Respawn(M)
				return
	verb
		Stats()
			set category="Niblet"
			set src in oview(5)
			usr<<"Name: [src.niblet]"
			usr<<"Owner: [src.owner]"
			usr<<"LVL: [src.level]"
			usr<<"HP: [src.HP]/[src.MHP]"
			usr<<"MP: [src.MP]/[src.MMP]"
			usr<<"EXP: [src.Exp]/[src.Mexp] - [src.Mexp-src.Exp] - [src.Texp]"
			usr<<"STR: [src.Str]"
			usr<<"DEF: [src.Def]"
	verb
		Skill()
			set category ="Niblet"
			set src in oview(5)
			if(src.owner==usr)
				switch(input("Choose a skill","Niblet Skills")in list("Heal 10MP","Fire Ball 10MP","Cancel"))
					if("Heal 10MP")
						if(src.level>=3)
							if(src.MP>=10)
								if(src.HP>=src.MHP)
									owner<<"[src] already has full health."
									return
								else
									src.overlays+=image('attacks.dmi',icon_state="heal")
									src.HP+=(src.MHP/4)
									src.MP-=10
									if(src.HP<src.MHP)
										view()<<"[src] heals for [src.MHP/4] HP"
									if(src.HP>=src.MHP)
										view()<<"[src] fully heals"
									sleep(10)
									src.overlays-=image('attacks.dmi',icon_state="heal")
									if(src.HP>=src.MHP)
										src.HP=src.MHP
									return
							else
								owner<<"[src.niblet] doesnt have enough MP."
								return
						else
							owner<<"[src.niblet] needs to be level 3 to use this skill"
							return
					if("Fire Ball 10MP")
						if(src.level>=3)
							if(src.MP>=10)
								var/obj/S=new/obj/Fire_Ball
								S.loc=(src.loc)
								src.MP-=10
								walk(S,src.dir,2)
								sleep(20)
								del S
								return
							else
								owner<<"[src.niblet] doesnt have enough MP."
								return
						else
							owner<<"[src.niblet] needs to be level 3 to use this skill"
							return
			else
				usr<<"[src.niblet]: Your not my owner!"
	verb
		Rename()
			set category="Niblet"
			set src in oview(5)
			if(src.owner==usr)
				src.niblet=input("What would you like your niblets name to be?","Niblet Namer")
				src.name=src.niblet
				return
			else
				usr<<"[src.niblet]: your not my owner!"
				return
	verb
		Save()
			set category="Niblet"
			set src in oview(5)
			if(src.owner==usr)
				usr<<"Saving niblet..."
				usr.niblet=src.niblet
				usr.nibhp=src.HP
				usr.nibmhp=src.MHP
				usr.nibmp=src.MP
				usr.nibmmp=src.MMP
				usr.nibform=src.icon_state
				usr.nibmain=src.icon
				usr.nibstr=src.Str
				usr.nibdef=src.Def
				usr.niblevel=src.level
				usr.nibmexp=src.Mexp
				usr.nibtexp=src.Texp
				usr.nibexp=src.Exp
				usr<<"Saved"
				return
			else
				usr<<"[src.niblet]: your not my owner!"
				return
	verb
		Disown()
			set category="Niblet"
			set src in oview(5)
			if(src.owner==usr)
				switch(alert("[src.niblet]: Youre getting rid of me? ='(",,"Yes","No"))
					if("Yes")
						usr<<"[src.niblet]: Bye bye"
						usr.niblet=0
						usr.dance=0
						del src
					if("No")
						usr << "You have second thoughts."
			else
				usr<<"[src.niblet]: your not my owner!"
				return
	verb
		Return()
			set category="Niblet"
			set src in oview(5)
			if(src.owner==usr)
				src.follow=0
				src.wander=0
				src.attack=0
				src.HP=src.MHP
				src.MP=src.MMP
				sleep(1)
				src.loc=locate(46,35,5)
				usr<<"[src.niblet] returns to the niblet ranch"
			else
				usr<<"[src.niblet]: your not my owner!"
	verb
		Change_Color()
			set category="Niblet"
			set src in oview(5)
			if(src.owner==usr)
				switch(input("What color would you like your niblet to be?","Niblet Color")in list("Blue","Red","Green","Yellow","Purple","Black","White",))
					if("Blue")
						src.icon_state="blue"
						return
					if("Red")
						src.icon_state="red"
						return
					if("Green")
						src.icon_state="green"
						return
					if("Yellow")
						src.icon_state="yellow"
						return
					if("Purple")
						src.icon_state="purple"
						return
					if("Black")
						src.icon_state="black"
						return
					if("White")
						src.icon_state="white"
						return
			else
				usr<<"[src.niblet]: your not my owner!"
proc/Petlevel()
	if(usr.Exp>=usr.Mexp)
		usr.level+=1
		usr.owner<<"<B><SPAN STYLE='color: blue'>[usr] has become level [usr.level]!</SPAN>"
		usr<<"<I><B>You gained a level!"
		var/MPplus=rand(2,10)
		var/HPplus=rand(2,15)
		var/Strplus=rand(1,5)
		var/Defplus=rand(1,5)
		usr.MHP+=HPplus
		usr.HP=usr.MHP
		usr.MMP+=MPplus
		usr.MP=usr.MMP
		usr.Str+=Strplus
		usr.Def+=Defplus
		usr.Expg*=2
		usr.Exp=0
		usr.Mexp*=2
		usr.owner<<"[usr.niblet]'s HP increased by [HPplus]"
		usr.owner<<"[usr.niblet]'s MP increased by [MPplus]"
		usr.owner<<"[usr.niblet]'s Attack increased by [Strplus]"
		usr.owner<<"[usr.niblet]'s defense increased by [Defplus]"
//ITEMS
obj/Niblet_Cape
	icon='equipment.dmi'
	icon_state="capeview"
	value=25
	dir=1
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.cape==0)
						usr.cape=src
						usr.overlays+=icon('equip.dmi',icon_state="nibcape")
						usr<<"You equip the [src]."
						return
					else
						usr<<"You already have neck gear equiped."
						return
				if("Unequip")
					if(usr.cape==src)
						usr.cape=0
						usr.overlays-=icon('equip.dmi',icon_state="nibcape")
						usr<<"You unequip the [src]."
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A red cape for a niblet"
	verb
		Take()
			set src in oview(0)
			usr<<"You take the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.cape==src)
				usr<<"Unequip the [src] before droping it."
				return
			else
				Move(usr.loc)
				usr<<"You drop your [src]"