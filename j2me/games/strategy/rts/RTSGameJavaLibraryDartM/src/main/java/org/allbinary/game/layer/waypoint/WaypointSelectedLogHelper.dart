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
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLogHelper.dart';

class WaypointSelectedLogHelper extends WaypointLogHelper {
    static final WaypointSelectedLogHelper instanceC = WaypointSelectedLogHelper();
    late LogUtil logUtil;
    late CommonSeps commonSeps;
    late StringUtil stringUtil;

    // Java field initializers run after the base constructor
    void initFieldsWaypointSelectedLogHelper() {
    this.logUtil = LogUtil.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.stringUtil = StringUtil.getInstance();
    }

    WaypointSelectedLogHelper() {
        this.initFieldsWaypointSelectedLogHelper();
    }
    

    static WaypointSelectedLogHelper getInstance() {
        return WaypointSelectedLogHelper.instanceC;
    }
    

    @override
    void onWaypointEvent(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant PathFindingLayerInterface advancedRTSGameLayer) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" onWaypointEvent: ");
        stringBuffer.append(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() != null) {
            stringBuffer.append(" With Parent: ");
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(stringBuffer.toString(), this, "onWaypointEvent");
    }
    

    @override
    void addWaypointFromBuilding(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant PathFindingLayerInterface advancedRTSGameLayer) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Adding Waypoint: ");
        stringBuffer.append(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() != null) {
            stringBuffer.append(" With Parent: ");
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent");
    }
    

    @override
    void addWaypointFromBuildingList(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant PathFindingLayerInterface advancedRTSGameLayer, covariant BasicArrayList list) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.append(this.stringUtil.toString1(list));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent");
    }
    

    @override
    void insertWaypoint(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, int index, covariant CollidableDestroyableDamageableLayer rtsLayer, covariant String waypointName) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(" Insert: ");
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(" for Waypoint: ");
        this.logUtil.putF(stringBuffer.toString(), this, "selected: insertWaypoint");
    }
    

    @override
    void insertWaypointList(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, int index, covariant CollidableDestroyableDamageableLayer rtsLayer, covariant String waypointName, covariant BasicArrayList list) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(" Insert: ");
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.append(this.stringUtil.toString1(list));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: insertWaypoint");
    }
    

    @override
    void setRandomGeographicMapCellHistoryList(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant BasicArrayList pathsList) {
        final int size = pathsList.size();
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(CommonLabels.getInstance().START);
        stringBuffer.appendint(size);
        stringBuffer.append(" -> ");
        stringBuffer.append(this.stringUtil.toString1(pathsList));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setRandomGeographicMapCellHistory");
    }
    

    @override
    void moveAwayFromBuilding(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Trying to move away from building").toString(), this, "selected: moveAwayFromBuilding");
    }
    

    @override
    void needToMove(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase unitWaypointBehavior) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(unitWaypointBehavior.getMovementLogicAsString()).toString(), this, "needToMove");
    }
    

    @override
    void setRandomGeographicMapCellHistory(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" pathsList is null").toString(), this, "setRandomGeographicMapCellHistory");
    }
    

    @override
    void setCurrentPathGeographicMapCellPosition(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, dynamic existingCurrentPathGeographicMapCellPosition, covariant GeographicMapCellPosition currentPathGeographicMapCellPosition) {
        if (existingCurrentPathGeographicMapCellPosition == null) {
            this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" currentPathGeographicMapCellPosition: ").append(this.stringUtil.toString1(currentPathGeographicMapCellPosition)).toString(), this, "setCurrentPathGeographicMapCellPosition");
        }
    }
    

    @override
    void setNextUnvisitedPathGeographicMapCellPosition(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant GeographicMapCellPosition existingNextUnvisitedPathGeographicMapCellPosition, covariant GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition) {
        if (!identical(existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition)) {
            this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" nextUnvisitedPathGeographicMapCellPosition: ").append(this.stringUtil.toString1(nextUnvisitedPathGeographicMapCellPosition)).toString(), this, "setNextUnvisitedPathGeographicMapCellPosition");
        }
    }
}

