obj
	Door_Outside
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(3)
				if(usr.hascoins==2)
					if(usr.skills==1)
						switch(input("What would you like to do?","Door")in list("Enter Door"))
							if("Enter Door")
								usr.loc=locate(45,79,1)
					else
						usr<<"You should talk to the Old Man first."
						usr<<"At least about Skills and Inventory."
				else
					usr<<"You should talk to the Old Man first."
					usr<<"At least about Skills and Inventory."
	Door_Inside
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(5,2,2)

	Bank_Door
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.z==1)
							usr.location="bergin"
							usr.loc=locate(29,2,2)
							return
						if(usr.z==4)
							usr.location="arial"
							usr.loc=locate(29,2,2)
							return
						if(usr.z==6)
							usr.location="zydoc"
							usr.loc=locate(29,2,2)
							return
						if(usr.z==13)
							usr.location="ice"
							usr.loc=locate(29,2,2)
							return
	Door
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.location=="bergin")
							usr.loc=locate(39,75,1)
							return
						if(usr.location=="arial")
							usr.loc=locate(19,28,4)
							return
						if(usr.location=="zydoc")
							usr.loc=locate(45,50,6)
							return
						if(usr.location=="ice")
							usr.loc=locate(55,65,13)
							return

	Shop_Door
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.z==1)
							usr.location="bergin"
							usr.loc=locate(53,2,2)
							return
						if(usr.z==4)
							usr.location="arial"
							usr.loc=locate(53,2,2)
							return
						if(usr.z==6)
							usr.location="zydoc"
							usr.loc=locate(53,2,2)
							return
						if(usr.z==13)
							usr.location="ice"
							usr.loc=locate(53,2,2)
							return
	Exit_Shop
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.location=="bergin")
							usr.loc=locate(55,70,1)
							return
						if(usr.location=="arial")
							usr.loc=locate(30,19,4)
							return
						if(usr.location=="zydoc")
							usr.loc=locate(49,47,6)
							return
						if(usr.location=="ice")
							usr.loc=locate(61,65,13)
							return
	Ship_Door
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.y==59)
							usr.loc=locate(72,2,2)
							usr.location="bergin"
							return
						if(usr.y==27)
							usr.loc=locate(72,2,2)
							usr.location="arial"
							return
						if(usr.y==31)
							usr.loc=locate(72,2,2)
							usr.location="desert"
							return
						if(usr.z==6)
							usr.loc=locate(72,2,2)
							usr.location="zydoc"
							return
						if(usr.z==9)
							usr.loc=locate(72,2,2)
							usr.location="volcano"
							return
	Ship_Door_Out
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.location=="bergin")
							usr.loc=locate(49,59,4)
							return
						if(usr.location=="arial")
							usr.loc=locate(35,27,4)
							return
						if(usr.location=="desert")
							usr.loc=locate(62,31,4)
							return
						if(usr.location=="zydoc")
							usr.loc=locate(80,47,6)
							return
						if(usr.location=="volcano")
							usr.loc=locate(60,81,9)
							return
	Item_Shop
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.z==1)
							usr.location="bergin"
							usr.loc=locate(95,2,2)
							return
						if(usr.z==4)
							usr.location="arial"
							usr.loc=locate(95,2,2)
							return
						if(usr.z==6)
							usr.location="zydoc"
							usr.loc=locate(95,2,2)
							return
						if(usr.z==13)
							usr.location="ice"
							usr.loc=locate(95,2,2)
							return
	Item_Shop_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.location=="bergin")
							usr.loc=locate(51,75,1)
							return
						if(usr.location=="arial")
							usr.loc=locate(20,18,4)
							return
						if(usr.location=="zydoc")
							usr.loc=locate(41,47,6)
							return
						if(usr.location=="ice")
							usr.loc=locate(55,70,13)
							return
	Niblet_Ranch
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.z==1)
							usr.location="bergin"
							usr.loc=locate(46,2,5)
							return
						if(usr.z==4)
							usr.location="arial"
							usr.loc=locate(46,2,5)
							return
						if(usr.z==6)
							usr.location="zydoc"
							usr.loc=locate(46,2,5)
							return
	Exit_Ranch
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						if(usr.location=="bergin")
							usr.loc=locate(28,35,4)
							return
						if(usr.location=="arial")
							usr.loc=locate(28,35,4)
							return
						if(usr.location=="zydoc")
							usr.loc=locate(28,35,4)
							return
	Trainer
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(29,19,2)
	Trainer_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(37,55,6)
	Player_House
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				usr<<"Player houses are still under construction"
	Locked_Door
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				usr<<"This door is locked!"
	Quest_House
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(73,21,2)
	Quest_House_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(79,56,6)
	Xadins_House
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(51,19,2)
	Xadins_House_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(30,7,4)
	Rosas_House
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(92,23,2)
	Rosas_House_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(90,58,18)
	Elemental_Arms_Shop
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(27,46,2)
	Elemental_Arms_Shop_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(49,47,6)
	Furniture_Store
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(5,50,2)
	Furniture_Store_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(61,70,13)
	Elven_Weapons
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(27,34,2)
	Elven_Weapons_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(69,31,17)
	Elven_Items
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(20,63,2)
	Elven_Items_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(55,31,17)
	Elven_Bank
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(33,63,2)
	Elven_Bank_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(62,31,17)
	Elven_Witch
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(5,63,2)
	Elven_Witch_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(14,82,17)
	Farmer_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(51,52,20)
	General_Store
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(61,63,2)
	General_Store_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(43,29,6)
