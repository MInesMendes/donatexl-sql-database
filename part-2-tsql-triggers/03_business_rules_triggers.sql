/* Exercise 1 - Insert Trigger
It is not possible to have more than one promotion for the same store with time overlap. */

Create or Alter Trigger time_overlap_insert
On PROMOTIONS
After insert
As
Begin

Declare @TotalInserts int
Declare @NrDeleted int

	Delete PROMOTIONS 
	From inserted I
	Where I.IDPROMOTION = PROMOTIONS.IDPROMOTION AND exists(Select IDSTORE, STARTDATE, ENDDATE 
				From PROMOTIONS P
				Where I.IDPROMOTION != P.IDPROMOTION 
				AND (I.IDSTORE = P.IDSTORE) 
				And (P.ENDDATE > I.STARTDATE And P.STARTDATE < I.ENDDATE))

	Set @NrDeleted = @@ROWCOUNT
		Set @TotalInserts = (Select COUNT(*) From Inserted)

		If @NrDeleted < @Totalinserts
			Print cast((@TotalInserts - @NrDeleted) as nvarchar(10)) + ' row(s) inserted, because they follow the rule from exercise 1.'

		If @NrDeleted > 0
			Print 'There are (' + cast((@NrDeleted) as nvarchar(5)) + ' rows) that have time overlap, so they do not follow the rule from
			exercise 1 and thus were not inserted.'
End
Go

-- Exercise 1 - Update Trigger
Create or Alter Trigger time_overlap_update
On PROMOTIONS
Instead of Update
As
Begin

	Declare @TotalUpdates int
	Declare @NrUpdates int

		Update PROMOTIONS
		Set IDSTORE = I.IDSTORE, STARTDATE = I.STARTDATE, ENDDATE = I.ENDDATE, TYPEOFPROMOTION = I.TYPEOFPROMOTION,
			STARTINGPRICE = I.STARTINGPRICE, FINALPRICE = I.FINALPRICE, PRICEREDUCTIONPERDAY = I.PRICEREDUCTIONPERDAY
		From inserted I, PROMOTIONS
		Where I.IDPROMOTION = PROMOTIONS.IDPROMOTION AND exists(Select IDSTORE, STARTDATE, ENDDATE 
				From PROMOTIONS P
				Where I.IDPROMOTION <> P.IDPROMOTION 
				AND (I.IDSTORE = P.IDSTORE)
				AND NOT(P.ENDDATE > I.STARTDATE and P.STARTDATE < I.ENDDATE))

	Set @NrUpdates = @@ROWCOUNT
	Set @TotalUpdates = (select count(*) from Inserted)

	If @NrUpdates > 0
		Print cast(@NrUpdates as nvarchar(10)) + ' row(s) updated, because there was not any overlap with other promotions.'

	If @TotalUpdates > @NrUpdates
		Print 'There are (' + cast((@TotalUpdates - @NrUpdates) as nvarchar(5)) + 
		' rows) that have promotions that overlap with others, thus were not updated.'

End
Go

