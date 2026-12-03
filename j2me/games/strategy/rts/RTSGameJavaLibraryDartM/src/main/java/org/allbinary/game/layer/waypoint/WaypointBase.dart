/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventListenerInterface.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';
import 'package:allbinary/org/allbinary/media/audio/NoSound.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/MultipassState.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';

class WaypointBase implements EventListenerInterface {
    static WaypointBase NULL_WAYPOINT_BASE = WaypointBase(NoSound.getInstance());
    late BasicArrayList connectedWaypointList;
    late Sound sound;
    late AllBinaryGameLayerManager allBinaryGameLayerManagerP;

    // Java field initializers run after the base constructor
    void initFieldsWaypointBase() {
    this.connectedWaypointList = BasicArrayListD();
    
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance();
    }
    

    WaypointBase(Sound sound) {
        this.initFieldsWaypointBase();
        this.sound = sound;
    }
    

    Sound getSound() {
        return this.sound;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager) {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
    }
    

    BasicArrayList getConnectedWaypointList() {
        return this.connectedWaypointList;
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    PathFindingInfo getPathFindingInfo(GeographicMapCellPosition geographicMapCellPosition) {
        throw JException('RuntimeException', '');
    }
    

    BasicArrayList getPathsList(GeographicMapCellPosition geographicMapCellPosition, PathFindingInfo pathFindingInfo, MultipassState multipassState) {
        throw JException('RuntimeException', '');
    }
    

    BasicArrayList getPathsListRunnable(GeographicMapCellPosition geographicMapCellPosition) {
        throw JException('RuntimeException', '');
    }
    

    BasicArrayList getPathsListFromCacheOnly(GeographicMapCellPosition geographicMapCellPosition) {
        throw JException('RuntimeException', '');
    }
    

    void visit(PathFindingLayerInterface unitLayer) {
    }
    

    void reset() {
    }
    

    int getType() {
        return 0;
    }
}

