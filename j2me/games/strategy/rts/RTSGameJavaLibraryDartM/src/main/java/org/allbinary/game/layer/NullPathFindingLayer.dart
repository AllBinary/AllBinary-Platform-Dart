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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/caption/CaptionAnimationHelperBase.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/Waypoint2LogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEvent.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/GeographicMapCellPositionAreaBase.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer2LogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';

class NullPathFindingLayer implements PathFindingLayerInterface {
    static final NullPathFindingLayer NULL_PATH_FINDING_LAYER = NullPathFindingLayer();
    

    @override
    String getName() {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicArrayList getEndGeographicMapCellPositionList() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool shouldHandleStartSameAsEnd() {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea() {
        throw JException('RuntimeException', '');
    }
    

    @override
    SelectionHudPaintable getHudPaintable() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void handleCost(covariant PathFindingLayerInterface ownerLayer) {
        throw JException('RuntimeException', '');
    }
    

    @override
    PathFindingLayerInterface getParentLayer() {
        throw JException('RuntimeException', '');
    }
    

    @override
    RTSLayer2LogHelper getRTSLayer2LogHelper() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setTarget(covariant PathFindingLayerInterface targetGameLayer) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void init(covariant GeographicMapCellHistory geographicMapCellHistory, covariant BasicArrayList geographicMapCellPositionBasicArrayList) {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicArrayList getMoveOutOfBuildAreaPath(covariant GeographicMapCellPosition geographicMapCellPosition) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setClosestGeographicMapCellHistory(covariant BasicArrayList pathsList) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void teleportTo(covariant GeographicMapCellPosition geographicMapCellPosition) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setLoad(int resource) {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicArrayList getSurroundingGeographicMapCellPositionList() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool isSelected() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool shouldAddWaypointFromBuilding() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool isShowMoreCaptionStates() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void trackTo(covariant String reason) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void trackToDXY(int dx, int dy) {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool buildingChase(covariant AllBinaryLayer allbinaryLayer, covariant GeographicMapCellPosition cellPosition) {
        throw JException('RuntimeException', '');
    }
    

    @override
    TrackingEvent getTrackingEvent() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void allStop() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool isWaypointListEmptyOrOnlyTargets() {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellPosition getCurrentGeographicMapCellPosition() {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellPosition getTopLeftGeographicMapCellPosition() {
        throw JException('RuntimeException', '');
    }
    

    @override
    CaptionAnimationHelperBase getCaptionAnimationHelper() {
        throw JException('RuntimeException', '');
    }
    

    @override
    WaypointBehaviorBase getWaypointBehavior() {
        throw JException('RuntimeException', '');
    }
    

    @override
    WaypointLogHelper getWaypointLogHelper() {
        throw JException('RuntimeException', '');
    }
    

    @override
    Waypoint2LogHelper getWaypoint2LogHelper() {
        throw JException('RuntimeException', '');
    }
    

    @override
    WaypointRunnableLogHelper getWaypointRunnableLogHelper() {
        throw JException('RuntimeException', '');
    }
    

    @override
    List<Group?> getGroupInterface() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool isDestroyed() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getSourceId() {
        throw JException('RuntimeException', '');
    }
}