-- Exercises 3, 4 and 5 - only inserts
Create or Alter Trigger triggers_items_insert
On ITEMS
After Insert
As
Begin
		/* Ex 4:In items, if Use is equal to "Resell" then Destination Store, Price, Premium, Subcategory and Category cannot be NULL. 
		If Use is equal to "Reuse" then Social Project cannot be NULL. */

		Declare @TotalInserts int
		Declare @NumDeleted_ex4 int

		Set @TotalInserts = (select COUNT(*) from inserted)

		Print '          Exercise 4 - Insert'
		Print 'You are trying to insert ' + cast(( @TotalInserts) as nvarchar(5)) + ' row(s).'

		DELETE ITEMS
		FROM inserted i, stores s1, stores s2, containers c, WAREHOUSES w
		WHERE ITEMS.IDITEM = i.IDITEM and ((ITEMS.IDSocialProject IS Null and i.[USE] = 'Reuse') or
		(i.[Use] = 'Resell' 
		   and 
		   ((i.PREMIUM IS Null) 
           or (i.PRICE IS Null)
           or (i.IDSubcategory IS Null)
           or (i.IDCATEGORY IS Null)
           or (i.IDDESTINATIONSTORE IS Null))))

		Set @NumDeleted_ex4 = @@ROWCOUNT

		If @TotalInserts = @NumDeleted_ex4
			Print 'Nothing was inserted because the rule from exercise 4 was not respected.'

		If @NumDeleted_ex4 < @TotalInserts	
			Print 'After the checking if the rule in exercise 4 is respected, there were '+ cast((@TotalInserts - @NumDeleted_ex4) as nvarchar(10)) + 
			' row(s) inserted.'
		
		If @NumDeleted_ex4 > 0
			Print 'There are ' + cast(( @NumDeleted_ex4) as
		nvarchar(5)) + ' rows that do not respect the rule in exercise 4, thus were not inserted.'
		
		If @NumDeleted_ex4 < @TotalInserts
		Begin
		
		/* Ex 3: Premium stores can only have premium items. Regular stores can only have regular items. This means that whenever a new row is 
		inserted in the ITEMS table, if it references a STORE, it must be a viable store (i.e., if the ITEM is PREMIUM the STORE 
		must also be PREMIUM; if the ITEM is not PREMIUM the STORE must be REGULAR). */

		Print 'There are ' + cast((@TotalInserts - @NumDeleted_ex4) as nvarchar(10)) + ' row(s) left from the previous check.'
		Print '          Exercise 3 - Insert
		'

		Declare @NumDeleted_ex3 int
		
			Delete ITEMS
			From inserted i, stores s
			Where ITEMS.IDITEM = i.IDITEM and s.idstore = i.iddestinationstore 
			and(((i.premium = 1) and s.STORETYPE = 'Regular') or ((i.premium = 0) and s.STORETYPE = 'Premium'))

			Set @NumDeleted_ex3 = @@ROWCOUNT

			If @TotalInserts = @NumDeleted_ex3
				Print 'Nothing was inserted because the rule from exercise 3 was not respected.'

			If @TotalInserts > @NumDeleted_ex3
				Print 'There were ' + cast((@TotalInserts - (@NumDeleted_ex3 + @NumDeleted_ex4)) as
				nvarchar(5)) + ' row(s) that respect the rule from exercise 3, thus were inserted.'

			If @NumDeleted_ex3 >0
				Print 'There were ' + cast((@NumDeleted_ex3) as
				nvarchar(5)) + ' row(s) that do not respect the rule from exercise 3, thus were not inserted.'
		End	

		/*Ex 5: It will be necessary to develop a rule such that the store where the item is placed to sell (Destination Store) must belong to the 
		same NDC of the container (or store) where it was deposited.*/

		If @NumDeleted_ex3 + @NumDeleted_ex4 < @TotalInserts 
		Begin

		Print 'There are ' + cast((@TotalInserts - (@NumDeleted_ex3 + @NumDeleted_ex4)) as nvarchar(10)) + ' row(s) left from the previous check.'
		Print '          Exercise 5 - Insert
		'

		Declare @NumDeleted_ex5 int

		Delete ITEMS
		From inserted i, stores s1, stores s2, containers c, WAREHOUSES w    --s1 is the origin store and s2 is the destination store
		Where ITEMS.IDITEM = i.IDITEM 
		and i.IDDESTINATIONSTORE = s2.IDSTORE and 
		((s2.IDNDC <> s1.IDNDC and i.IDORIGIN=s1.IDSTORE) or (s2.IDNDC <> w.IDNDC and c.IDWAREHOUSE=w.IDWAREHOUSE 
		and i.IDORIGIN=c.IDCONTAINER))

		Set @NumDeleted_ex5 = @@ROWCOUNT

		If @TotalInserts = @NumDeleted_ex5
		Print 'Nothing was inserted because the rule from exercise 5 was not respected.'

		If @TotalInserts > @NumDeleted_ex5
			Print 'There were ' + cast((@TotalInserts - (@NumDeleted_ex3 + @NumDeleted_ex4 + @NumDeleted_ex5)) as
			nvarchar(5)) + ' row(s) that respect the rule from exercise 5, thus were inserted.'

		If @NumDeleted_ex5 > 0
		Print 'There are ' + cast((@NumDeleted_ex5) as nvarchar(5)) + ' rows that do not respect the rule from exercise 5, thus were not inserted.'
	End
End 
Go

