/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/physics/FrictionProperties.dart';
import 'package:allbinary/org/allbinary/game/physics/friction/FrictionData.dart';

class VehicleFrictionProperties extends FrictionProperties {
    int TIRE_FRICTION_NOMINATOR = 0;
    int BRAKE_FRICTION_NOMINATOR = 0;
    int AIR_FRICTION_NOMINATOR = 0;
    int CRASH_FRICTION_NOMINATOR = 0;

    // Java field initializers run after the base constructor
    void initFieldsVehicleFrictionProperties() {
    
    
    
    
    }
    

    VehicleFrictionProperties(int tireFriction, int brakeFriction, int airFriction, int crashFriction) {
        this.initFieldsVehicleFrictionProperties();
        this.TIRE_FRICTION_NOMINATOR = ((FrictionData.getFrictionDenominator() - tireFriction).toInt()) as int;
        this.BRAKE_FRICTION_NOMINATOR = ((FrictionData.getFrictionDenominator() - brakeFriction).toInt()) as int;
        this.AIR_FRICTION_NOMINATOR = ((FrictionData.getFrictionDenominator() - airFriction).toInt()) as int;
        this.CRASH_FRICTION_NOMINATOR = ((FrictionData.getFrictionDenominator() - crashFriction).toInt()) as int;
    }
    

    int getTireFrictionNominator() {
        return this.TIRE_FRICTION_NOMINATOR;
    }
    

    int getBrakeFrictionNominator() {
        return this.BRAKE_FRICTION_NOMINATOR;
    }
    

    int getAirFrictionNominator() {
        return this.AIR_FRICTION_NOMINATOR;
    }
    

    int getCrashFrictionNominator() {
        return this.CRASH_FRICTION_NOMINATOR;
    }
}

