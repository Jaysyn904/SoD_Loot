//:: sd_set_item_inc.nss

effect eVis;
effect eFinal;

// Removes Supernatural Bonuses when set-gear is unequipped
void SD_REMOVE(object oSubraceCharacter);

//Applies Damage Vulernability to Target
//========================================
// oPC = Target to apply the effect to
// iType = DAMAGE_TYPE_*
// iAmount = nPercentImmunity
// sTag = Effect Tag
//void BonusDamageVulnerability(object oPC, int iType, int iAmount);
void BonusDamageVulnerability(object oPC, int iType, int iAmount, string sTag) ;

//Applies Miss Chance Effect to Target
//========================================
// oPC = Target to apply the effect to
// iAmount = 1-100 inclusive
void BonusCTM(object oPC, int iAmount, string sTag);
void m_BonusCTM(object oPC);

//Applies Bonus Attacks/Round to Target
//========================================
// oPC = Target to apply the effect to
// iAmount = maximum is 5, even with the effect stacked
void BonusAPR(object oPC, int iAmount, string sTag);
void m_BonusAPR(object oPC);

//Applies Regeneration to Target
//========================================
// oPC = Target to apply the effect to
// iAmount = amount of damage to be regenerated per time interval
void BonusRegen(object oPC, int iAmount, string sTag);
void m_BonusRegen(object oPC);

//Applies Temporary Hit Points to Target
//========================================
// oPC = Target to apply the effect to
// iAmount = # of Temporary HitPoints to award
void BonusHP(object oPC, int iHP, string sTag);

//Applies Ability Bonus Target
//========================================
// oPC = Target to apply the effect to
// iAbility =  ABILITY_*
// eg:
//    ABILITY_CHARISMA, ABILITY_CONSTITUTION, ABILITY_DEXTERITY
//    ABILITY_INTELLIGENCE, ABILITY_STRENGTH, ABILITY_WISDOM
// iAmount = Amount to Increase
void BonusAbility(object oPC, int iAbility, int iAmount, string sTag);
void m_BonusAbility(object oPC, int iAbility);

//Applies AC Bonus to Target
//========================================
// oPC = Target to apply the effect to
// iAmount = Amount to Increase
// iType =  AC_*_BONUS
void BonusAC(object oPC, int iAmount, int iType, string sTag);
void m_BonusAC(object oPC, int iAmount);

//Applies Bonus Movement Speed to Target
//========================================
// oPC = Target to apply the effect to
// iAmount = range 0 through 99
// eg.
//    0 = no change in speed
//   50 = 50% faster
//   99 = almost twice as fast
void BonusSpeed(object oPC, int iAmount, string sTag);
void m_BonusSpeed(object oPC, int iAmount);

//Applies Attack Bonus to Target
//========================================
// oPC = Target to apply the effect to
// iAmount = size of attack bonus
void BonusAttack(object oPC, int iAmount, string sTag);
void m_BonusAttack(object oPC, int iAmount);

//Applies Damage Bonus to Target
//========================================
// oPC = Target to apply the effect to
// iType =  DAMAGE_TYPE_*
// iAmount = DAMAGE_BONUS_*
void BonusDamage(object oPC, int iType, int iAmount, string sTag);
void m_BonusDamage(object oPC, int iType, int iAmount);

//Applies Immunity Bonus to Target
//========================================
// oPC = Target to apply the effect to
// iType =  IMMUNITY_TYPE_*
void BonusImmunity(object oPC, int iType, string sTag);
void m_BonusImmunity(object oPC, int iType);

//Applies Save Bonus to Target
//========================================
// oPC = Target to apply the effect to
// iType =  SAVING_THROW_* (not SAVING_THROW_TYPE_*)
// iAmount = size of the Saving Throw increase
void BonusSave(object oPC, int iType, int iAmount, string sTag);
void m_BonusSave(object oPC, int iType, int iAmount);

//Applies Save Bonus to Target
//========================================
// oPC = Target to apply the effect to
// iSkill =  SKILL_*
// iAmount = size of the skill increase
//* Returns an effect of type EFFECT_TYPE_INVALIDEFFECT if nSkill is invalid.
void BonusSkill(object oPC, int iSkill, int iAmount, string sTag);
void m_BonusSkill(object oPC, int iSkill, int iAmount);

//Applies Damage Immunity Bonus to Target
//========================================
// oPC = Target to apply the effect to
// iType =  DAMAGE_TYPE_*
// iAmount = Percentage of immunity
void BonusDamageImmunity(object oPC, int iType, int iAmount, string sTag);
void m_BonusDamageImmunity(object oPC, int iType, int iAmount);

//Applies Spell Immunity Bonus to Target
//========================================
// oPC = Target to apply the effect to
// iSpell =  SPELL_*
// There is a known bug with this function. There *must* be a parameter specified
// when this is called (even if the desired parameter is SPELL_ALL_SPELLS)
void BonusSpellImmunity(object oPC, int iSpell, string sTag);
void m_BonusSpellImmunity(object oPC, int iSpell);

//Applies Concealment Bonus to Target
//========================================
// oPC = Target to apply the effect to
// iAmount =  Percentage > 100
// iType = MISS_CHANCE_TYPE_*
void BonusConcealment(object oPC, int iAmount, int iType, string sTag);
void m_BonusConcealment(object oPC, int iAmount);

//Applies Ultravision Bonus to Target
//========================================
// oPC = Target to apply the effect to
void BonusUltravision(object oPC, string sTag);
void m_BonusUltravision(object oPC);

//Applies Truseeing Bonus to Target
//========================================
// oPC = Target to apply the effect to
void BonusTruseeing(object oPC, string sTag);
void m_BonusTruseeing(object oPC);

//Applies Haste to Target
//========================================
// oPC = Target to apply the effect to
void BonusHaste(object oPC, string sTag);
void m_BonusHaste(object oPC);

//Applies Haste to Target
//========================================
// oPC = Target to send message to
// sMessage = "Subrace Bonus: " + input
void SubMessage(object oPC, string sMessage);

//Applies Damage Reduction to Target
//========================================
// oPC = Target to send message to
// iPwr = Damage Power
// eg:
// DAMAGE_POWER_PLUS_ONE to DAMAGE_POWER_PLUS_TWENTY
// iAmount = Amount of Damage to Soak
void BonusDR(object oPC, int iPwr, int iAmount, string sTag);
////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////

void SubMessage(object oPC, string sMessage)
{
 SendMessageToPC(oPC, "Subrace Bonus: "+sMessage);
}

void RemoveSetEffects(object oPC, string sTag)  
{  
    effect eFX = GetFirstEffect(oPC);  
    while (GetIsEffectValid(eFX))  
    {  
        if (GetEffectTag(eFX) == sTag)  
            RemoveEffect(oPC, eFX);  
        eFX = GetNextEffect(oPC);  
    }  
}

int CountEquippedSetPieces(object oPC, string sSet)  
{  
    int iCount = 0;  
    int iSlot;  
    object oItem;  
  
    for (iSlot = 0; iSlot < NUM_INVENTORY_SLOTS; iSlot++)  
    {  
        oItem = GetItemInSlot(iSlot, oPC);  
        if (GetIsObjectValid(oItem) &&  
            GetTag(oItem) == "sd_set_item" &&  
            GetLocalString(oItem, "sSet") == sSet)  
        {  
            ++iCount;  
        }  
    }  
    return iCount;  
}

////////////////////////////////////////////////////////////////////////////////
//:Ability Wrappers
//:
//:
//:

/* void BonusDamageVulnerability(object oPC, int iType, int iAmount)
{
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, SupernaturalEffect(EffectDamageImmunityDecrease(iType, iAmount)), oPC);
} */

void BonusDamageVulnerability(object oPC, int iType, int iAmount, string sTag) 
{  
    effect e = SupernaturalEffect(EffectDamageImmunityDecrease(iType, iAmount));  
    e = TagEffect(e, sTag);  
    ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);  
}

