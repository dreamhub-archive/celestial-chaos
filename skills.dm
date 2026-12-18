//special
mob/souleater/verb/Slash()
	set category="Skills"
	for(var/mob/E in get_step(usr,usr.dir))
		if(E.NPC==0)
			var/damage=(E.HP/8)
			var/miss=rand(0,10)
			if(miss==5)
				view()<<"<SPAN STYLE='color: red'>[usr]'s slash misses!!!</SPAN>"
			else
				if(damage<=0)
					view()<<"<SPAN STYLE='color: red'>[usr]'s attack doesnt even faze [E]!!!</SPAN>"
				else
					E.HP-=damage
					usr.HP+=damage
					step_away(E,usr,2)
					density=0
					view()<<"<SPAN STYLE='color: blue'>[usr] drains [damage] HP from the [E]</SPAN>"
					sleep(1)
					density=1
					return
		else
			usr<<"You can't slash that!"
			return
mob/verb/Push()
	var/mob/M
	for(M in get_step(usr,usr.dir))
	if(M.level<usr.level)
		step_away(M,usr,1)
		view()<<"[usr] pushes [M]"
	else
		usr<<"Your not strong enough to push them!"

mob/farm/verb/Drop()
	new usr.carry(usr.loc)
	usr.overlays-=usr.carry
	view()<<"[usr] puts down the [usr.carry] they were carrying"
	usr.carry=0
	usr.verbs-=/mob/farm/verb/Drop
//race
mob/vampire/verb/Bite()
	set category="Skills"
	usr<<"This skill is still under construction"
mob/vampire/verb/Drain()
	set category="Skills"
	for(var/mob/E in get_step(usr,usr.dir))
		if(E.NPC==0)
			var/damage=(E.HP/8)
			var/miss=rand(0,10)
			if(miss==5)
				view()<<"<SPAN STYLE='color: red'>[usr]'s bite misses!!!</SPAN>"
			else
				if(damage<=0)
					view()<<"<SPAN STYLE='color: red'>[usr]'s bite doesnt even faze [E]!!!</SPAN>"
				else
					E.HP-=damage
					usr.HP+=damage
					step_away(E,usr,2)
					density=0
					view()<<"<SPAN STYLE='color: blue'>[usr] sinks their teeth into the [E] draining [damage] HP</SPAN>"
					sleep(1)
					density=1
					return
		else
			usr<<"You can't drain that!"
			return
//ALL
mob/verb/Recall()
	set category="Skills"
	view()<<"[usr] recalls"
	usr.overlays+=image('attacks.dmi',icon_state="gateopen")
	sleep(3)
	usr.loc=locate(4,7,2)
	usr.overlays-=image('attacks.dmi',icon_state="gateopen")
	usr.overlays+=image('attacks.dmi',icon_state="gateclose")
	sleep(3)
	usr.overlays-=image('attacks.dmi',icon_state="gateclose")
	view()<<"[usr] recalled"
	return
