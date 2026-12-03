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
import 'package:allbinary/org/allbinary/game/combat/damage/PtsDamageFloaters.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/graphics/hud/BasicHudFactory.dart';
import 'package:allbinary/org/allbinary/game/health/HealthBar.dart';
import 'package:allbinary/org/allbinary/game/health/HealthBarTwodAnimation.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEvent.dart';
import 'package:allbinary/org/allbinary/graphics/paint/NullPaintable.dart';
import 'package:allbinary/org/allbinary/graphics/paint/Paintable.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/game/layer/building/BuildingLayer.dart';

class BuildingPropertiesFactory {
    static final BuildingPropertiesFactory instance = BuildingPropertiesFactory();
    late Paintable damageFloatersPaintableInterface;

    // Java field initializers run after the base constructor
    void initFieldsBuildingPropertiesFactory() {
    this.damageFloatersPaintableInterface = NullPaintable.getInstance();
    }

    BuildingPropertiesFactory() {
        this.initFieldsBuildingPropertiesFactory();
    }
    

    static BuildingPropertiesFactory getInstance() {
        return BuildingPropertiesFactory.instance;
    }
    

    int getEfficiencyPerLevel(BuildingLayer buildingLayer) {
        return (10000 ~/ buildingLayer.getMaxLevel() + (10000).remainder(buildingLayer.getMaxLevel())) as int;
    }
    

    DamageFloaters getDamageFloaters(BuildingLayer buildingLayer) {
        DamageFloaters damageFloaters = DamageFloaters.getInstance();
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS)) {
            damageFloaters = PtsDamageFloaters(buildingLayer);
            this.damageFloatersPaintableInterface = damageFloaters;
        } else {
            damageFloaters = DamageFloaters();
        }
        return damageFloaters;
    }
    

    Paintable getHealthBar(BuildingLayer buildingLayer) {
        Paintable healthBar = NullPaintable.getInstance();
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS)) {
            healthBar = HealthBar(buildingLayer, buildingLayer.getHealthInterface(), HealthBarTwodAnimation(((buildingLayer as dynamic) as AllBinaryLayer), BasicHudFactory.getInstance().BOTTOMLEFT), -1);
        }
        return healthBar;
    }
    

    ABHashtable getHashtable() {
        return StdUtil.getInstance().createHashtable();
    }
    

    TrackingEvent getTrackingEvent(BuildingLayer buildingLayer) {
        return TrackingEvent(buildingLayer);
    }
}