/* void BonusDR(object oPC, int iPwr, int iAmount)
{
ApplyEffectToObject(DURATION_TYPE_PERMANENT,
SupernaturalEffect(EffectDamageReduction(iAmount, iPwr, 0)), oPC);
} */

void BonusDR(object oPC, int iPwr, int iAmount, string sTag)
{
	effect e = SupernaturalEffect(EffectDamageReduction(iAmount, iPwr, 0));
	e = TagEffect(e, sTag); 
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

/* void BonusCTM(object oPC, int iAmount)
{
ApplyEffectToObject(DURATION_TYPE_PERMANENT,
SupernaturalEffect(EffectMissChance(iAmount)), oPC);
} */

void BonusCTM(object oPC, int iAmount, string sTag)
{
	effect e = SupernaturalEffect(EffectMissChance(iAmount));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusCTM(object oPC)
{
	SubMessage(oPC, "You can anticipate your enemy's next move with uncanny accuracy.");
}

/* void BonusAPR(object oPC, int iAmount)
{
 if (iAmount>5)iAmount=5;
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectModifyAttacks(iAmount)), oPC);
} */

void BonusAPR(object oPC, int iAmount, string sTag)
{
	if (iAmount>5)
		iAmount=5;
	
	effect e = SupernaturalEffect(EffectModifyAttacks(iAmount));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}
void m_BonusAPR(object oPC)
{
	SubMessage(oPC, "You attack with more ferocity.");
}

/* void BonusRegen(object oPC, int iAmount)
{
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectRegenerate(iAmount, 6.0)), oPC);
} */

void BonusRegen(object oPC, int iAmount, string sTag)
{
	effect e = SupernaturalEffect(EffectRegenerate(iAmount, 6.0));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}
void m_BonusRegen(object oPC)
{
	SubMessage(oPC, "Your wounds begin to heal themselves.");
}

/* void BonusHP(object oPC, int iHP)
{
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectTemporaryHitpoints(iHP)), oPC);
} */

void BonusHP(object oPC, int iHP, string sTag)
{
	effect e = SupernaturalEffect(EffectTemporaryHitpoints(iHP));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

/* void BonusAbility(object oPC, int iAbility, int iAmount)
{
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectAbilityIncrease(iAbility, iAmount)), oPC);
} */

void BonusAbility(object oPC, int iAbility, int iAmount, string sTag)
{
	effect e = SupernaturalEffect(EffectAbilityIncrease(iAbility, iAmount));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}
void m_BonusAbility(object oPC, int iAbility)
{
	switch (iAbility)
	{
		case ABILITY_CHARISMA: {SubMessage(oPC, "You feel more persuasive.");}break;
		case ABILITY_CONSTITUTION: {SubMessage(oPC, "You feel hardier.");}break;
		case ABILITY_DEXTERITY: {SubMessage(oPC, "You feel more agile.");}break;
		case ABILITY_INTELLIGENCE: {SubMessage(oPC, "You feel smarter.");}break;
		case ABILITY_STRENGTH: {SubMessage(oPC, "You feel stronger.");}break;
		case ABILITY_WISDOM: {SubMessage(oPC, "You feel wiser.");}break;
	}
}

/* void BonusAC(object oPC, int iAmount, int iType)
{
 if (iAmount<0)iAmount=1;
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectACIncrease(iAmount, iType)), oPC);
} */

void BonusAC(object oPC, int iAmount, int iType, string sTag)
{
	if (iAmount<0)
		iAmount=1;
	
	effect e = SupernaturalEffect(EffectACIncrease(iAmount, iType));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}
void m_BonusAC(object oPC, int iAmount)
{
	SubMessage(oPC, "AC increased.");
}

/* void BonusSpeed(object oPC, int iAmount)
{
ApplyEffectToObject(DURATION_TYPE_PERMANENT,SupernaturalEffect(EffectMovementSpeedIncrease(iAmount)), oPC);
} */

void BonusSpeed(object oPC, int iAmount, string sTag)
{
	effect e = SupernaturalEffect(EffectMovementSpeedIncrease(iAmount));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusSpeed(object oPC, int iAmount)
{
	SubMessage(oPC, "You feel faster.");
}

/* void BonusAttackDecrease(object oPC, int iAmount)
{
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectAttackDecrease(iAmount)), oPC);
} */

void BonusAttackDecrease(object oPC, int iAmount, string sTag)
{
	effect e = SupernaturalEffect(EffectAttackDecrease(iAmount));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

/* void BonusAttack(object oPC, int iAmount)
{
 if (iAmount<0)iAmount=1;
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectAttackIncrease(iAmount)), oPC);
} */

void BonusAttack(object oPC, int iAmount, string sTag)
{
	if (iAmount<0)
		iAmount=1;

	effect e = SupernaturalEffect(EffectAttackIncrease(iAmount));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusAttack(object oPC, int iAmount)
{
	SubMessage(oPC, "Your melee skill improves.");
}

/* void BonusDamage(object oPC, int iType, int iAmount)
{
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,SupernaturalEffect
 (EffectDamageIncrease(iAmount, iType)), oPC);
} */

void BonusDamage(object oPC, int iType, int iAmount, string sTag)
{
	effect e = SupernaturalEffect(EffectDamageIncrease(iAmount, iType));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusDamage(object oPC, int iType, int iAmount)
{
	SubMessage(oPC, "Your blows are more damaging.");
}

/* void BonusImmunity(object oPC, int iType)
{
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectImmunity(iType)), oPC);
} */

void BonusImmunity(object oPC, int iType, string sTag)
{
	effect e = SupernaturalEffect(EffectImmunity(iType));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusImmunity(object oPC, int iType)
{
 switch (iType)
	{
		case IMMUNITY_TYPE_BLINDNESS: {SubMessage(oPC, "Immunity to blindness.");}break;
		case IMMUNITY_TYPE_DEATH: {SubMessage(oPC, "You no longer fear death.");}break;
		case IMMUNITY_TYPE_DISEASE: {SubMessage(oPC, "You shrug off disease.");}break;
		case IMMUNITY_TYPE_FEAR: {SubMessage(oPC, "Your fear dissapears.");}break;
		case IMMUNITY_TYPE_MOVEMENT_SPEED_DECREASE: {SubMessage(oPC, "Immunity to speed decrease.");}break;
		case IMMUNITY_TYPE_PARALYSIS: {SubMessage(oPC, "Immunity to paralysis.");}break;
		case IMMUNITY_TYPE_POISON: {SubMessage(oPC, "You shrug off poison.");}break;
		case IMMUNITY_TYPE_STUN: {SubMessage(oPC, "Immunity to stun.");}break;
		case IMMUNITY_TYPE_NEGATIVE_LEVEL: {SubMessage(oPC, "Immunity to level drain.");}break;
		case IMMUNITY_TYPE_ABILITY_DECREASE: {SubMessage(oPC, "Immunity to ability decrease.");}break;
		case IMMUNITY_TYPE_CURSED: {SubMessage(oPC, "You shrug off curses.");}break;
	}
}

/* void BonusSave(object oPC, int iType, int iAmount)
{
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectSavingThrowIncrease(iType, iAmount, SAVING_THROW_TYPE_ALL)), oPC);
} */

void BonusSave(object oPC, int iType, int iAmount, string sTag)
{
	effect e = SupernaturalEffect(EffectSavingThrowIncrease(iType, iAmount, SAVING_THROW_TYPE_ALL));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}


void m_BonusSave(object oPC, int iType, int iAmount)
{
	switch (iType)
	{
		case SAVING_THROW_FORT: {SubMessage(oPC, "You feel more fortuitous.");}break;
		case SAVING_THROW_REFLEX: {SubMessage(oPC, "Your reflexes improve.");}break;
		case SAVING_THROW_WILL: {SubMessage(oPC, "Your will strengthens.");}break;
		case SAVING_THROW_TYPE_FEAR: {SubMessage(oPC, "You are more fearless.");}break;
		case SAVING_THROW_TYPE_DEATH: {SubMessage(oPC, "You are less concerned about death.");}break;
	}
}

/* void BonusSkill(object oPC, int iSkill, int iAmount)
{
ApplyEffectToObject(DURATION_TYPE_PERMANENT,
SupernaturalEffect(EffectSkillIncrease(iSkill, iAmount)), oPC);
} */

void BonusSkill(object oPC, int iSkill, int iAmount, string sTag)
{
	effect e = SupernaturalEffect(EffectSkillIncrease(iSkill, iAmount));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusSkill(object oPC, int iSkill, int iAmount)
{
	switch (iSkill)
	{
		case SKILL_CONCENTRATION: {SubMessage(oPC, "Your concentration improves.");}break;
		case SKILL_DISCIPLINE: {SubMessage(oPC, "You feel more disciplined.");}break;
		case SKILL_HEAL: {SubMessage(oPC, "Your healing skills improve.");}break;
		case SKILL_HIDE: {SubMessage(oPC, "You are able to hide better.");}break;
		case SKILL_LISTEN: {SubMessage(oPC, "Your hearing improves.");}break;
		case SKILL_MOVE_SILENTLY: {SubMessage(oPC, "Your footsteps become quieter.");}break;
		case SKILL_SPELLCRAFT: {SubMessage(oPC, "Your knowledge of magic improves.");}break;
		case SKILL_TUMBLE: {SubMessage(oPC, "You can tumble more proficiently.");}break;
		case SKILL_TAUNT: {SubMessage(oPC, "Your antagonistic abilities improve.");}break;
		case SKILL_USE_MAGIC_DEVICE: {SubMessage(oPC, "Your understanding of magic devices increases.");}break;
	}
}

/* void BonusDamageImmunity(object oPC, int iType, int iAmount)
{
 if (iAmount<0)iAmount=1;
ApplyEffectToObject(DURATION_TYPE_PERMANENT,
SupernaturalEffect(EffectDamageImmunityIncrease(iType, iAmount)), oPC);
} */

void BonusDamageImmunity(object oPC, int iType, int iAmount, string sTag)
{
	if (iAmount<0)
		iAmount=1;
	
	effect e = SupernaturalEffect(EffectDamageImmunityIncrease(iType, iAmount));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusDamageImmunity(object oPC, int iType, int iAmount)
{
	switch (iType)
	{
		case DAMAGE_TYPE_ACID: {SubMessage(oPC, IntToString(iAmount)+"% acid damage immunity increase.");}break;
		case DAMAGE_TYPE_BLUDGEONING: {SubMessage(oPC, IntToString(iAmount)+"% bludgeoning damage immunity increase.");}break;
		case DAMAGE_TYPE_COLD: {SubMessage(oPC, IntToString(iAmount)+"% cold immunity damage increase.");}break;
		case DAMAGE_TYPE_MAGICAL: {SubMessage(oPC, IntToString(iAmount)+"% magical damage immunity increase.");}break;
		case DAMAGE_TYPE_ELECTRICAL: {SubMessage(oPC, IntToString(iAmount)+"% electrical damage immunity increase.");}break;
		case DAMAGE_TYPE_SLASHING: {SubMessage(oPC, IntToString(iAmount)+"% slashing damage immunity increase.");}break;
		case DAMAGE_TYPE_PIERCING: {SubMessage(oPC, IntToString(iAmount)+"% piercing damage immunity increase.");}break;
		case DAMAGE_TYPE_FIRE: {SubMessage(oPC, IntToString(iAmount)+"% fire damage immunity increase.");}break;
		case DAMAGE_TYPE_NEGATIVE: {SubMessage(oPC, IntToString(iAmount)+"% negative damage immunity increase.");}break;
	}
}

/* void BonusSpellImmunity(object oPC, int iSpell)
{
ApplyEffectToObject(DURATION_TYPE_PERMANENT,
SupernaturalEffect(EffectSpellImmunity(iSpell)), oPC);
} */

void BonusSpellImmunity(object oPC, int iSpell, string sTag)
{
	effect e = SupernaturalEffect(EffectSpellImmunity(iSpell));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusSpellImmunity(object oPC, int iSpell)  
{  
    string sStrRef = Get2DAString("spells", "Name", iSpell);  
    string sSpellName = GetStringByStrRef(StringToInt(sStrRef));  
    SubMessage(oPC, "Immune to spell: " + sSpellName);  
}

/* void m_BonusSpellImmunity(object oPC, int iSpell)
{
	switch (iSpell)
	{
		case SPELL_DOOM: {SubMessage(oPC, "Immune to spell: Doom".);}break;
		case SPELL_DAZE: {SubMessage(oPC, "Immune to spell: Daze.");}break;
		case SPELL_STORM_OF_VENGEANCE: {SubMessage(oPC, "Immune to spell: Storm of Vengeance.");}break;
		case SPELL_HARM: {SubMessage(oPC, "Immune to spell: Harm.");}break;
	}
} */

/* void BonusConcealment(object oPC, int iAmount, int iType)
{
 int eVis;
 if (iAmount>50)eVis = VFX_DUR_ETHEREAL_VISAGE;
 else eVis = VFX_DUR_GHOSTLY_VISAGE_NO_SOUND;

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectConcealment(iAmount, iType)), oPC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectVisualEffect(eVis)), oPC);
} */

void BonusConcealment(object oPC, int iAmount, int iType, string sTag)
{
	int eVis;
	if (iAmount>50)eVis = VFX_DUR_ETHEREAL_VISAGE;
	else eVis = VFX_DUR_GHOSTLY_VISAGE_NO_SOUND;

	effect e = SupernaturalEffect(EffectConcealment(iAmount, iType));
	e = EffectLinkEffects(e, EffectVisualEffect(eVis));
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusConcealment(object oPC, int iAmount)
{
	SubMessage(oPC, "You partially fade from sight.");
}

/* void BonusUltravision(object oPC)
{
ApplyEffectToObject(DURATION_TYPE_PERMANENT,
SupernaturalEffect(EffectUltravision()), oPC);
} */

void BonusUltravision(object oPC, string sTag)
{
	effect e = SupernaturalEffect(EffectUltravision());
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusUltravision(object oPC)
{
	SubMessage(oPC, "Your vision becomes all penetrating");
}

/* void BonusTruseeing(object oPC)
{
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,
 SupernaturalEffect(EffectTrueSeeing()), oPC);
} */

void BonusTruseeing(object oPC, string sTag)
{
	effect e = SupernaturalEffect(EffectTrueSeeing());
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusTruseeing(object oPC)
{
	SubMessage(oPC, "Your vision penetrates even the thickest of vales");
}

/* void BonusHaste(object oPC)
{
ApplyEffectToObject(DURATION_TYPE_PERMANENT,
SupernaturalEffect(EffectHaste()), oPC);
} */

void BonusHaste(object oPC, string sTag)
{
	effect e = SupernaturalEffect(EffectHaste());
	e = TagEffect(e, sTag);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, e, oPC);
}

void m_BonusHaste(object oPC)
{
	SubMessage(oPC, "The world around you slows to a crawl.");
}

////////////////////////////////////////////////////////////////////////////////
//:General Utilities
//:
//:
//:

void UnSet(object oPC, effect eSubraceEffect)
{
 if((GetEffectCreator(eSubraceEffect) == GetModule()) &&
       (GetEffectSubType(eSubraceEffect) == SUBTYPE_SUPERNATURAL))
    {
        RemoveEffect(oPC, eSubraceEffect);
    }
}
void SD_REMOVE(object oPC)
{
    effect eSpeed = SupernaturalEffect(EffectMovementSpeedIncrease(80));
    effect eFX = GetFirstEffect(oPC);
    while(GetIsEffectValid(eFX))
    {
        UnSet(oPC, eFX);
        eFX = GetNextEffect(oPC);
    }
 ApplyEffectToObject(DURATION_TYPE_PERMANENT, eSpeed, oPC);
}
////////////////////////////////////////////////////////////////////////////////
//:Set Specifics
//:
//:
//:
//:

///////////////////////////////
//:Dorian's Battlegear
//:

void DoriansBattlegearApply(object oPC, int iPieces)  
{  
    RemoveSetEffects(oPC, "DoriansBattlegear");  
    if (iPieces >= 2) BonusAbility(oPC, ABILITY_STRENGTH, 4, "DoriansBattlegear");  
    if (iPieces >= 4) BonusDamage(oPC, DAMAGE_TYPE_FIRE, DAMAGE_BONUS_1d4, "DoriansBattlegear");  
    if (iPieces >= 6) BonusAPR(oPC, 2, "DoriansBattlegear");  
}  
  
void DoriansBattlegearEquip(object oPC, int iPieces, int iFlag)  
{  
    DoriansBattlegearApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 2) FloatingTextStringOnCreature("* Dorian's Set Bonus I Applied *", oPC);  
        if (iPieces == 4) FloatingTextStringOnCreature("* Dorian's Set Bonus II Applied *", oPC);  
        if (iPieces == 6) FloatingTextStringOnCreature("* Dorian's Set Completion Bonus Applied *", oPC);  
        if (iPieces == 2 || iPieces == 4 || iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_10), oPC);  
        if (iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_EVIL_HELP), oPC);  
    }  
}  
  
void DoriansBattlegearUnEquip(object oPC, int iPieces, int iFlag)  
{  
    DoriansBattlegearApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 1) FloatingTextStringOnCreature("* Dorian's Set Bonus I Lost *", oPC);  
        if (iPieces == 3) FloatingTextStringOnCreature("* Dorian's Set Bonus II Lost *", oPC);  
        if (iPieces == 5) FloatingTextStringOnCreature("* Dorian's Set Completion Bonus Lost *", oPC);  
        if (iPieces == 1 || iPieces == 3 || iPieces == 5)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_EVIL_10), oPC);  
    }  
}

/* void DoriansBattlegearEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_HOLY_10);
 eFinal = EffectVisualEffect(VFX_IMP_EVIL_HELP);

 switch (iPieces)
        {
         case 1: {} break;

         case 2:
                {
                 //SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_STRENGTH, 4, "DoriansBattlegear"));
                 if (iFlag==0)FloatingTextStringOnCreature("* Dorian's Set Bonus I Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 3:
                {
                 //SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_STRENGTH, 4, "DoriansBattlegear"));
                } break;
         case 4:
                {
                 //SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_STRENGTH, 4, "DoriansBattlegear"));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_FIRE, DAMAGE_BONUS_1d4, "DoriansBattlegear"));
                 if (iFlag==0)FloatingTextStringOnCreature("* Dorian's Set Bonus II Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 5:
                {
                 //SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_STRENGTH, 4, "DoriansBattlegear"));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_FIRE, DAMAGE_BONUS_1d4, "DoriansBattlegear"));
                } break;
           case 6:
                {
                 //SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_STRENGTH, 4, "DoriansBattlegear"));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_FIRE, DAMAGE_BONUS_1d4, "DoriansBattlegear"));
                 DelayCommand(0.1, BonusAPR(oPC, 2, "DoriansBattlegear"));
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eFinal, oPC);
                 if (iFlag==0)FloatingTextStringOnCreature("* Dorian's Set Completion Bonus Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
           }

}
//////////////////////////////////////////////////////
void DoriansBattlegearUnEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_EVIL_10);

 switch (iPieces)
        {
         case 1:
                {
                 SD_REMOVE(oPC);
                 FloatingTextStringOnCreature("* Set Dorian's Bonus I Lost *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
         case 2:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_STRENGTH, 4);
                 } break;
         case 3:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_STRENGTH, 4);
                  FloatingTextStringOnCreature("* Dorian's Set Bonus II Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
        case 4:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_STRENGTH, 4);
                  BonusDamage(oPC, DAMAGE_TYPE_FIRE, DAMAGE_BONUS_1d4);
                 } break;
       case 5:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_STRENGTH, 4);
                  BonusDamage(oPC, DAMAGE_TYPE_FIRE, DAMAGE_BONUS_1d4);
                  FloatingTextStringOnCreature("* Dorian's Set Completion Bonus Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
       }

}
 */
///////////////////////////////
//:Mystra's Rainment
//:

void MystrasRainmentApply(object oPC, int iPieces)  
{  
    RemoveSetEffects(oPC, "MystrasRainment");  
    if (iPieces >= 2) BonusAbility(oPC, ABILITY_INTELLIGENCE, 4, "MystrasRainment");  
    if (iPieces >= 4) BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL, "MystrasRainment");  
    if (iPieces >= 6)  
    {  
        BonusHaste(oPC, "MystrasRainment");  
        BonusImmunity(oPC, IMMUNITY_TYPE_CRITICAL_HIT, "MystrasRainment");  
    }  
}  
  
void MystrasRainmentEquip(object oPC, int iPieces, int iFlag)  
{  
    MystrasRainmentApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 2) FloatingTextStringOnCreature("* Mystra's Set Bonus I Applied *", oPC);  
        if (iPieces == 4) FloatingTextStringOnCreature("* Mystra's Set Bonus II Applied *", oPC);  
        if (iPieces == 6) FloatingTextStringOnCreature("* Mystra's Set Completion Bonus Applied *", oPC);  
        if (iPieces == 2 || iPieces == 4 || iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_10), oPC);  
        if (iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_PWKILL), oPC);  
    }  
}  
  