mob/verb/Portal_25MP()
	set category="Skills"
	if(usr.level>=10)
		if(usr.MP>=25)
			switch(input("Create a portal to where","Portal")in list("Bergin","Arial","Zydoc","Ice Town","Thunder Field Village","Undead City","Dark Elf Kingdom","Cancel"))
				if("Bergin")
					usr.MP-=25
					var/obj/S=new/obj/Portal
					var/obj/R=new/obj/Portal
					S.loc=(usr.loc)
					R.loc=locate(40,79,1)
					R.lastx=usr.x
					R.lasty=usr.y
					R.lastz=usr.z
					S.lastx=40
					S.lasty=79
					S.lastz=1
					sleep(1200)
					del S
					del R
					return
				if("Arial")
					usr.MP-=25
					var/obj/S=new/obj/Portal
					var/obj/R=new/obj/Portal
					S.loc=(usr.loc)
					R.loc=locate(26,25,4)
					R.lastx=usr.x
					R.lasty=usr.y
					R.lastz=usr.z
					S.lastx=26
					S.lasty=25
					S.lastz=4
					sleep(1200)
					del S
					del R
					return
				if("Zydoc")
					usr.MP-=25
					var/obj/S=new/obj/Portal
					var/obj/R=new/obj/Portal
					S.loc=(usr.loc)
					R.loc=locate(61,45,6)
					R.lastx=usr.x
					R.lasty=usr.y
					R.lastz=usr.z
					S.lastx=61
					S.lasty=45
					S.lastz=6
					sleep(1200)
					del S
					del R
					return
				if("Ice Town")
					usr.MP-=25
					var/obj/S=new/obj/Portal
					var/obj/R=new/obj/Portal
					S.loc=(usr.loc)
					R.loc=locate(49,63,13)
					R.lastx=usr.x
					R.lasty=usr.y
					R.lastz=usr.z
					S.lastx=49
					S.lasty=63
					S.lastz=13
					sleep(1200)
					del S
					del R
					return
				if("Thunder Field Village")
					usr.MP-=25
					var/obj/S=new/obj/Portal
					var/obj/R=new/obj/Portal
					S.loc=(usr.loc)
					R.loc=locate(84,57,18)
					R.lastx=usr.x
					R.lasty=usr.y
					R.lastz=usr.z
					S.lastx=84
					S.lasty=57
					S.lastz=18
					sleep(1200)
					del S
					del R
					return
				if("Undead City")
					usr.MP-=25
					var/obj/S=new/obj/Portal
					var/obj/R=new/obj/Portal
					S.loc=(usr.loc)
					R.loc=locate(48,46,23)
					R.lastx=usr.x
					R.lasty=usr.y
					R.lastz=usr.z
					S.lastx=48
					S.lasty=46
					S.lastz=23
					sleep(1200)
					del S
					del R
					return
				if("Dark Elf Kingdom")
					usr.MP-=25
					var/obj/S=new/obj/Portal
					var/obj/R=new/obj/Portal
					S.loc=(usr.loc)
					R.loc=locate(50,24,17)
					R.lastx=usr.x
					R.lasty=usr.y
					R.lastz=usr.z
					S.lastx=50
					S.lasty=24
					S.lastz=17
					sleep(1200)
					del S
					del R
					return
		else
			usr<<"You don't have enough MP."
			return
	else
		usr<<"You need to be level 10 to use this skill."
		return
//warrior
mob/Warrior/verb/Blade_Beam_10MP()
	if(usr.level>=10)
		if(usr.MP>=10)
			set category="Skills"
			var/obj/S=new/obj/Blade_Beam
			usr.MP-=10
			S.loc=(usr.loc)
			S.damage=usr.Str
			S.owner=usr
			walk(S,usr.dir,2)
			sleep(20)
			LvlCheck(usr)
			del S
			return
		else
			usr<<"You dont have enough MP!"
	else
		usr<<"You need to be level 10 to use this skill"
mob/Warrior/verb/Bash()
	set category="Skills"
	for(var/mob/E in get_step(usr,usr.dir))
		if(E.NPC==0)
			var/damage=(src.Str*2+rand(-1,3)-E.Def)
			var/miss=rand(0,2)
			if(miss==1)
				view()<<"<SPAN STYLE='color: red'>[usr] misses!!!</SPAN>"
			else
				if(damage<=0)
					view()<<"[usr]'s bash doesnt even faze [E]!"
				else
					E.HP-=damage
					view()<<"<SPAN STYLE='color: blue'>[usr] <I>BASHES</I>  the [E] for [damage] HP!</SPAN>"
					if(E.player==1)
						if(E.HP<=0)
							E<<"<I><small>You died!"
							world<<"<SPAN STYLE='color: red'><B>[E] has been killed by [usr]!</SPAN>"
							E.HP=E.MHP
							E.MP=E.MMP
							E.loc=locate(4,7,2)
							E.NPC=1
							LvlCheck(usr)
							return
					if(E.HP<=0)
						usr<<"<I><small>You killed the [E]!"
						usr<<"<I><small>You gained [E.Expg] exp and [E.gold] gold"
						usr.gold+=E.gold
						usr.Exp+=E.Expg
						LvlCheck(usr)
						E.loc=locate(1,1,1)
						Respawn(E)
						return
		else
			usr<<"You can't bash that!"
			return
