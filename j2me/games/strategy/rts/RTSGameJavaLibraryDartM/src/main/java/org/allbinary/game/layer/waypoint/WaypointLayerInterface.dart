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
import 'package:allbinary/org/allbinary/animation/caption/CaptionAnimationHelperBase.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEvent.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/Waypoint2LogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper.dart';

abstract interface class WaypointLayerInterface {
    

    void init(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList);
    

    BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition);
    

    void setClosestGeographicMapCellHistory(BasicArrayList pathsList);
    

    void teleportTo(GeographicMapCellPosition geographicMapCellPosition);
    

    void setLoad(int resource);
    

    BasicArrayList getSurroundingGeographicMapCellPositionList();
    

    bool isSelected();
    

    bool shouldAddWaypointFromBuilding();
    

    bool isShowMoreCaptionStates();
    

    void trackTo(String reason);
    

    void trackToDXY(int dx, int dy);
    

    bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition);
    

    TrackingEvent getTrackingEvent();
    

    void allStop();
    

    bool isWaypointListEmptyOrOnlyTargets();
    

    GeographicMapCellPosition getCurrentGeographicMapCellPosition();
    

    GeographicMapCellPosition getTopLeftGeographicMapCellPosition();
    

    CaptionAnimationHelperBase getCaptionAnimationHelper();
    

    WaypointBehaviorBase getWaypointBehavior();
    

    WaypointLogHelper getWaypointLogHelper();
    

    Waypoint2LogHelper getWaypoint2LogHelper();
    

    WaypointRunnableLogHelper getWaypointRunnableLogHelper();
}

