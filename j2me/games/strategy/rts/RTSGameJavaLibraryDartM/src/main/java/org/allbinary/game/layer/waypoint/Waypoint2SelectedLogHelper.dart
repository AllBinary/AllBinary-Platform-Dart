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
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/math/PositionStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/Waypoint2LogHelper.dart';

class Waypoint2SelectedLogHelper extends Waypoint2LogHelper {
    static final Waypoint2SelectedLogHelper instanceC = Waypoint2SelectedLogHelper();
    late LogUtil logUtil;
    late CommonSeps commonSeps;
    late PositionStrings positionStrings;
    late StringUtil stringUtil;
    late String ENEMY_POSSIBLE_TARGET;
    late String CLOSE_RANGE;
    late String SENSOR_RANGE;
    late String ONLY_TARGETS;
    late String SHORTER_THAN_CURRENT_TARGET_DISTANCE;
    late String CURRENT_TARGET_DESTROYED;
    late String CURRENT_TARGET_NOT_AVAILABLE;
    late String PROCESS_POSSIBLE_TARGET;

    // Java field initializers run after the base constructor
    void initFieldsWaypoint2SelectedLogHelper() {
    this.logUtil = LogUtil.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.positionStrings = PositionStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.ENEMY_POSSIBLE_TARGET = " Enemy Possible Target: ";
    this.CLOSE_RANGE = "closeRange: ";
    this.SENSOR_RANGE = " sensorRange: ";
    this.ONLY_TARGETS = " Only Targets: ";
    this.SHORTER_THAN_CURRENT_TARGET_DISTANCE = " isShorterThanCurrentTargetDistance: ";
    this.CURRENT_TARGET_DESTROYED = " isCurrentTargetDestroyed: ";
    this.CURRENT_TARGET_NOT_AVAILABLE = " isCurrentTargetNotAvailable: ";
    this.PROCESS_POSSIBLE_TARGET = "selected: processPossibleTarget1";
    }

    Waypoint2SelectedLogHelper() {
        this.initFieldsWaypoint2SelectedLogHelper();
    }
    

    static Waypoint2LogHelper getInstance() {
        return Waypoint2SelectedLogHelper.instanceC;
    }
    