mob/Warrior/verb/Combo()
	set category="Skills"
	for(var/mob/E in get_step(usr,usr.dir))
		if(usr.level>=3)
			if(E.NPC==0)
				var/damage1=(src.Str+rand(-1,3)-E.Def)
				var/miss1=rand(0,3)
				if(miss1==1)
					view()<<"<SPAN STYLE='color: red'>[usr]'s first attack misses!!!</SPAN>"
				else
					if(damage1<=0)
						view()<<"[usr]'s first attack doesnt even faze [E]!"
					else
						E.HP-=damage1
						view()<<"<SPAN STYLE='color: blue'>[usr]'s first attack damages the [E] for [damage1] HP!</SPAN>"
						if(E.player==1)
							if(E.HP<=0)
								E<<"<I><small>You died!"
								world<<"<SPAN STYLE='color: red'><B>[E] has been killed by [usr]!</SPAN>"
								E.HP=E.MHP
								E.MP=E.MMP
								E.loc=locate(4,7,2)
								E.NPC=1
								LvlCheck(usr)
								return
						if(E.HP<=0)
							usr<<"<I><small>You killed the [E]!"
							usr<<"<I><small>You gained [E.Expg] exp and [E.gold] gold"
							usr.gold+=E.gold
							usr.Exp+=E.Expg
							LvlCheck(usr)
							E.loc=locate(1,1,1)
							Respawn(E)
							return
				var/damage2=(src.Str+rand(0,4)-E.Def)
				var/miss2=rand(0,3)
				if(miss2==1)
					view()<<"<SPAN STYLE='color: red'>[usr]'s second attack misses!!!</SPAN>"
				else
					if(damage2<=0)
						view()<<"[usr]'s second attack doesnt even faze [E]!"
					else
						E.HP-=damage2
						view()<<"<SPAN STYLE='color: blue'>[usr]'s second attack damages the [E] for [damage2] HP!</SPAN>"
						if(E.player==1)
							if(E.HP<=0)
								E<<"<I><small>You died!"
								world<<"<SPAN STYLE='color: red'><B>[E] has been killed by [usr]!</SPAN>"
								E.HP=E.MHP
								E.MP=E.MMP
								E.loc=locate(4,7,2)
								E.NPC=1
								LvlCheck(usr)
								return
						if(E.HP<=0)
							usr<<"<I><small>You killed the [E]!"
							usr<<"<I><small>You gained [E.Expg] exp and [E.gold] gold"
							usr.gold+=E.gold
							usr.Exp+=E.Expg
							LvlCheck(usr)
							E.loc=locate(1,1,1)
							Respawn(E)
							return
				var/damage3=(src.Str+rand(1,5)-E.Def)
				var/miss3=rand(0,3)
				if(miss3==1)
					view()<<"<SPAN STYLE='color: red'>[usr]'s third attack misses!!!</SPAN>"
				else
					if(damage3<=0)
						view()<<"[usr]'s third attack doesnt even faze [E]!"
					else
						E.HP-=damage3
						view()<<"<SPAN STYLE='color: blue'>[usr]'s third attack damages the [E] for [damage3] HP!</SPAN>"
						if(E.player==1)
							if(E.HP<=0)
								E<<"<I><small>You died!"
								world<<"<SPAN STYLE='color: red'><B>[E] has been killed by [usr]!</SPAN>"
								E.HP=E.MHP
								E.MP=E.MMP
								E.loc=locate(4,7,2)
								E.NPC=1
								LvlCheck(usr)
								return
						if(E.HP<=0)
							usr<<"<I><small>You killed the [E]!"
							usr<<"<I><small>You gained [E.Expg] exp and [E.gold] gold"
							usr.gold+=E.gold
							usr.Exp+=E.Expg
							LvlCheck(usr)
							E.loc=locate(1,1,1)
							Respawn(E)
							return
			else
				usr<<"You can't attack that!"
				return
		else
			usr<<"You need to be level 3 to use this skill"