void MystrasRainmentUnEquip(object oPC, int iPieces, int iFlag)  
{  
    MystrasRainmentApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 1) FloatingTextStringOnCreature("* Mystra's Set Bonus I Lost *", oPC);  
        if (iPieces == 3) FloatingTextStringOnCreature("* Mystra's Set Bonus II Lost *", oPC);  
        if (iPieces == 5) FloatingTextStringOnCreature("* Mystra's Set Completion Bonus Lost *", oPC);  
        if (iPieces == 1 || iPieces == 3 || iPieces == 5)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_EVIL_10), oPC);  
    }  
}

/* void MystrasRainmentEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_HOLY_10);
 eFinal = EffectVisualEffect(VFX_FNF_PWKILL);

 switch (iPieces)
        {
         case 1: {} break;

         case 2:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_INTELLIGENCE, 4));
                 if (iFlag==0)FloatingTextStringOnCreature("* Mystra's Set Bonus I Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 3:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_INTELLIGENCE, 4));
                } break;

         case 4:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_INTELLIGENCE, 4));
                 DelayCommand(0.1, BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL));
                 if (iFlag==0)FloatingTextStringOnCreature("* Mystra's Set Bonus II Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 5:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_INTELLIGENCE, 4));
                 DelayCommand(0.1, BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL));
                } break;
         case 6:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_INTELLIGENCE, 4));
                 DelayCommand(0.1, BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL));
                 DelayCommand(0.1, BonusHaste(oPC));
                 DelayCommand(0.1, BonusImmunity(oPC, IMMUNITY_TYPE_CRITICAL_HIT));
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eFinal, oPC);
                 if (iFlag==0)FloatingTextStringOnCreature("* Mystra's Set Completion Bonus Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
           }

}
//////////////////////////////////////////////////////
void MystrasRainmentUnEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_EVIL_10);

 switch (iPieces)
        {
         case 1:
                {
                 SD_REMOVE(oPC);
                 FloatingTextStringOnCreature("* Mystra's Set Bonus I Lost *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
         case 2:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_INTELLIGENCE, 4);
                 }; break;
         case 3:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_INTELLIGENCE, 4);
                  FloatingTextStringOnCreature("* Mystra's Set Bonus II Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
         case 4:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_INTELLIGENCE, 4);
                  BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL);
                 }; break;
         case 5:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_INTELLIGENCE, 4);
                  BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL);
                  FloatingTextStringOnCreature("* Mystra's Set Completion Bonus Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
       }

}
 */
