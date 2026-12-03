/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer.building

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/combat/damage/DamageFloaters.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEvent.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEventHandler.dart';
import 'package:allbinary/org/allbinary/graphics/paint/NullPaintable.dart';
import 'package:allbinary/org/allbinary/graphics/paint/Paintable.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/game/layer/building/BuildingPropertiesFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/building/BuildingLayer.dart';

class SimulatedBuildingPropertiesFactory extends BuildingPropertiesFactory {
    static final SimulatedBuildingPropertiesFactory instanceC = SimulatedBuildingPropertiesFactory();
    

    static SimulatedBuildingPropertiesFactory getInstance() {
        return SimulatedBuildingPropertiesFactory.instanceC;
    }
    

    @override
    int getEfficiencyPerLevel(covariant BuildingLayer buildingLayer) {
        return 0;
    }
    

    @override
    DamageFloaters getDamageFloaters(covariant BuildingLayer buildingLayer) {
        final DamageFloaters damageFloaters = DamageFloaters.getInstance();
        this.damageFloatersPaintableInterface = damageFloaters;
        return damageFloaters;
    }
    

    @override
    Paintable getHealthBar(covariant BuildingLayer buildingLayer) {
        return NullPaintable.getInstance();
    }
    

    @override
    ABHashtable getHashtable() {
        return StdUtil.getInstance().NULL_TABLE;
    }
    

    @override
    TrackingEvent getTrackingEvent(covariant BuildingLayer buildingLayer) {
        return TrackingEvent(TrackingEventHandler.getInstance());
    }
}

