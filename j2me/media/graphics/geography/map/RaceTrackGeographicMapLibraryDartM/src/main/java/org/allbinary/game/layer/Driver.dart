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
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/Aggression.dart';

class Driver {
    static final Driver NULL_DRIVER = Driver(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), Aggression(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0)));
    late int turnSpeed;
    late int trackPathSelectionSkill;
    late Aggression aggression;

    // Java field initializers run after the base constructor
    void initFieldsDriver() {
    this.turnSpeed = SmallIntegerSingletonFactory.getInstance().getAt(0);
    this.trackPathSelectionSkill = SmallIntegerSingletonFactory.getInstance().getAt(0);
    
    }
    

    Driver(int turnSpeed, int trackPathSelectionSkill, Aggression aggression) {
        this.initFieldsDriver();
        this.setTurnSpeed(turnSpeed);
        this.setTrackPathSelectionSkill(trackPathSelectionSkill);
        this.aggression = aggression;
    }
    

    int getTurnSpeed() {
        return this.turnSpeed;
    }
    

    void setTurnSpeed(int turnSpeed) {
        this.turnSpeed = turnSpeed;
    }
    

    int getTrackPathSelectionSkill() {
        return this.trackPathSelectionSkill;
    }
    

    void setTrackPathSelectionSkill(int trackPathSelectionSkill) {
        this.trackPathSelectionSkill = trackPathSelectionSkill;
    }
    

    Aggression getAggression() {
        return this.aggression;
    }
    

    void setAggression(Aggression aggression) {
        this.aggression = aggression;
    }
}