--Updates from exercises 3,4 and 5
Create or Alter Trigger trigger_items_updates2
on Items
Instead of Update
as
Begin

	Print 'Update attempts from exercises 4, 3 and 5 (checked in this order):'
	Declare @TtlupdatesReuse int
	Declare @NumUpdatedReuse int
	Declare @TltupdatesResell int
	Declare @NumUpdatedResell int

		If exists (select 1 from inserted i where i.[USE]='Reuse')
		Begin
			UPDATE ITEMS
			Set IDSIZE = i.IDSIZE, IDORIGIN = i.IDORIGIN, IDSOCIALPROJECT = i.IDSOCIALPROJECT, 
			IDCATEGORY = i.IDCATEGORY, IDSUBCATEGORY = i.IDSUBCATEGORY, IDDESTINATIONSTORE = i.IDDESTINATIONSTORE,
			DATE_OF_ENTRANCE_IN_NDC = i.DATE_OF_ENTRANCE_IN_NDC, DATE_OF_EXIT_FROM_THE_NDC = i.DATE_OF_EXIT_FROM_THE_NDC,
			DATE_OF_SALE = i.DATE_OF_SALE,
			[USE] = i.[USE], PRICE = i.PRICE,
			PREMIUM = i.PREMIUM, BRAND = i.BRAND, SEASON = i.SEASON,
			PRICEOFSALE =  i.PRICEOFSALE
			From inserted i, stores s, stores s2-- s2 store origin  ; s destination store
			Where ITEMS.IDITEM = i.IDITEM and
		/* Ex 4: In items, if Use is equal to "Resell" then Destination Store, Price, Premium, Subcategory and Category cannot be NULL. If Use 
		is equal to "Reuse" then Social Project cannot be NULL. */
				(i.IDSocialProject IS not Null and i.[USE] = 'Reuse')

		Set @NumUpdatedReuse = @@ROWCOUNT
		Set @TtlupdatesReuse = (select COUNT(*) from inserted where inserted.[USE]='Reuse')

		If @NumUpdatedReuse > 0
			Print cast((@NumUpdatedReuse) as nvarchar(10)) + ' row(s) updated because they follow the rules from exercises 3, 4 and 5.'

		If  @TtlupdatesReuse > @NumUpdatedReuse
			Print 'There are (' + cast((@TtlupdatesReuse - @NumUpdatedReuse) as
			nvarchar(5)) + ' rows) that were not updated, because they do not respect the rules from exercises 3, 4 and 5.'

		End


		If exists(select 1 from inserted i where i.[USE]='Resell')
		Begin
			UPDATE ITEMS
			Set IDSIZE = i.IDSIZE, IDORIGIN = i.IDORIGIN, IDSOCIALPROJECT = i.IDSOCIALPROJECT, 
			IDCATEGORY = i.IDCATEGORY, IDSUBCATEGORY = i.IDSUBCATEGORY, IDDESTINATIONSTORE = i.IDDESTINATIONSTORE,
			DATE_OF_ENTRANCE_IN_NDC = i.DATE_OF_ENTRANCE_IN_NDC, DATE_OF_EXIT_FROM_THE_NDC = i.DATE_OF_EXIT_FROM_THE_NDC,
			DATE_OF_SALE = i.DATE_OF_SALE,
			[USE] = i.[USE], PRICE = i.PRICE,
			PREMIUM = i.PREMIUM, BRAND = i.BRAND, SEASON = i.SEASON
			From inserted i, stores s  -- s2 store origin  ; s destination store
			Where ITEMS.IDITEM = i.IDITEM and
			i.[Use] ='Resell' and 
			i.PREMIUM IS not Null  
			and i.PRICE IS not Null
			and i.IDSUBCATEGORY IS not Null
			and i.IDDESTINATIONSTORE IS not Null 
			and i.IDCATEGORY IS not Null 
			and s.idstore = i.iddestinationstore 

		 /* Ex 3:Premium stores can only have premium items. Regular stores can only have regular items. This must also be implemented 
		 when the store referenced by an ITEM is changed (UPDATE).*/

			and ((i.premium = 0 and s.STORETYPE = 'Regular') or (i.premium = 1 and s.STORETYPE = 'Premium'))

		 /* Ex 5: The store where the item is placed to sell must belong to the same NDC of the container (or store) where it was deposited.*/

			and ((s.IDNDC in (select s2.IDNDC from inserted d, STORES s2 where d.IDORIGIN=s2.IDSTORE)) 
			or (s.IDNDC in (select  w.IDNDC from inserted i, CONTAINERS c, WAREHOUSES w where c.IDWAREHOUSE=w.IDWAREHOUSE and i.IDORIGIN=c.IDCONTAINER)))
	
		Set @NumUpdatedResell = @@ROWCOUNT
		Set @TltupdatesResell = (select COUNT(*) from inserted where inserted.[USE]='Resell')

		If @NumUpdatedResell > 0
		Print cast((@NumUpdatedResell) as nvarchar(10)) + ' row(s) updated because they follow the rules from exercises 3, 4 and 5.'

		If  @TltupdatesResell > @NumUpdatedResell
		Print 'There are (' + cast((@TltupdatesResell - @NumUpdatedResell) as
		nvarchar(5)) + ' rows) that were not updated, because they do not respect the rules from exercises 3, 4 and 5.'
		
		End
