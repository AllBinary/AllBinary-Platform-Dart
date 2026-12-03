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
// package org.allbinary.game.input.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLayer.dart';

class PrimaryWaypointHelper {
    static final PrimaryWaypointHelper instance = PrimaryWaypointHelper();
    late PathFindingLayerInterface waypointLayer;

    // Java field initializers run after the base constructor
    void initFieldsPrimaryWaypointHelper() {
    this.waypointLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    }
    

    static PrimaryWaypointHelper getInstance() {
        return PrimaryWaypointHelper.instance;
    }
    

    PrimaryWaypointHelper() {
        this.initFieldsPrimaryWaypointHelper();
    }
    

    PathFindingLayerInterface getWaypointLayer() {
        return this.waypointLayer;
    }
    

    void setWaypointLayer(WaypointLayer waypointLayer) {
        this.waypointLayer = waypointLayer;
    }
}