//AREAS
area
	Cave_entrance
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(16,23,3)
	Cave_exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(48,32,1)
	cave_exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(51,79,4)
	cave_entrance
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(69,14,3)
	Zydoc_Caves
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(45,12,7)
				M.see_in_dark=3
	Zydoc_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(49,86,6)
				M.see_in_dark=0
	Volcano
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(19,9,8)
	Volcano_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(56,84,9)
	Ice_Cavern
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(50,2,14)
	Ice_Cavern_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(45,20,13)
	Zydoc_End
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(94,usr.y,11)
	Zydoc_Land
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(7,usr.y,6)
	Forest_End
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(7,usr.y,11)
	Forest_Land
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(99,usr.y,12)
	Ice_End
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,7,11)
	Ice_Land
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,99,13)
	Water_End
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,7,11)
	Water_Land
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				if(M.swim==1)
					M.loc=locate(usr.x,7,11)
				else
					M<<"You need to know how to swim"
	Dark_Elf_KD
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,6,17)
	Dark_Elf_KD_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,94,12)
	Mine
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(27,11,16)
	Mine_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(28,88,7)
	Tunder_Path
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,7,15)
	Thunder_Path_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,94,11)
	Tunder_Field
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,7,18)
	Thunder_Field_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,94,15)
	Scorpion_Cave
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(69,10,19)
	Scorpion_Cave_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(16,70,18)
	Arena
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(57,35,2)
	Arena_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(41,35,6)
	Battle_Area
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(86,37,2)
	Battle_Area_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(58,45,2)
	Barn1
		Entered(mob/You/M)
			sleep(8)
			M.loc=locate(20,2,21)
	Barn1_Exit
		Entered(mob/You/M)
			sleep(8)
			M.loc=locate(8,12,20)
	Barn2
		Entered(mob/You/M)
			sleep(8)
			M.loc=locate(48,2,21)
	Barn2_Exit
		Entered(mob/You/M)
			sleep(8)
			M.loc=locate(22,12,20)
	Barn3
		Entered(mob/You/M)
			sleep(8)
			M.loc=locate(76,2,21)
	Barn3_Exit
		Entered(mob/You/M)
			sleep(8)
			M.loc=locate(36,12,20)
	Farm_Area
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(6,49,20)
	Farm_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(94,56,18)
	South_Farm_Area
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,7,20)
	South_Farm_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,94,22)
	Vamp_City
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,94,23)
	Vamp_City_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,22,22)
	Skeleton_Area
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(8,usr.y,24)
	Skeleton_Area_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(94,usr.y,23)
	ArchAngel_Area
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,92,25)
	Archangel_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(usr.x,8,23)
	Ghoul_Area
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(92,usr.y,26)
	Ghoul_Area_Exit
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(8,usr.y,23)