End
Go

--Exercise 2: Update
Create or Alter Trigger TriggerRule2_2
on Items
After Update
As
	Begin
	If exists (Select 1 From inserted i Where i.[USE]='Resell')
		Begin
		If exists(select 1 from inserted i where i.IDITEM in (select PROMOITEMS.IDITEM from PROMOITEMS))
		-- Case when the item to be updated is in the Promotions table
		Begin

	Declare @TotalUpdates int
	Declare @NrUpdates int

	Update items
	Set DATE_OF_SALE = i.Date_of_sale,
		PRICEOFSALE = 
		Case when p.typeofpromotion = 'CountDown' and i.DATE_OF_SALE > p.STARTDATE and i.DATE_OF_SALE < p.ENDDATE  then
				Case when p.STARTINGPRICE - (cast(i.DATE_OF_SALE - p.startdate as int)*p.pricereductionperday) > p.FINALPRICE then
					p.STARTINGPRICE - (cast(i.DATE_OF_SALE - p.startdate as int)*p.pricereductionperday)

				Else p.FINALPRICE End

			When p.typeofpromotion = 'Regular' and i.DATE_OF_SALE > p.STARTDATE and i.DATE_OF_SALE < p.ENDDATE then
				i.price - (pri.DISCOUNTPERCENTAGE*it.PRICE/100)

			Else i.PRICE End  

	From inserted i, items it, PROMOITEMS pri, PROMOTIONS p, deleted d
	
	Where i.IDITEM = it.IDITEM and 
	 pri.IDPROMOTION = p.IDPROMOTION and i.IDITEM=pri.IDITEM
	 and i.DATE_OF_SALE is not null
	 and i.DATE_OF_SALE <= Getdate()

	Set @NrUpdates = @@ROWCOUNT
	Set @TotalUpdates = (select count(*) from Inserted)

	If @NrUpdates > 0
		Print cast(@NrUpdates as nvarchar(10)) + ' row(s) updated, because the rule from exercise 2 is respected.'

	If @TotalUpdates > @NrUpdates
		Print 'There are (' + cast((@TotalUpdates - @NrUpdates) as nvarchar(5)) + 
		' rows) that were not updated, since they do not respect the rules from exercise 2.'
		End

	Else
		-- Case when the item to be updated is not in the Promotions table, so the Price of Sale = Price
		Begin
		Declare @NumUpdates int

		Update items
		Set DATE_OF_SALE = i.Date_of_sale, PRICEOFSALE = i.PRICE
		From inserted i, items it, deleted d
		Where i.IDITEM = it.IDITEM and  i.DATE_OF_SALE is not null and i.DATE_OF_SALE <= Getdate()

		Set @NumUpdates = @@ROWCOUNT

		If @NumUpdates > 0
			Print cast(@NumUpdates as nvarchar(10)) + ' row(s) updated, because the rule from exercise 2 is respected.'

		If @TotalUpdates > @NumUpdates
			Print 'There are (' + cast((@TotalUpdates - @NumUpdates) as nvarchar(5)) + 
			' rows) that were not updated, since they do not respect the rules from exercise 2.'
		End
	End
End
Go