//thief
mob/Thief/verb/Steal(mob/M in get_step(usr,usr.dir),obj/O as obj in M)
	set category="Skills"
	var/success=rand(1,5)
	if(success==1)
		if(M.monster==1)
			if(M.item==0)
				view()<<"[usr] tried to steal from the [M] but they didnt have anything!"
			else
				O.loc=usr
				view()<<"[usr] stole and [O] from the [M]!"
		else
			usr<<"You cant steal from them!"
	else
		view()<<"[usr] tried to steal from the [M] but failed!"
mob/Thief/verb/Scan(mob/M in view())
	set category="Skills"
	if(usr.level>=3)
		usr<<"Name: [M.name]"
		usr<<"Level: [M.level]"
		usr<<"HP: [M.HP/M.MHP]"
		usr<<"MP: [M.MP/M.MMP]"
		usr<<"Str: [M.Str]"
		usr<<"Def: [M.Def]"
		usr<<"MGC: [M.Magic]"
		usr<<"SPD: [M.Speed]"
		usr<<"Gold: [M.gold]"
		usr<<"Exp: [M.Exp]"
		usr<<"Item: [M.item]"
		return
	else
		usr<<"You need to be level 3 to use this skill"
//mage
mob/Mage/verb/Fire_Ball()
	set category="Skills"
	var/obj/S=new/obj/Fire_Ball
	S.loc=(usr.loc)
	S.damage=10
	S.owner=usr
	walk(S,usr.dir,2)
	sleep(20)
	LvlCheck(usr)
	del S
	return
mob/Mage/verb/Ice_Ball_10MP()
	if(usr.level>=3)
		if(usr.MP>=10)
			set category="Skills"
			var/obj/S=new/obj/Ice_Ball
			usr.MP-=10
			S.damage=usr.Magic
			S.owner=usr
			S.loc=(usr.loc)
			walk(S,usr.dir,2)
			sleep(20)
			LvlCheck(usr)
			del S
			return
		else
			usr<<"You dont have enough MP!"
	else
		usr<<"You need to be level 3 to use this skill"
mob/Mage/verb/Quake_20MP()
	if(usr.level>=10)
		if(usr.MP>=20)
			set category="Skills"
			var/obj/S=new/obj/Quake
			usr.MP-=20
			S.damage=usr.Magic
			S.owner=usr
			S.loc=(usr.loc)
			walk(S,usr.dir,2)
			sleep(20)
			LvlCheck(usr)
			del S
			return
		else
			usr<<"You dont have enough MP!"
	else
		usr<<"You need to be level 10 to use this skill"
mob/Mage/verb/Magic_Missle_50MP()
	if(usr.level>=15)
		if(usr.MP>=50)
			set category="Skills"
			usr.MP-=50
			for(var/mob/M in view())
				if(M.monster==1)
					var/obj/S=new/obj/Magic_Missle
					S.damage=usr.Magic
					S.owner=usr
					S.loc=(usr.loc)
					walk_towards(S,M)
					sleep(20)
					LvlCheck(usr)
					del S
					return
		else
			usr<<"You dont have enough MP!"
	else
		usr<<"You need to be level 15 to use this skill"

//ninja
mob/Ninja/verb/Shuriken()
	set category="Skills"
	var/obj/S=new/obj/Shuriken
	S.damage=usr.Speed
	S.owner=usr
	S.loc=(usr.loc)
	walk(S,usr.dir,2)
	sleep(20)
	LvlCheck(usr)
	del S
	return
mob/Ninja/verb/Assassinate()
	set category="Skills"
	if(usr.level>=3)
		for(var/mob/E in get_step(usr,usr.dir))
			if(E.NPC==0)
				var/damage=(E.HP)
				var/miss=rand(0,5)
				if(miss==1)
					E.HP-=damage
					view()<<"<SPAN STYLE='color: blue'>[usr] skillfully assassinates  the [E]!</SPAN>"
					if(E.player==1)
						if(E.player==1)
							if(E.HP<=0)
								E<<"<I><small>You died!"
								world<<"<SPAN STYLE='color: red'><B>[E] has been killed by [usr]!</SPAN>"
								E.HP=E.MHP
								E.MP=E.MMP
								E.loc=locate(4,7,2)
								E.NPC=1
								LvlCheck(usr)
								return
					if(E.HP<=0)
						usr<<"<I><small>You killed the [E]!"
						usr<<"<I><small>You gained [E.Expg] exp and [E.gold] gold"
						usr.gold+=E.gold
						usr.Exp+=E.Expg
						LvlCheck(usr)
						E.loc=locate(1,1,1)
						Respawn(E)
						return
				else
					view()<<"<SPAN STYLE='color: red'>[usr] fails to assassinate the [E]!!!</SPAN>"
			else
				usr<<"You can't assassinate that!"
		return
	else
		usr<<"You need to be level 3 to use this skill"
