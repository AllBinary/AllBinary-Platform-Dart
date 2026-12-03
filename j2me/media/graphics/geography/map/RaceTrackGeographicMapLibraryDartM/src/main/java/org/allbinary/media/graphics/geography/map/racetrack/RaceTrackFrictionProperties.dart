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
// package org.allbinary.media.graphics.geography.map.racetrack

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/physics/friction/FrictionData.dart';

class RaceTrackFrictionProperties {
    int ROAD_FRICTION_NOMINATOR = 0;
    int GROUND_FRICTION_NOMINATOR = 0;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackFrictionProperties() {
    
    
    }
    

    RaceTrackFrictionProperties(int roadFriction, int groundFriction) {
        this.initFieldsRaceTrackFrictionProperties();
        this.ROAD_FRICTION_NOMINATOR = ((FrictionData.getFrictionDenominator() - roadFriction).toInt()) as int;
        this.GROUND_FRICTION_NOMINATOR = ((FrictionData.getFrictionDenominator() - groundFriction).toInt()) as int;
    }
    

    int getRoadFrictionNominator() {
        return this.ROAD_FRICTION_NOMINATOR;
    }
    

    int getGroundFrictionNominator() {
        return this.GROUND_FRICTION_NOMINATOR;
    }
}