    @override
    void initRange(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, int closeRange, int sensorRange) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.CLOSE_RANGE);
        stringBuffer.appendint(closeRange);
        stringBuffer.append(this.SENSOR_RANGE);
        stringBuffer.appendint(sensorRange);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: initRange");
    }
    

    @override
    void processPossibleTarget(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase waypointBehaviorBase, covariant PathFindingLayerInterface layerInterface, int anotherTargetDistance, bool isShorterThanCurrentTargetDistance, bool isCurrentTargetDestroyed) {
        if (waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets() && waypointBehaviorBase.isInSensorRange(((layerInterface as dynamic) as CollidableDestroyableDamageableLayer), anotherTargetDistance)) {
            final StringMaker stringBuffer = StringMaker();
            stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
            stringBuffer.append(this.ONLY_TARGETS);
            stringBuffer.appendboolean(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets());
            stringBuffer.append(this.SHORTER_THAN_CURRENT_TARGET_DISTANCE);
            stringBuffer.appendboolean(isShorterThanCurrentTargetDistance);
            stringBuffer.append(this.CURRENT_TARGET_DESTROYED);
            stringBuffer.appendboolean(isCurrentTargetDestroyed);
            stringBuffer.append(this.CURRENT_TARGET_NOT_AVAILABLE);
            stringBuffer.appendboolean((waypointBehaviorBase.getCurrentTargetLayerInterface() == null));
            this.logUtil.putF(stringBuffer.toString(), this, this.PROCESS_POSSIBLE_TARGET);
        }
    }
    

    @override
    void processSetTarget(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase waypointBehaviorBase, covariant PathFindingLayerInterface layerInterface, int anotherTargetDistance) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" anotherTargetDistance: ");
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processPossibleTarget2");
    }
    

    @override
    void processPossibleTargetCloser(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase waypointBehaviorBase, covariant PathFindingLayerInterface layerInterface, int anotherTargetDistance) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" anotherTargetDistance: ");
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processPossibleTarget3");
    }
    

    @override
    void setTarget(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase waypointBehaviorBase, covariant PathFindingLayerInterface layerInterface, int anotherTargetDistance) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointBehaviorBase.getName());
        stringBuffer.append(" targeting: ");
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" at: ");
        stringBuffer.appendint(anotherTargetDistance);
        stringBuffer.append(" instead of: ");
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setTarget");
    }
    

    @override
    void setTargetPath(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF("Target Destroyed", this, "selected: setTargetPath");
    }
    

    @override
    void setTargetPathIgnoreNewPath(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase waypointBehaviorBase) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Set Path To Target: ");
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetLayerInterface().getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.stringUtil.toString1(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setTargetPath");
    }
    

    @override
    void processWaypoint(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase waypointBehaviorBase, covariant PathFindingLayerInterface targetLayer, int size) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Size: ");
        stringBuffer.appendint(size);
        stringBuffer.append(" Waypoint: ");
        stringBuffer.append(targetLayer.getName());
        stringBuffer.append(" Target: ");
        stringBuffer.append(this.stringUtil.toString1(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        stringBuffer.append(" isTrackingWaypoint: ");
        stringBuffer.appendboolean(waypointBehaviorBase.isTrackingWaypoint());
        stringBuffer.append(" WaypointOverridesAttacking: ");
        stringBuffer.appendboolean(waypointBehaviorBase.isWaypointOverridesAttacking());
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint");
    }
    

    @override
    void processWaypointTracked(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase waypointBehaviorBase) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" currentPathGeographicMapCellPosition: ");
        stringBuffer.append(this.stringUtil.toString1(waypointBehaviorBase.getCurrentPathGeographicMapCellPosition()));
        stringBuffer.append(" nextUnvisitedPathGeographicMapCellPosition: ");
        stringBuffer.append(this.stringUtil.toString1(waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()));
        stringBuffer.append(" Tracked: ");
        stringBuffer.append(this.stringUtil.toString1(waypointBehaviorBase.getCurrentGeographicMapCellHistory().getTracked()));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint");
    }
    

    @override
    void processWaypointTrackedVisit(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant GeographicMapCellPosition geographicMapCellPosition) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Visited: ");
        stringBuffer.append(this.stringUtil.toString1(geographicMapCellPosition));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint");
    }
    

    @override
    void processWaypointTrackedWithoutProgress(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant String reason) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(reason).toString(), this, "turnTo");
    }
    

    @override
    void wander(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(associatedAdvancedRTSGameLayer.getName(), this, "wander");
    }
    

    @override
    void targetDestroyed(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Target Destroyed").toString(), this, "selected: processTargeting");
    }
    

    @override
    void processTargeting(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processTargeting");
    }
    

    @override
    void processTargetingNonWayPoint(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Targeting Non Waypoint ");
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processTargeting");
    }
    

    @override
    void removeWaypoint(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase unitWaypointBehavior2, covariant PathFindingLayerInterface waypointLayer, covariant String reason) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(unitWaypointBehavior2.getName());
        stringBuffer.append(" remove: ");
        stringBuffer.append(waypointLayer.getName());
        stringBuffer.append(" because: ");
        stringBuffer.append(reason);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: removeWaypoint");
    }
    

    @override
    void removeWaypointList(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant WaypointBehaviorBase unitWaypointBehavior2, covariant BasicArrayList list) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(unitWaypointBehavior2.getName());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.append(this.stringUtil.toString1(list));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: removeWaypoint");
    }
    

    @override
    void removeWaypointClear(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Clearing removed waypoint").toString(), this, "selected: removeWaypoint");
    }
    

    @override
    void clearTarget(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Cleared Target").toString(), this, "selected: clearTarget");
    }
    

    @override
    void addWaypointFromUser(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer, covariant PathFindingLayerInterface advancedRTSGameLayer) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Adding Waypoint to Selected: ");
        stringBuffer.append(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() != null) {
            stringBuffer.append(" With Parent: ");
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent");
    }
    

    @override
    void targetMovedSoRetarget(covariant PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" - target moved so retargeting").toString(), this, "turnTo");
    }
}