///////////////////////////////
//:Thera's Vestments
//:

void TherasVestmentsApply(object oPC, int iPieces)  
{  
    RemoveSetEffects(oPC, "TherasVestments");  
    if (iPieces >= 2) BonusAbility(oPC, ABILITY_CHARISMA, 4, "TherasVestments");  
    if (iPieces >= 4) BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL, "TherasVestments");  
    if (iPieces >= 6)  
    {  
        BonusHaste(oPC, "TherasVestments");  
        BonusImmunity(oPC, IMMUNITY_TYPE_CRITICAL_HIT, "TherasVestments");  
    }  
}  
  
void TherasVestmentsEquip(object oPC, int iPieces, int iFlag)  
{  
    TherasVestmentsApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 2) FloatingTextStringOnCreature("* Thera's Set Bonus I Applied *", oPC);  
        if (iPieces == 4) FloatingTextStringOnCreature("* Thera's Set Bonus II Applied *", oPC);  
        if (iPieces == 6) FloatingTextStringOnCreature("* Thera's Set Completion Bonus Applied *", oPC);  
        if (iPieces == 2 || iPieces == 4 || iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_10), oPC);  
        if (iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_CHARM), oPC);  
    }  
}  
  
void TherasVestmentsUnEquip(object oPC, int iPieces, int iFlag)  
{  
    TherasVestmentsApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 1) FloatingTextStringOnCreature("* Thera's Set Bonus I Lost *", oPC);  
        if (iPieces == 3) FloatingTextStringOnCreature("* Thera's Set Bonus II Lost *", oPC);  
        if (iPieces == 5) FloatingTextStringOnCreature("* Thera's Set Completion Bonus Lost *", oPC);  
        if (iPieces == 1 || iPieces == 3 || iPieces == 5)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_EVIL_10), oPC);  
    }  
}

