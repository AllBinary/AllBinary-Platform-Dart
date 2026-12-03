/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.behavior.topview

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/physics/FrictionProperties.dart';
import 'package:allbinary/org/allbinary/game/physics/friction/FrictionData.dart';

class CharacterFrictionProperties extends FrictionProperties {
    int WATER_FRICTION_NOMINATOR = 0;
    int AIR_FRICTION_NOMINATOR = 0;
    int COLLISION_FRICTION_NOMINATOR = 0;

    // Java field initializers run after the base constructor
    void initFieldsCharacterFrictionProperties() {
    
    
    
    }
    

    CharacterFrictionProperties(int airFriction, int waterFriction, int collisionFriction) {
        this.initFieldsCharacterFrictionProperties();
        this.AIR_FRICTION_NOMINATOR = ((FrictionData.getFrictionDenominator() - airFriction).toInt()) as int;
        this.COLLISION_FRICTION_NOMINATOR = ((FrictionData.getFrictionDenominator() - collisionFriction).toInt()) as int;
        this.WATER_FRICTION_NOMINATOR = ((FrictionData.getFrictionDenominator() - waterFriction).toInt()) as int;
    }
    

    int getWATER_FRICTION_NOMINATOR() {
        return this.WATER_FRICTION_NOMINATOR;
    }
    

    int getAIR_FRICTION_NOMINATOR() {
        return this.AIR_FRICTION_NOMINATOR;
    }
    

    int getCOLLISION_FRICTION_NOMINATOR() {
        return this.COLLISION_FRICTION_NOMINATOR;
    }
}

