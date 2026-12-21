//:: sd_destroy_bag.nss

#include "prc_inc_racial"

void main()
{
	object oPC = GetLastClosedBy();
	object oItem;
	object oCorpse = GetLocalObject(OBJECT_SELF, "oHostBody");
	object oBlood = GetLocalObject(OBJECT_SELF, "oBlood");
	object oBones;
	location lLoc = GetLocation(oCorpse);
	int iCount;

	AssignCommand(oPC, ClearAllActions());

	oItem = GetFirstItemInInventory(OBJECT_SELF);
	while (GetIsObjectValid(oItem))
	{
		++iCount;
		oItem = GetNextItemInInventory(OBJECT_SELF);
	}

	if (iCount==0)  
	{  
		AssignCommand(oCorpse, SetIsDestroyable(TRUE, FALSE, FALSE));  
		DestroyObject(oBlood);  
		  
		if (GetIsObjectValid(oCorpse))  
		{  
			if ((MyPRCGetRacialType(oCorpse) != RACIAL_TYPE_CONSTRUCT) &&  
				(MyPRCGetRacialType(oCorpse) != RACIAL_TYPE_ELEMENTAL)&&  
				(MyPRCGetRacialType(oCorpse) != RACIAL_TYPE_DRAGON)&&  
				(MyPRCGetRacialType(oCorpse) != RACIAL_TYPE_ANIMAL)&&  
				(GetLocalInt(oCorpse, "X2_L_IS_INCORPOREAL") == 0))  
			{  
				oBones = CreateObject(OBJECT_TYPE_PLACEABLE, "plc_bones", lLoc, FALSE);  
					     
				ExecuteScript("sd_destroyself", oBones);  
			}  
		}	  
		DestroyObject(oCorpse);  
		DestroyObject(OBJECT_SELF, 0.2f);  
	}
}