/* void TherasVestmentsEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_HOLY_10);
 eFinal = EffectVisualEffect(VFX_IMP_CHARM);

 switch (iPieces)
        {
         case 1: {} break;

         case 2:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                 if (iFlag==0)FloatingTextStringOnCreature("* Thera's Set Bonus I Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 3:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                } break;

         case 4:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                 DelayCommand(0.1, BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL));
                 if (iFlag==0)FloatingTextStringOnCreature("* Thera's Set Bonus II Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 5:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                 DelayCommand(0.1, BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL));
                } break;
         case 6:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                 DelayCommand(0.1, BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL));
                 DelayCommand(0.1, BonusHaste(oPC));
                 DelayCommand(0.1, BonusImmunity(oPC, IMMUNITY_TYPE_CRITICAL_HIT));
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eFinal, oPC);
                 if (iFlag==0)FloatingTextStringOnCreature("* Thera's Set Completion Bonus Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
           }

}
//////////////////////////////////////////////////////
void TherasVestmentsUnEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_EVIL_10);

 switch (iPieces)
        {
         case 1:
                {
                 SD_REMOVE(oPC);
                 FloatingTextStringOnCreature("* Thera's Set Bonus I Lost *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
         case 2:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_CHARISMA, 4);
                 }; break;
         case 3:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_CHARISMA, 4);
                  FloatingTextStringOnCreature("* Thera's Set Bonus II Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
         case 4:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_CHARISMA, 4);
                  BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL);
                 }; break;
         case 5:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_CHARISMA, 4);
                  BonusConcealment(oPC, 30, MISS_CHANCE_TYPE_NORMAL);
                  FloatingTextStringOnCreature("* Thera's Set Completion Bonus Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
       }

}
 */

///////////////////////////////
//:Shinobi's Garb
//:

void ShinobisGarbApply(object oPC, int iPieces)  
{  
    RemoveSetEffects(oPC, "ShinobisGarb");  
    if (iPieces >= 2) BonusSpeed(oPC, 50, "ShinobisGarb");  
    if (iPieces >= 4) BonusAbility(oPC, ABILITY_DEXTERITY, 4, "ShinobisGarb");  
    if (iPieces >= 6)  
    {  
        BonusDamage(oPC, DAMAGE_TYPE_PIERCING, DAMAGE_BONUS_1d4, "ShinobisGarb");  
        BonusConcealment(oPC, 60, MISS_CHANCE_TYPE_NORMAL, "ShinobisGarb");  
    }  
}  
  
void ShinobisGarbEquip(object oPC, int iPieces, int iFlag)  
{  
    ShinobisGarbApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 2) FloatingTextStringOnCreature("* Shinobi's Set Bonus I Applied *", oPC);  
        if (iPieces == 4) FloatingTextStringOnCreature("* Shinobi's Set Bonus II Applied *", oPC);  
        if (iPieces == 6) FloatingTextStringOnCreature("* Shinobi's Set Completion Bonus Applied *", oPC);  
        if (iPieces == 2 || iPieces == 4 || iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_10), oPC);  
        if (iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_DEATH_WARD), oPC);  
    }  
}  
  
void ShinobisGarbUnEquip(object oPC, int iPieces, int iFlag)  
{  
    ShinobisGarbApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 1) FloatingTextStringOnCreature("* Shinobi's Set Bonus I Lost *", oPC);  
        if (iPieces == 3) FloatingTextStringOnCreature("* Shinobi's Set Bonus II Lost *", oPC);  
        if (iPieces == 5) FloatingTextStringOnCreature("* Shinobi's Set Completion Bonus Lost *", oPC);  
        if (iPieces == 1 || iPieces == 3 || iPieces == 5)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_EVIL_10), oPC);  
    }  
}

/* void ShinobisGarbEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_HOLY_10);
 eFinal = EffectVisualEffect(VFX_IMP_DEATH_WARD);

 switch (iPieces)
        {
         case 1: {} break;

         case 2:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusSpeed(oPC, 50));
                 if (iFlag==0)FloatingTextStringOnCreature("* Shinobi's Set Bonus I Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 3:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusSpeed(oPC, 50));
                } break;
         case 4:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusSpeed(oPC, 50));
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_DEXTERITY, 4));
                 if (iFlag==0)FloatingTextStringOnCreature("* Shinobi's Set Bonus II Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 5:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusSpeed(oPC, 50));
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_DEXTERITY, 4));
                } break;
           case 6:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusSpeed(oPC, 50));
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_DEXTERITY, 4));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_PIERCING, DAMAGE_BONUS_1d4));
                 DelayCommand(0.1, BonusConcealment(oPC, 60, MISS_CHANCE_TYPE_NORMAL));
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eFinal, oPC);
                 if (iFlag==0)FloatingTextStringOnCreature("* Shinobi's Set Completion Bonus Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
           }

}
//////////////////////////////////////////////////////
void ShinobisGarbUnEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_EVIL_10);

 switch (iPieces)
        {
         case 1:
                {
                 SD_REMOVE(oPC);
                 FloatingTextStringOnCreature("* Shinobi's Set Bonus I Lost *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
         case 2:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusSpeed(oPC, 50));
                 } break;
         case 3:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusSpeed(oPC, 50));
                  FloatingTextStringOnCreature("* Shinobi's Set Bonus II Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
        case 4:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusSpeed(oPC, 50));
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_DEXTERITY, 4));
                 } break;
       case 5:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusSpeed(oPC, 50));
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_DEXTERITY, 4));
                  FloatingTextStringOnCreature("* Shinobi's Set Completion Bonus Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
       }
}
 */

///////////////////////////////
//:Benedict's Herald
//:

void BenedictsHeraldApply(object oPC, int iPieces)  
{  
    RemoveSetEffects(oPC, "BenedictsHerald");  
    if (iPieces >= 2) BonusAbility(oPC, ABILITY_WISDOM, 4, "BenedictsHerald");  
    if (iPieces >= 4) BonusDamage(oPC, DAMAGE_TYPE_DIVINE, DAMAGE_BONUS_1d4, "BenedictsHerald");  
    if (iPieces >= 6)  
    {  
        BonusImmunity(oPC, IMMUNITY_TYPE_NEGATIVE_LEVEL, "BenedictsHerald");  
        BonusHaste(oPC, "BenedictsHerald");  
    }  
}  
  
