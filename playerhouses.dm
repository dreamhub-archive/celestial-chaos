turf
	Player_House1
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH1)
							usr.loc=locate(6,2,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH1==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH1=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH1] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH1]"
						return
					if("Owner Options")
						if(PH1==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH1=0
									return
						else
							usr<<"You dont own this house!"

	Player_House1_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(21,13,4)
	Player_House2
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH2)
							usr.loc=locate(28,2,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH2==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH2=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH2] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH2]"
						return
					if("Owner Options")
						if(PH2==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.house=0
									usr.gold+=10000
									world<<"[usr] has put [src] up for sale!"
									PH2=0
									return
						else
							usr<<"You dont own this house!"


	Player_House2_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(30,12,4)
	Player_House3
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH3)
							usr.loc=locate(48,2,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH3==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH3=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH3] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH3]"
						return
					if("Owner Options")
						if(PH3==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.house=0
									usr.gold+=10000
									world<<"[usr] has put [src] up for sale!"
									PH3=0
									return
						else
							usr<<"You dont own this house!"

	Player_House3_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(51,34,6)
	Player_House4
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH4)
							usr.loc=locate(68,2,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH4==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH4=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH4] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH4]"
						return
					if("Owner Options")
						if(PH4==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.house=0
									usr.gold+=10000
									world<<"[usr] has put [src] up for sale!"
									PH1=4
									return
						else
							usr<<"You dont own this house!"

	Player_House4_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(57,34,6)
	Player_House5
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH5)
							usr.loc=locate(88,2,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH5==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH5=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH5] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH5]"
						return
					if("Owner Options")
						if(PH5==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.house=0
									usr.gold+=10000
									world<<"[usr] has put [src] up for sale!"
									PH5=0
									return
						else
							usr<<"You dont own this house!"

	Player_House5_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(65,34,6)
	Player_House6
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH6)
							usr.loc=locate(6,32,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH6==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH6=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH6] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH6]"
						return
					if("Owner Options")
						if(PH6==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.house=0
									usr.gold+=10000
									world<<"[usr] has put [src] up for sale!"
									PH6=0
									return
						else
							usr<<"You dont own this house!"

	Player_House6_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(57,29,6)
	Player_House7
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH7)
							usr.loc=locate(28,32,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH7==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH7=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH7] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH7]"
						return
					if("Owner Options")
						if(PH7==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH7=0
									return
						else
							usr<<"You dont own this house!"

	Player_House7_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(65,29,6)
	Player_House8
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH8)
							usr.loc=locate(48,32,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH8==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH8=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH8] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH8]"
						return
					if("Owner Options")
						if(PH8==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH8=0
									return
						else
							usr<<"You dont own this house!"

	Player_House8_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(71,29,6)
	Player_House9
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH9)
							usr.loc=locate(68,32,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH9==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH9=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH9] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH9]"
						return
					if("Owner Options")
						if(PH9==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH9=0
									return
						else
							usr<<"You dont own this house!"

	Player_House9_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(38,80,13)
	Player_House10
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH10)
							usr.loc=locate(88,32,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH10==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH10=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH10] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH10]"
						return
					if("Owner Options")
						if(PH10==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH10=0
									return
						else
							usr<<"You dont own this house!"

	Player_House10_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(44,80,13)
	Player_House11
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH11)
							usr.loc=locate(6,59,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH11==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH11=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH11] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH11]"
						return
					if("Owner Options")
						if(PH11==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH11=0
									return
						else
							usr<<"You dont own this house!"

	Player_House11_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(38,75,13)
	Player_House12
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH12)
							usr.loc=locate(28,59,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH12==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH12=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH12] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH12]"
						return
					if("Owner Options")
						if(PH12==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH12=0
									return
						else
							usr<<"You dont own this house!"

	Player_House12_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(44,75,13)
	Player_House13
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH13)
							usr.loc=locate(48,59,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH13==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH13=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH13] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH13]"
						return
					if("Owner Options")
						if(PH13==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH13=0
									return
						else
							usr<<"You dont own this house!"

	Player_House13_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(38,70,13)
	Player_House14
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH14)
							usr.loc=locate(68,59,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH14==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH14=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH14] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH14]"
						return
					if("Owner Options")
						if(PH14==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH14=0
									return
						else
							usr<<"You dont own this house!"

	Player_House14_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(44,70,13)
	Player_House15
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door","Buy House 	 10000g","Owner Options","View Owner"))
					if("Enter Door")
						if(usr.name==PH15)
							usr.loc=locate(88,59,10)
							return
						else
							usr<<"You must be accompanied by the owner to get inside."
							return
						return
					if("Buy House 	 10000g")
						if(PH15==0)
							if(usr.house==0)
								if(usr.gold>=10000)
									usr.house=1
									usr.gold-=10000
									PH15=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a house!"
						else
							usr<<"[PH15] already owns this house!"
							return
						return
					if("View Owner")
						usr<<"House owner: [PH15]"
						return
					if("Owner Options")
						if(PH15==usr.name)
							switch(input("What would you like to do?","Your House")in list("Set Users","Name House","Sell House","Cancel"))
								if("Set Users")
									usr<<"This feature isnt currently up"
									return
								if("Name House")
									src.name=input("Name your house or put a message on door!","House Name",src.name)
									return
								if("Sell House")
									usr.gold+=10000
									usr.house=0
									world<<"[usr] has put [src] up for sale!"
									PH15=0
									return
						else
							usr<<"You dont own this house!"

	Player_House15_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","Door")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(38,65,13)
	Player_Shop1
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","[src]")in list("Enter Door","Buy Shop 	 50000g","Owner Options","View Owner"))
					if("Enter Door")
						usr.loc=locate(6,84,10)
						return
					if("Buy Shop 	 50000g")
						if(PS1==0)
							if(usr.shop==0)
								if(usr.gold>=50000)
									usr.gold-=50000
									usr.shop=1
									PS1=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a shop!"

						else
							usr<<"[PS1] already owns this shop!"
							return
						return
					if("View Owner")
						usr<<"Shop owner: [PS1]"
						return
					if("Owner Options")
						if(PS1==usr.name)
							switch(input("What would you like to do?","Your Shop")in list("Name Shop","Sell Shop","Cancel"))
								if("Name Shop")
									src.name=input("Name your shop or put a message on door!","Shop Name",src.name)
									return
								if("Sell Shop")
									usr.shop=0
									usr.gold+=50000
									world<<"[usr] has put [src] up for sale!"
									PS1=0
									return
						else
							usr<<"You dont own this shop!"

	Player_Shop1_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","src")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(37,51,6)
	Player_Shop2
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","[src]")in list("Enter Door","Buy Shop 	 50000g","Owner Options","View Owner"))
					if("Enter Door")
						usr.loc=locate(28,84,10)
						return
					if("Buy Shop 	 50000g")
						if(PS2==0)
							if(usr.shop==0)
								if(usr.gold>=50000)
									usr.gold-=50000
									usr.shop=1
									PS2=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a shop!"

						else
							usr<<"[PS2] already owns this shop!"
							return
						return
					if("View Owner")
						usr<<"Shop owner: [PS2]"
						return
					if("Owner Options")
						if(PS2==usr.name)
							switch(input("What would you like to do?","Your Shop")in list("Name Shop","Sell Shop","Cancel"))
								if("Name Shop")
									src.name=input("Name your shop or put a message on door!","Shop Name",src.name)
									return
								if("Sell Shop")
									usr.gold+=50000
									usr.shop=0
									world<<"[usr] has put [src] up for sale!"
									PS2=0
									return
						else
							usr<<"You dont own this shop!"

	Player_Shop2_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","src")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(24,31,4)
	Player_Shop3
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","[src]")in list("Enter Door","Buy Shop 	 50000g","Owner Options","View Owner"))
					if("Enter Door")
						usr.loc=locate(48,84,10)
						return
					if("Buy Shop 	 50000g")
						if(PS3==0)
							if(usr.shop==0)
								if(usr.gold>=50000)
									usr.gold-=50000
									usr.shop=1
									PS3=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a shop!"
						else
							usr<<"[PS3] already owns this shop!"
							return
						return
					if("View Owner")
						usr<<"Shop owner: [PS3]"
						return
					if("Owner Options")
						if(PS3==usr.name)
							switch(input("What would you like to do?","Your Shop")in list("Name Shop","Sell Shop","Cancel"))
								if("Name Shop")
									src.name=input("Name your shop or put a message on door!","Shop Name",src.name)
									return
								if("Sell Shop")
									usr.gold+=50000
									usr.shop=0
									world<<"[usr] has put [src] up for sale!"
									PS3=0
									return
						else
							usr<<"You dont own this shop!"

	Player_Shop3_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","src")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(44,65,13)
	Player_Shop4
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","[src]")in list("Enter Door","Buy Shop 	 50000g","Owner Options","View Owner"))
					if("Enter Door")
						usr.loc=locate(68,84,10)
						return
					if("Buy Shop 	 50000g")
						if(PS4==0)
							if(usr.shop==0)
								if(usr.gold>=50000)
									usr.gold-=50000
									usr.shop=1
									PS4=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a shop!"
						else
							usr<<"[PS4] already owns this shop!"
							return
						return
					if("View Owner")
						usr<<"Shop owner: [PS4]"
						return
					if("Owner Options")
						if(PS4==usr.name)
							switch(input("What would you like to do?","Your Shop")in list("Name Shop","Sell Shop","Cancel"))
								if("Name Shop")
									src.name=input("Name your shop or put a message on door!","Shop Name",src.name)
									return
								if("Sell Shop")
									usr.gold+=50000
									usr.shop=0
									world<<"[usr] has put [src] up for sale!"
									PS4=0
									return
						else
							usr<<"You dont own this shop!"

	Player_Shop4_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","src")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(76,59,18)
	Player_Shop5
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Check()
				set src in oview(1)
				switch(input("What would you like to do?","[src]")in list("Enter Door","Buy Shop 	 50000g","Owner Options","View Owner"))
					if("Enter Door")
						usr.loc=locate(88,84,10)
						return
					if("Buy Shop 	 50000g")
						if(PS5==0)
							if(usr.shop==0)
								if(usr.gold>=50000)
									usr.gold-=50000
									usr.shop=1
									PS5=usr.name
									world<<"[usr] is now the proud owner of [src]"
									return
								else
									usr<<"You dont have enough gold"
									return
							else
								usr<<"You already own a shop!"
						else
							usr<<"[PS5] already owns this shop!"
							return
						return
					if("View Owner")
						usr<<"Shop owner: [PS5]"
						return
					if("Owner Options")
						if(PS5==usr.name)
							switch(input("What would you like to do?","Your Shop")in list("Name Shop","Sell Shop","Cancel"))
								if("Name Shop")
									src.name=input("Name your shop or put a message on door!","Shop Name",src.name)
									return
								if("Sell Shop")
									usr.gold+=50000
									usr.shop=0
									world<<"[usr] has put [src] up for sale!"
									PS5=0
									return
						else
							usr<<"You dont own this shop!"

	Player_Shop5_Exit
		icon = 'turf.dmi'
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				switch(input("What would you like to do?","src")in list("Enter Door"))
					if("Enter Door")
						usr.loc=locate(58,25,17)