//fairy
mob/Fairy/verb/Heal_10MP(mob/M in view())
	set category="Skills"
	if(usr.level>=3)
		if(usr.MP>=10)
			if(M.HP>=M.MHP)
				usr<<"[M] already has full health."
				return
			else
				usr.Exp+=3
				M.overlays+=image('attacks.dmi',icon_state="heal")
				M.HP+=(usr.MHP/4)
				M.MP-=10
				if(M.HP<usr.MHP)
					view()<<"[usr] heals [M] for [usr.MHP/4] HP"
				if(M.HP>=M.MHP)
					view()<<"[usr] fully heals [M]"
				sleep(10)
				M.overlays-=image('attacks.dmi',icon_state="heal")
				if(M.HP>=usr.MHP)
					M.HP=usr.MHP
				return
		else
			usr<<"You don't have enough MP."
			return
	else
		usr<<"You need to be level 3 to use this skill"
		return

mob/Fairy/verb/Heal()
	set category="Skills"
	if(usr.HP>=usr.MHP)
		usr<<"Youre already at full health."
	else
		usr.Exp+=1
		usr.overlays+=image('attacks.dmi',icon_state="heal")
		usr.HP+=10
		if(usr.HP<usr.MHP)
			usr<<"You recover 10 HP"
		if(usr.HP>=usr.MHP)
			usr<<"You fully recovered"
		sleep(10)
		usr.overlays-=image('attacks.dmi',icon_state="heal")
		if(usr.HP>=usr.MHP)
			usr.HP=usr.MHP
//archer
mob/Archer/verb/Range()
	set category="Skills"
	var/obj/S=new/obj/Arrow
	S.damage=usr.Str
	S.owner=usr
	S.loc=(usr.loc)
	walk(S,usr.dir,2)
	sleep(20)
	LvlCheck(usr)
	del S
	return
//end
proc/Skillcheck()
//for warrior
	if(usr.class=="Warrior")
		usr.verbs += /mob/Warrior/verb/Bash
		if(usr.level>=3)
			usr.verbs += /mob/Warrior/verb/Combo
		if(usr.level>=10)
			usr.verbs += /mob/Warrior/verb/Blade_Beam_10MP
//for fairy
	if(usr.class=="Cleric")
		usr.verbs += /mob/Fairy/verb/Heal
		if(usr.level>=3)
			usr.verbs += /mob/Fairy/verb/Heal_10MP
//for thief
	if(usr.class=="Thief")
		usr.verbs += /mob/Thief/verb/Steal
		if(usr.level>=3)
			usr.verbs += /mob/Thief/verb/Scan
//for ninja
	if(usr.class=="Ninja")
		usr.verbs += /mob/Ninja/verb/Shuriken
		if(usr.level>=3)
			usr.verbs+=/mob/Ninja/verb/Assassinate
//for mage
	if(usr.class=="Mage")
		usr.verbs += /mob/Mage/verb/Fire_Ball
		if(usr.level>=3)
			usr.verbs += /mob/Mage/verb/Ice_Ball_10MP
		if(usr.level>=10)
			usr.verbs += /mob/Mage/verb/Quake_20MP
		if(usr.level>=15)
			usr.verbs+= /mob/Mage/verb/Magic_Missle_50MP
//for archer
	if(usr.class=="Archer")
		usr.verbs += /mob/Archer/verb/Range
//races
	if(usr.race=="Human")
		usr.verbs+=/mob/human/verb/Craft
	if(usr.race=="Vampire")
		usr.verbs+=/mob/vampire/verb/Bite
		usr.verbs+=/mob/vampire/verb/Drain
	if(usr.race=="Dark Elf")
		usr.verbs += /mob/Warrior/verb/Bash
	if(usr.race=="Elf")
		usr.verbs += /mob/Archer/verb/Range