void BenedictsHeraldEquip(object oPC, int iPieces, int iFlag)  
{  
    BenedictsHeraldApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 2) FloatingTextStringOnCreature("* Benedict's Set Bonus I Applied *", oPC);  
        if (iPieces == 4) FloatingTextStringOnCreature("* Benedict's Set Bonus II Applied *", oPC);  
        if (iPieces == 6) FloatingTextStringOnCreature("* Benedict's Set Completion Bonus Applied *", oPC);  
        if (iPieces == 2 || iPieces == 4 || iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_10), oPC);  
        if (iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_LIGHTNING_M), oPC);  
    }  
}  
  
void BenedictsHeraldUnEquip(object oPC, int iPieces, int iFlag)  
{  
    BenedictsHeraldApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 1) FloatingTextStringOnCreature("* Benedict's Set Bonus I Lost *", oPC);  
        if (iPieces == 3) FloatingTextStringOnCreature("* Benedict's Set Bonus II Lost *", oPC);  
        if (iPieces == 5) FloatingTextStringOnCreature("* Benedict's Set Completion Bonus Lost *", oPC);  
        if (iPieces == 1 || iPieces == 3 || iPieces == 5)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_EVIL_10), oPC);  
    }  
}

/* void BenedictsHeraldEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_HOLY_10);
 eFinal = EffectVisualEffect(VFX_IMP_LIGHTNING_M);

 switch (iPieces)
        {
         case 1: {} break;

         case 2:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                 if (iFlag==0)FloatingTextStringOnCreature("* Benedict's Set Bonus I Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 3:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                } break;
         case 4:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_DIVINE, DAMAGE_BONUS_1d4));
                 if (iFlag==0)FloatingTextStringOnCreature("* Benedict's Set Bonus II Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 5:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_DIVINE, DAMAGE_BONUS_1d4));
                } break;
           case 6:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_DIVINE, DAMAGE_BONUS_1d4));
                 DelayCommand(0.1, BonusImmunity(oPC, IMMUNITY_TYPE_NEGATIVE_LEVEL));
                 DelayCommand(0.1, BonusHaste(oPC));
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eFinal, oPC);
                 if (iFlag==0)FloatingTextStringOnCreature("* Benedict's Set Completion Bonus Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
           }

}
//////////////////////////////////////////////////////
void BenedictsHeraldUnEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_EVIL_10);

 switch (iPieces)
        {
         case 1:
                {
                 SD_REMOVE(oPC);
                 FloatingTextStringOnCreature("* Benedict's Set Bonus I Lost *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
         case 2:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                 } break;
         case 3:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                  FloatingTextStringOnCreature("* Benedict's Set Bonus II Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
        case 4:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                  DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_DIVINE, DAMAGE_BONUS_1d4));
                 } break;
       case 5:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                  DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_DIVINE, DAMAGE_BONUS_1d4));
                  FloatingTextStringOnCreature("* Benedict's Set Completion Bonus Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
       }

}
 */

///////////////////////////////
//:Armor of Divinity
//:

void ArmorOfDivinityApply(object oPC, int iPieces)  
{  
    RemoveSetEffects(oPC, "ArmorOfDivinity");  
    if (iPieces >= 2) BonusAbility(oPC, ABILITY_CHARISMA, 4, "ArmorOfDivinity");  
    if (iPieces >= 4) BonusDamage(oPC, DAMAGE_TYPE_SLASHING, DAMAGE_BONUS_1d4, "ArmorOfDivinity");  
    if (iPieces >= 6)  
    {  
        BonusAPR(oPC, 1, "ArmorOfDivinity");  
        BonusAttack(oPC, 2, "ArmorOfDivinity");  
    }  
}  
  
void ArmorOfDivinityEquip(object oPC, int iPieces, int iFlag)  
{  
    ArmorOfDivinityApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 2) FloatingTextStringOnCreature("* Zealot's Set Bonus I Applied *", oPC);  
        if (iPieces == 4) FloatingTextStringOnCreature("* Zealot's Set Bonus II Applied *", oPC);  
        if (iPieces == 6) FloatingTextStringOnCreature("* Zealot's Set Completion Bonus Applied *", oPC);  
        if (iPieces == 2 || iPieces == 4 || iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_10), oPC);  
        if (iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_GOOD_HELP), oPC);  
    }  
}  
  
void ArmorOfDivinityUnEquip(object oPC, int iPieces, int iFlag)  
{  
    ArmorOfDivinityApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 1) FloatingTextStringOnCreature("* Zealot's Set Bonus I Lost *", oPC);  
        if (iPieces == 3) FloatingTextStringOnCreature("* Zealot's Set Bonus II Lost *", oPC);  
        if (iPieces == 5) FloatingTextStringOnCreature("* Zealot's Set Completion Bonus Lost *", oPC);  
        if (iPieces == 1 || iPieces == 3 || iPieces == 5)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_EVIL_10), oPC);  
    }  
}

/* void ArmorOfDivinityEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_HOLY_10);
 eFinal = EffectVisualEffect(VFX_IMP_GOOD_HELP);

 switch (iPieces)
        {
         case 1: {} break;

         case 2:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                 if (iFlag==0)FloatingTextStringOnCreature("* Zealot's Set Bonus I Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 3:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                } break;
         case 4:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_SLASHING, DAMAGE_BONUS_1d4));
                 if (iFlag==0)FloatingTextStringOnCreature("* Zealot's Set Bonus II Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 5:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_SLASHING, DAMAGE_BONUS_1d4));
                } break;
           case 6:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CHARISMA, 4));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_SLASHING, DAMAGE_BONUS_1d4));
                 DelayCommand(0.1, BonusAPR(oPC, 1));
                 DelayCommand(0.1, BonusAttack(oPC, 2));
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eFinal, oPC);
                 if (iFlag==0)FloatingTextStringOnCreature("* Zealot's Set Completion Bonus Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
           }

}
//////////////////////////////////////////////////////
void ArmorOfDivinityUnEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_EVIL_10);

 switch (iPieces)
        {
         case 1:
                {
                 SD_REMOVE(oPC);
                 FloatingTextStringOnCreature("* Set Zealot's Bonus I Lost *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
         case 2:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_STRENGTH, 4);
                 } break;
         case 3:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_STRENGTH, 4);
                  FloatingTextStringOnCreature("* Zealot's Set Bonus II Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
        case 4:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_STRENGTH, 4);
                  BonusDamage(oPC, DAMAGE_TYPE_SLASHING, DAMAGE_BONUS_1d4);
                 } break;
       case 5:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_STRENGTH, 4);
                  BonusDamage(oPC, DAMAGE_TYPE_SLASHING, DAMAGE_BONUS_1d4);
                  FloatingTextStringOnCreature("* Zealot's Set Completion Bonus Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
       }
}
 */

///////////////////////////////
//:Soothsayer's Regalia
//:

void SoothsayersRegaliaApply(object oPC, int iPieces)  
{  
    RemoveSetEffects(oPC, "SoothsayersRegalia");  
    if (iPieces >= 2) BonusAbility(oPC, ABILITY_WISDOM, 4, "SoothsayersRegalia");  
    if (iPieces >= 4) BonusSpeed(oPC, 40, "SoothsayersRegalia");  
    if (iPieces >= 6)  
    {  
        BonusHaste(oPC, "SoothsayersRegalia");  
        BonusDamage(oPC, DAMAGE_TYPE_ELECTRICAL, DAMAGE_BONUS_1d4, "SoothsayersRegalia");  
    }  
}  
  
