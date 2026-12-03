/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointBase.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/tick/TickableInterface.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';

class WaypointBehaviorBase implements TickableInterface {
    late BasicArrayList ownedWaypointList;
    bool waypointOverridesAttacking = false;
    late WaypointBase waypoint;
    late BasicArrayList steeringVisitorList;

    // Java field initializers run after the base constructor
    void initFieldsWaypointBehaviorBase() {
    
    this.waypointOverridesAttacking = true;
    this.waypoint = WaypointBase.NULL_WAYPOINT_BASE;
    this.steeringVisitorList = BasicArrayListD();
    }
    

    WaypointBehaviorBase() {
        this.initFieldsWaypointBehaviorBase();
        this.ownedWaypointList = BasicArrayListS(1);
    }
    

    @override
    String getName() {
        return jClassName(this);
    }
    

    bool isRunning() {
        return false;
    }
    

    @override
    void processTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
    }
    

    BasicArrayList getOwnedWaypointList() {
        return this.ownedWaypointList;
    }
    

    WaypointBase getWaypoint() {
        return this.waypoint;
    }
    

    void setWaypoint(WaypointBase waypoint) {
        this.waypoint = waypoint;
    }
    

    BasicArrayList getSteeringVisitorList() {
        return this.steeringVisitorList;
    }
    

    String getMovementLogicAsString() {
        throw JException('RuntimeException', '');
    }
    

    bool isWaypointListEmptyOrOnlyTargets() {
        throw JException('RuntimeException', '');
    }
    

    bool isInSensorRange(CollidableDestroyableDamageableLayer layerInterface, int targetDistance) {
        throw JException('RuntimeException', '');
    }
    

    CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface() {
        throw JException('RuntimeException', '');
    }
    

    String getCurrentTargetingStateString() {
        throw JException('RuntimeException', '');
    }
    

    bool isTrackingWaypoint() {
        throw JException('RuntimeException', '');
    }
    

    GeographicMapCellPosition getCurrentPathGeographicMapCellPosition() {
        throw JException('RuntimeException', '');
    }
    

    GeographicMapCellHistory getCurrentGeographicMapCellHistory() {
        throw JException('RuntimeException', '');
    }
    

    bool isWaypointOverridesAttacking() {
        return this.waypointOverridesAttacking;
    }
    

    GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition() {
        throw JException('RuntimeException', '');
    }
    

    bool needToMove() {
        throw JException('RuntimeException', '');
    }
    

    void setWaypointPathsList(BasicArrayList waypointPathsList) {
        throw JException('RuntimeException', '');
    }
    

    BasicArrayList getWaypointPathsList() {
        throw JException('RuntimeException', '');
    }
    

    void setTarget(PathFindingLayerInterface layerInterface) {
        throw JException('RuntimeException', '');
    }
    

    void setTargetWithDistance(PathFindingLayerInterface layerInterface, int anotherTargetDistance) {
        throw JException('RuntimeException', '');
    }
    

    void clearTarget() {
        throw JException('RuntimeException', '');
    }
    

    void updatePathOnTargetMove(String reason) {
    }
}