//crafting
mob/human/verb/Craft()
	set category="Skills"
	switch(input("What are you going to craft","Craft")in list("Weapon","Armor","Item","Cancel"))
		if("Weapon")
			switch(input("What are you going to craft","Craft")in list("Dagger","Sword","Dual Swords","Cancel"))
				if("Dagger")
					switch(alert(usr,"Crafting a Dagger will take 5 copper","You have [usr.Copper] copper","OK","Cancel"))
						if("OK")
							if(usr.Copper>=5)
								new/obj/Dagger(usr)
								usr << "You successfully crafted a Dagger!"
								usr.Copper-=5
								return
							else
								usr<<"You dont have enough materials!"

				if("Sword")
					switch(alert(usr,"Crafting a Sword will take 10 copper","You have [usr.Copper] copper","OK","Cancel"))
						if("OK")
							if(usr.Copper>=10)
								new/obj/Sword(usr)
								usr << "You successfully crafted a Sword!"
								usr.Copper-=10
								return
							else
								usr<<"You dont have enough materials!"
				if("Dual Swords")
					switch(alert(usr,"Crafting a Sword will take 10 copper and 10 Iron","You have [usr.Copper] copper and [usr.Iron] iron","OK","Cancel"))
						if("OK")
							if(usr.Copper>=10)
								if(usr.Iron>=10)
									new/obj/Dual_Swords(usr)
									usr << "You successfully crafted Dual Swords!"
									usr.Copper-=10
									usr.Iron-=10
									return
								else
									usr<<"You dont have enough materials!"
							else
								usr<<"You dont have enough materials!"
		if("Armor")
			switch(input("What are you going to craft","Craft")in list("Armor","Gloves","Boots","Shield","Cancel"))
				if("Armor")
					switch(input("What are you going to craft","Craft")in list("Mail","Armor","Cloth Mail","Cloth Armor","Leather Mail","Leather Armor","Iron Mail","Iron Armor","Steel Mail","Steel Armor","Titanium Mail","Titanium Armor","Cancel"))
						if("Mail")
							switch(alert(usr,"Crafting Mail will take 10 copper","You have [usr.Copper] copper","OK","Cancel"))
								if("OK")
									if(usr.Copper>=10)
										new/obj/Mail(usr)
										usr << "You successfully crafted some Mail!"
										usr.Copper-=10
										return
									else
										usr<<"You dont have enough materials!"
						if("Armor")
							switch(alert(usr,"Crafting Armor will take 15 copper","You have [usr.Copper] copper","OK","Cancel"))
								if("OK")
									if(usr.Copper>=15)
										new/obj/Armor(usr)
										usr << "You successfully crafted some Armor!"
										usr.Copper-=15
										return
									else
										usr<<"You dont have enough materials!"
						if("Cloth Mail")
							switch(alert(usr,"Crafting Cloth Mail will take 15 Wool","You have [usr.Wool] Wool","OK","Cancel"))
								if("OK")
									if(usr.Wool>=15)
										if(usr.level>=5)
											new/obj/Cloth_Mail(usr)
											usr << "You successfully crafted some Cloth Mail!"
											usr.Wool-=15
											return
										else
											usr<<"You need to be level 5 to craft this!"
									else
										usr<<"You dont have enough materials!"
						if("Cloth Armor")
							switch(alert(usr,"Crafting Cloth Armor will take 20 Wool","You have [usr.Wool] Wool","OK","Cancel"))
								if("OK")
									if(usr.Wool>=20)
										if(usr.level>=5)
											new/obj/Cloth_Armor(usr)
											usr << "You successfully crafted some Cloth Armor!"
											usr.Wool-=20
											return
										else
											usr<<"You need to be level 5 to craft this!"
									else
										usr<<"You dont have enough materials!"
						if("Leather Mail")
							switch(alert(usr,"Crafting Leather Mail will take 20 Leather","You have [usr.Leather] Leather","OK","Cancel"))
								if("OK")
									if(usr.Leather>=20)
										if(usr.level>=10)
											new/obj/Leather_Mail(usr)
											usr << "You successfully crafted some Leather Mail!"
											usr.Leather-=20
											return
										else
											usr<<"You need to be level 10 to craft this!"
									else
										usr<<"You dont have enough materials!"
						if("Leather Armor")
							switch(alert(usr,"Crafting Leather Armor will take 25 Leather","You have [usr.Leather] Leather","OK","Cancel"))
								if("OK")
									if(usr.Leather>=25)
										if(usr.level>=10)
											new/obj/Leather_Armor(usr)
											usr << "You successfully crafted some Leather Armor!"
											usr.Leather-=25
											return
										else
											usr<<"You need to be level 10 to craft this!"
									else
										usr<<"You dont have enough materials!"
						if("Iron Mail")
							switch(alert(usr,"Crafting Iron Mail will take 25 Iron","You have [usr.Iron] Iron","OK","Cancel"))
								if("OK")
									if(usr.Iron>=15)
										if(usr.level>=30)
											new/obj/Iron_Mail(usr)
											usr << "You successfully crafted some Iron Mail!"
											usr.Iron-=25
											return
										else
											usr<<"You need to be level 15 to craft this!"
									else
										usr<<"You dont have enough materials!"
						if("Iron Armor")
							switch(alert(usr,"Crafting Iron Armor will take 30 Iron","You have [usr.Iron] Iron","OK","Cancel"))
								if("OK")
									if(usr.Iron>=30)
										if(usr.level>=15)
											new/obj/Iron_Armor(usr)
											usr << "You successfully crafted some Iron Armor!"
											usr.Iron-=30
											return
										else
											usr<<"You need to be level 15 to craft this!"
									else
										usr<<"You dont have enough materials!"
						if("Steel Mail")
							switch(alert(usr,"Crafting Steel Mail will take 30 Steel","You have [usr.Steel] Steel","OK","Cancel"))
								if("OK")
									if(usr.Steel>=30)
										if(usr.level>=20)
											new/obj/Steel_Mail(usr)
											usr << "You successfully crafted some Steel Mail!"
											usr.Steel-=30
											return
										else
											usr<<"You need to be level 20 to craft this!"
									else
										usr<<"You dont have enough materials!"
						if("Steel Armor")
							switch(alert(usr,"Crafting Steel Armor will take 35 Steel","You have [usr.Steel] Steel","OK","Cancel"))
								if("OK")
									if(usr.Steel>=35)
										if(usr.level>=20)
											new/obj/Steel_Armor(usr)
											usr << "You successfully crafted some Steel Armor!"
											usr.Steel-=35
											return
										else
											usr<<"You need to be level 20 to craft this!"
									else
										usr<<"You dont have enough materials!"
						if("Titanium Mail")
							switch(alert(usr,"Crafting Titanium Mail will take 35 Titanium","You have [usr.Titanium] Titanium","OK","Cancel"))
								if("OK")
									if(usr.Titanium>=35)
										if(usr.level>=25)
											new/obj/Titanium_Mail(usr)
											usr << "You successfully crafted some Titanium Mail!"
											usr.Titanium-=35
											return
										else
											usr<<"You need to be level 25 to craft this!"
									else
										usr<<"You dont have enough materials!"
						if("Titanium Armor")
							switch(alert(usr,"Crafting Titanium Armor will take 40 Titanium","You have [usr.Titanium] Titanium","OK","Cancel"))
								if("OK")
									if(usr.Titanium>=40)
										if(usr.level>=25)
											new/obj/Titanium_Armor(usr)
											usr << "You successfully crafted some Titanium Armor!"
											usr.Titanium-=40
											return
										else
											usr<<"You need to be level 25 to craft this!"
									else
										usr<<"You dont have enough materials!"
				if("Gloves")
					switch(input("What are you going to craft","Craft")in list("Gloves","Gauntlets","Cancel"))
						if("Gloves")
							switch(alert(usr,"Crafting Gloves will take 5 copper","You have [usr.Copper] copper","OK","Cancel"))
								if("OK")
									if(usr.Copper>=5)
										new/obj/Gloves(usr)
										usr << "You successfully crafted some Gloves!"
										usr.Copper-=5
										return
									else
										usr<<"You dont have enough materials!"
						if("Gauntlets")
							switch(alert(usr,"Crafting Gauntlets will take 10 copper","You have [usr.Copper] copper","OK","Cancel"))
								if("OK")
									if(usr.Copper>=10)
										new/obj/Gloves(usr)
										usr << "You successfully crafted some Gauntlets!"
										usr.Copper-=10
										return
									else
										usr<<"You dont have enough materials!"
				if("Boots")
					switch(input("What are you going to craft","Craft")in list("Boots","Greaves","Cancel"))
						if("Gloves")
							switch(alert(usr,"Crafting Boots will take 5 copper","You have [usr.Copper] copper","OK","Cancel"))
								if("OK")
									if(usr.Copper>=5)
										new/obj/Boots(usr)
										usr << "You successfully crafted some Boots!"
										usr.Copper-=5
										return
									else
										usr<<"You dont have enough materials!"
						if("Gauntlets")
							switch(alert(usr,"Crafting Greaves will take 10 copper","You have [usr.Copper] copper","OK","Cancel"))
								if("OK")
									if(usr.Copper>=10)
										new/obj/Greaves(usr)
										usr << "You successfully crafted some Greaves!"
										usr.Copper-=10
										return
									else
										usr<<"You dont have enough materials!"
				if("Shield")
					switch(input("What are you going to craft","Craft")in list("Shield","Padded Shield","Cancel"))
						if("Shield")
							switch(alert(usr,"Crafting a Shield will take 5 copper","You have [usr.Copper] copper","OK","Cancel"))
								if("OK")
									if(usr.Copper>=5)
										new/obj/Shield(usr)
										usr << "You successfully crafted a Shield!"
										usr.Copper-=5
										return
									else
										usr<<"You dont have enough materials!"
						if("Padded Shield")
							switch(alert(usr,"Crafting a Padded Shield will take 5 copper and 5 leather","You have [usr.Copper] copper","OK","Cancel"))
								if("OK")
									if(usr.Copper>=5)
										if(usr.Leather>=5)
											new/obj/Padded_Shield(usr)
											usr << "You successfully crafted a Padded Shield!"
											usr.Copper-=5
											usr.Leather-=5
											return
										else
											usr<<"You dont have enough materials!"
									else
										usr<<"You dont have enough materials!"
		if("Item")
			switch(input("What are you going to craft","Craft")in list("Hi-Potion","Hi-Ether","Remedy","Cancel"))
				if("Hi-Potion")
					usr.potion=0
					var/obj/O
					for(O in usr.contents)
						if(O.name=="Potion")
							usr.potion+=1
					switch(alert(usr,"Crafting a Hi-Potion will take 2 Potions","You have [usr.potion] Potions","OK","Cancel"))
						if("OK")
							if(usr.potion>=2)
								usr.potion-=2
								new/obj/Hi_Potion(usr)
								usr << "You successfully crafted a Hi-Potion!"
								return
							else
								usr<<"You dont have enough materials!"
				if("Hi-Ether")
					usr.ether=0
					var/obj/O
					for(O in usr.contents)
						if(O.name=="Ether")
							usr.ether+=1
					switch(alert(usr,"Crafting a Hi-Ether will take 2 Ethers","You have [usr.ether] Ethers","OK","Cancel"))
						if("OK")
							if(usr.ether>=2)
								usr.ether-=2
								new/obj/Hi_Ether(usr)
								usr << "You successfully crafted a Hi-Ether!"
								return
							else
								usr<<"You dont have enough materials!"
				if("Remedy")
					switch(alert(usr,"Crafting a Remedy will take 1 Potion and 1 Ether","You have [usr.potion] Potions and [usr.ether] Ethers","OK","Cancel"))
						if("OK")
							if(usr.ether>=1)
								if(usr.potion>=1)
									usr.ether-=1
									usr.potion-=1
									new/obj/Remedy(usr)
									usr << "You successfully crafted a Remedy!"
									return
								else
									usr<<"You dont have enough materials!"
							else
								usr<<"You dont have enough materials!"