void SoothsayersRegaliaEquip(object oPC, int iPieces, int iFlag)  
{  
    SoothsayersRegaliaApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 2) FloatingTextStringOnCreature("* Oracle's Set Bonus I Applied *", oPC);  
        if (iPieces == 4) FloatingTextStringOnCreature("* Oracle's Set Bonus II Applied *", oPC);  
        if (iPieces == 6) FloatingTextStringOnCreature("* Oracle's Set Completion Bonus Applied *", oPC);  
        if (iPieces == 2 || iPieces == 4 || iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_10), oPC);  
        if (iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_NATURES_BALANCE), oPC);  
    }  
}  
  
void SoothsayersRegaliaUnEquip(object oPC, int iPieces, int iFlag)  
{  
    SoothsayersRegaliaApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 1) FloatingTextStringOnCreature("* Oracle's Set Bonus I Lost *", oPC);  
        if (iPieces == 3) FloatingTextStringOnCreature("* Oracle's Set Bonus II Lost *", oPC);  
        if (iPieces == 5) FloatingTextStringOnCreature("* Oracle's Set Completion Bonus Lost *", oPC);  
        if (iPieces == 1 || iPieces == 3 || iPieces == 5)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_EVIL_10), oPC);  
    }  
}

/* void SoothsayersRegaliaEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_HOLY_10);
 eFinal = EffectVisualEffect(VFX_FNF_NATURES_BALANCE);

 switch (iPieces)
        {
         case 1: {} break;

         case 2:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                 if (iFlag==0)FloatingTextStringOnCreature("* Oracle's Set Bonus I Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 3:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                } break;

         case 4:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                 DelayCommand(0.1, BonusSpeed(oPC, 40));
                 if (iFlag==0)FloatingTextStringOnCreature("* Oracle's Set Bonus II Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 5:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                 DelayCommand(0.1, BonusSpeed(oPC, 40));
                } break;
         case 6:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4));
                 DelayCommand(0.1, BonusSpeed(oPC, 40));
                 DelayCommand(0.1, BonusHaste(oPC));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_ELECTRICAL, DAMAGE_BONUS_1d4));
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eFinal, oPC);
                 if (iFlag==0)FloatingTextStringOnCreature("* Oracle's Set Completion Bonus Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
           }

}
//////////////////////////////////////////////////////
void SoothsayersRegaliaUnEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_EVIL_10);

 switch (iPieces)
        {
         case 1:
                {
                 SD_REMOVE(oPC);
                 FloatingTextStringOnCreature("* Oracle's Set Bonus I Lost *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
         case 2:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_WISDOM, 4);
                 }; break;
         case 3:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_WISDOM, 4);
                  FloatingTextStringOnCreature("* Oracle's Set Bonus II Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
         case 4:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_WISDOM, 4);
                  DelayCommand(0.1, BonusSpeed(oPC, 40));
                 }; break;
         case 5:
                 {
                  SD_REMOVE(oPC);
                  BonusAbility(oPC, ABILITY_WISDOM, 4);
                  DelayCommand(0.1, BonusSpeed(oPC, 40));
                  FloatingTextStringOnCreature("* Oracle's Set Completion Bonus Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
       }

}
 */

///////////////////////////////
//:Robes of Enlightenment
//:
void RobesOfEnlightenmentApply(object oPC, int iPieces)  
{  
    RemoveSetEffects(oPC, "RobesOfEnlightenment");  
    if (iPieces >= 2) BonusAbility(oPC, ABILITY_WISDOM, 4, "RobesOfEnlightenment");  
    if (iPieces >= 3) BonusDR(oPC, 5, DAMAGE_POWER_PLUS_TEN, "RobesOfEnlightenment");  
    if (iPieces >= 6)  
    {  
        BonusDamage(oPC, DAMAGE_TYPE_SONIC, DAMAGE_BONUS_1d4, "RobesOfEnlightenment");  
        BonusRegen(oPC, 4, "RobesOfEnlightenment");  
    }  
}  
  
void RobesOfEnlightenmentEquip(object oPC, int iPieces, int iFlag)  
{  
    RobesOfEnlightenmentApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 2) FloatingTextStringOnCreature("* Trancendent Set Bonus I Applied *", oPC);  
        if (iPieces == 4) FloatingTextStringOnCreature("* Trancendent Set Bonus II Applied *", oPC);  
        if (iPieces == 6) FloatingTextStringOnCreature("* Trancendent Set Completion Bonus Applied *", oPC);  
        if (iPieces == 2 || iPieces == 4 || iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_10), oPC);  
        if (iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_SCREEN_SHAKE), oPC);  
    }  
}  
  
void RobesOfEnlightenmentUnEquip(object oPC, int iPieces, int iFlag)  
{  
    RobesOfEnlightenmentApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 1) FloatingTextStringOnCreature("* Trancendent Set Bonus I Lost *", oPC);  
        if (iPieces == 3) FloatingTextStringOnCreature("* Trancendent Set Bonus II Lost *", oPC);  
        if (iPieces == 5) FloatingTextStringOnCreature("* Trancendent Set Completion Bonus Lost *", oPC);  
        if (iPieces == 1 || iPieces == 3 || iPieces == 5)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_EVIL_10), oPC);  
    }  
}

/* void RobesOfEnlightenmentEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_HOLY_10);
 eFinal = EffectVisualEffect(VFX_FNF_SCREEN_SHAKE);

 switch (iPieces)
        {
         case 1: {} break;

         case 2:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4, "RobesOfEnlightenment"));
                 if (iFlag==0)FloatingTextStringOnCreature("* Trancendent Set Bonus I Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 3:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusDR(oPC, 5, DAMAGE_POWER_PLUS_TEN, "RobesOfEnlightenment"));
                } break;
         case 4:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusDR(oPC, 5, DAMAGE_POWER_PLUS_TEN, "RobesOfEnlightenment"));
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4, "RobesOfEnlightenment"));
                 if (iFlag==0)FloatingTextStringOnCreature("* Trancendent Set Bonus II Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 5:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusDR(oPC, 5, DAMAGE_POWER_PLUS_TEN, "RobesOfEnlightenment"));
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4, "RobesOfEnlightenment"));
                } break;
           case 6:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusDR(oPC, 5, DAMAGE_POWER_PLUS_TEN, "RobesOfEnlightenment"));
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4, "RobesOfEnlightenment"));
                 DelayCommand(0.1, BonusDamage(oPC, DAMAGE_TYPE_SONIC, DAMAGE_BONUS_1d4, "RobesOfEnlightenment"));
                 DelayCommand(0.1, BonusRegen(oPC, 4, "RobesOfEnlightenment"));
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eFinal, oPC);
                 if (iFlag==0)FloatingTextStringOnCreature("* Trancendent Set Completion Bonus Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
           }

}
//////////////////////////////////////////////////////
void RobesOfEnlightenmentUnEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_EVIL_10);

 switch (iPieces)
        {
         case 1:
                {
                 SD_REMOVE(oPC);
                 FloatingTextStringOnCreature("* Trancendent Set Bonus I Lost *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
         case 2:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusDR(oPC, 5, DAMAGE_POWER_PLUS_TEN, "RobesOfEnlightenment"));
                 } break;
         case 3:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusDR(oPC, 5, DAMAGE_POWER_PLUS_TEN, "RobesOfEnlightenment"));
                  FloatingTextStringOnCreature("* Trancendent Set Bonus II Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
        case 4:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusDR(oPC, 5, DAMAGE_POWER_PLUS_TEN, "RobesOfEnlightenment"));
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4, "RobesOfEnlightenment"));
                 } break;
       case 5:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusDR(oPC, 5, DAMAGE_POWER_PLUS_TEN, "RobesOfEnlightenment"));
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_WISDOM, 4, "RobesOfEnlightenment"));
                  FloatingTextStringOnCreature("* Trancendent Set Completion Bonus Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 } break;
       }
}
 */

///////////////////////////////
//:Vestments of Rage
//:barbarian set
void VestmentsofRageApply(object oPC, int iPieces)  
{  
    RemoveSetEffects(oPC, "VestmentsofRage");  
    if (iPieces >= 2) BonusAbility(oPC, ABILITY_CONSTITUTION, 6, "VestmentsofRage");  
    if (iPieces >= 4) BonusDR(oPC, DAMAGE_POWER_PLUS_TEN, 10, "VestmentsofRage");  
    if (iPieces >= 6) BonusHaste(oPC, "VestmentsofRage");  
}  
  
void VestmentsofRageEquip(object oPC, int iPieces, int iFlag)  
{  
    VestmentsofRageApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 2) FloatingTextStringOnCreature("* Conan's Set Bonus I Applied *", oPC);  
        if (iPieces == 4) FloatingTextStringOnCreature("* Conan's Set Bonus II Applied *", oPC);  
        if (iPieces == 6) FloatingTextStringOnCreature("* Conan's Set Completion Bonus Applied *", oPC);  
        if (iPieces == 2 || iPieces == 4 || iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_10), oPC);  
        if (iPieces == 6)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_HOWL_WAR_CRY), oPC);  
    }  
}  
  
void VestmentsofRageUnEquip(object oPC, int iPieces, int iFlag)  
{  
    VestmentsofRageApply(oPC, iPieces);  
  
    if (iFlag == 0)  
    {  
        if (iPieces == 1) FloatingTextStringOnCreature("* Conan's Set Bonus I Lost *", oPC);  
        if (iPieces == 3) FloatingTextStringOnCreature("* Conan's Set Bonus II Lost *", oPC);  
        if (iPieces == 5) FloatingTextStringOnCreature("* Conan's Set Completion Bonus Lost *", oPC);  
        if (iPieces == 1 || iPieces == 3 || iPieces == 5)  
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_EVIL_10), oPC);  
    }  
}

/* void VestmentsofRageEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_HOLY_10);
 eFinal = EffectVisualEffect(VFX_FNF_HOWL_WAR_CRY);

 switch (iPieces)
        {
         case 1: {} break;

         case 2:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CONSTITUTION, 6));
                 if (iFlag==0)FloatingTextStringOnCreature("* Conan's Set Bonus I Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 3:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CONSTITUTION, 6));
                } break;

         case 4:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CONSTITUTION, 6));
                 DelayCommand(0.1, BonusDR(oPC, DAMAGE_POWER_PLUS_TEN, 10));
                 if (iFlag==0)FloatingTextStringOnCreature("* Conan's Set Bonus II Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
         case 5:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CONSTITUTION, 6));
                 DelayCommand(0.1, BonusDR(oPC, DAMAGE_POWER_PLUS_TEN, 10));
                } break;
         case 6:
                {
                 SD_REMOVE(oPC);
                 DelayCommand(0.1, BonusAbility(oPC, ABILITY_CONSTITUTION, 6));
                 DelayCommand(0.1, BonusDR(oPC, DAMAGE_POWER_PLUS_TEN, 10));
                 DelayCommand(0.1, BonusHaste(oPC));
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eFinal, oPC);
                 if (iFlag==0)FloatingTextStringOnCreature("* Conan's Set Completion Bonus Applied *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                } break;
           }

}
//////////////////////////////////////////////////////
void VestmentsofRageUnEquip(object oPC, int iPieces, int iFlag)
{
 eVis = EffectVisualEffect(VFX_FNF_LOS_EVIL_10);

 switch (iPieces)
        {
         case 1:
                {
                 SD_REMOVE(oPC);
                 FloatingTextStringOnCreature("* Conan's Set Bonus I Lost *", oPC);
                 if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
         case 2:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_CONSTITUTION, 6));
                 }; break;
         case 3:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_CONSTITUTION, 6));
                  FloatingTextStringOnCreature("* Conan's Set Bonus II Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
         case 4:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_CONSTITUTION, 6));
                  DelayCommand(0.1, BonusDR(oPC, DAMAGE_POWER_PLUS_TEN, 10));
                 }; break;
         case 5:
                 {
                  SD_REMOVE(oPC);
                  DelayCommand(0.1, BonusAbility(oPC, ABILITY_CONSTITUTION, 6));
                  DelayCommand(0.1, BonusDR(oPC, DAMAGE_POWER_PLUS_TEN, 10));
                  FloatingTextStringOnCreature("* Conan's Set Completion Bonus Lost *", oPC);
                  if (iFlag==0)ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oPC);
                 }; break;
       }

}
 */

////////////////////////////////////////////////////////////////////////////////
//:Reapply set bonuses after death
//:
//:
//:

void ApplySetBonus(object oPC)  
{  
    int iPieces;  
  
    iPieces = CountEquippedSetPieces(oPC, "Dorian's Battlegear");  
    if (iPieces > 0) DoriansBattlegearEquip(oPC, iPieces, 1);  
  
    iPieces = CountEquippedSetPieces(oPC, "Mystra's Rainment");  
    if (iPieces > 0) MystrasRainmentEquip(oPC, iPieces, 1);  
  
    iPieces = CountEquippedSetPieces(oPC, "Thera's Vestments");  
    if (iPieces > 0) TherasVestmentsEquip(oPC, iPieces, 1);  
  
    iPieces = CountEquippedSetPieces(oPC, "Shinobi's Garb");  
    if (iPieces > 0) ShinobisGarbEquip(oPC, iPieces, 1);  
  
    iPieces = CountEquippedSetPieces(oPC, "Benedict's Herald");  
    if (iPieces > 0) BenedictsHeraldEquip(oPC, iPieces, 1);  
  
    iPieces = CountEquippedSetPieces(oPC, "Armor of Divinity");  
    if (iPieces > 0) ArmorOfDivinityEquip(oPC, iPieces, 1);  
  
    iPieces = CountEquippedSetPieces(oPC, "Soothsayer's Regalia");  
    if (iPieces > 0) SoothsayersRegaliaEquip(oPC, iPieces, 1);  
  
    iPieces = CountEquippedSetPieces(oPC, "Robes of Enlightenment");  
    if (iPieces > 0) RobesOfEnlightenmentEquip(oPC, iPieces, 1);  
  
    iPieces = CountEquippedSetPieces(oPC, "Vestments of Rage");  
    if (iPieces > 0) VestmentsofRageEquip(oPC, iPieces, 1);  
}

/* void ApplySetBonus(object oPC)
{
 string sID, sSetName;
 int iPieces;
 object oItem;

 sID = "Dorian's Battlegear_equ";
 iPieces = GetLocalInt(oPC, sID);
 if (iPieces>0)DoriansBattlegearEquip(oPC, iPieces, 1);
 sID = "Mystra's Rainment_equ";
 iPieces = GetLocalInt(oPC, sID);
 if (iPieces>0)MystrasRainmentEquip(oPC, iPieces, 1);
 sID = "Thera's Vestments_equ";
 iPieces = GetLocalInt(oPC, sID);
 if (iPieces>0)TherasVestmentsEquip(oPC, iPieces, 1);
 sID = "Shinobi's Garb_equ";
 iPieces = GetLocalInt(oPC, sID);
 if (iPieces>0)ShinobisGarbEquip(oPC, iPieces, 1);
 sID = "Benedict's Herald_equ";
 iPieces = GetLocalInt(oPC, sID);
 if (iPieces>0)BenedictsHeraldEquip(oPC, iPieces, 1);
 sID = "Armor of Divinity_equ";
 iPieces = GetLocalInt(oPC, sID);
 if (iPieces>0)ArmorOfDivinityEquip(oPC, iPieces, 1);
 sID = "Soothsayer's Regalia_equ";
 iPieces = GetLocalInt(oPC, sID);
 if (iPieces>0)SoothsayersRegaliaEquip(oPC, iPieces, 1);
 sID = "Robes of Enlightenment_equ";
 iPieces = GetLocalInt(oPC, sID);
 if (iPieces>0)RobesOfEnlightenmentEquip(oPC, iPieces, 1);
 sID = "Vestments of Rage_equ";
 iPieces = GetLocalInt(oPC, sID);
 if (iPieces>0)VestmentsofRageEquip(oPC, iPieces, 1);
}
 */

///////////////////////
//: For Test Compiling
//: void main(){}


