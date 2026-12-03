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
// package org.allbinary.game.layer.unit

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/form/PrimaryWaypointHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/SensorAction.dart';
import 'package:allbinary/org/allbinary/game/layer/SensorActionFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/building/BuildingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitLayer.dart';

class UnitWaypointBehavior extends WaypointBehaviorBase implements WaypointEventListenerInterface {
    late CommonSeps commonSeps;
    late UnitWaypointStrings unitWaypointStrings;
    int longWeaponRange = 0;
    dynamic sensorAction;
    late TimeDelayHelper completeTimeDelayHelper;
    late GeographicMapCellHistory currentGeographicMapCellHistoryP;
    late GeographicMapCellPosition lastPathGeographicMapCellPosition;
    late GeographicMapCellPosition currentPathGeographicMapCellPosition;
    late CollidableDestroyableDamageableLayer FAKE_WAYPOINT_LAYER;
    late BasicArrayList targetList;
    late BasicArrayList possibleTargetList;
    late UnitLayer associatedAdvancedRTSGameLayer;
    bool moving = false;
    bool movingFromStopped = false;
    late BasicArrayList waypointPathsListP;
    int currentTargetDistance = 0;
    late CollidableDestroyableDamageableLayer currentTargetLayerInterfaceP;
    bool trackingWaypoint = false;
    late TimeDelayHelper repeatedToLong;

    // Java field initializers run after the base constructor
    void initFieldsUnitWaypointBehavior() {
    this.commonSeps = CommonSeps.getInstance();
    this.unitWaypointStrings = UnitWaypointStrings.getInstance();
    this.longWeaponRange = 0;
    this.sensorAction = SensorActionFactory.getInstance().ATTACK;
    
    
    this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
    
    
    
    this.moving = false;
    this.movingFromStopped = false;
    this.waypointPathsListP = BasicArrayListUtil.getInstance().getImmutableInstance();
    this.currentTargetDistance = Integer.MAX_VALUE;
    this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance();
    this.trackingWaypoint = false;
    this.repeatedToLong = TimeDelayHelper(22000);
    }
    

    UnitWaypointBehavior(UnitLayer associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer fakeWaypoint) {
        this.initFieldsUnitWaypointBehavior();
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        this.completeTimeDelayHelper = TimeDelayHelper(30000);
        this.targetList = BasicArrayListD();
        this.possibleTargetList = BasicArrayListD();
        this.setWaypointPathsList(BasicArrayListUtil.getInstance().getImmutableInstance());
        this.currentGeographicMapCellHistoryP = GeographicMapCellHistory();
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint;
    }
    

    void initRange(int weaponRange) {
        this.longWeaponRange = weaponRange ~/ 2;
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    @override
    void onWaypointEvent(covariant RTSLayerEvent event) {
        final AdvancedRTSGameLayer advancedRTSGameLayer = (event.getRtsLayer() as AdvancedRTSGameLayer);
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer);
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer);
        }
    }
    

    void addWaypointFromUser(AdvancedRTSGameLayer advancedRTSGameLayer) {
    }
    

    void addWaypointFromBuilding(AdvancedRTSGameLayer advancedRTSGameLayer) {
        if (advancedRTSGameLayer == PrimaryWaypointHelper.getInstance().getWaypointLayer() || advancedRTSGameLayer.getParentLayer() == this.associatedAdvancedRTSGameLayer.getParentLayer()) {
            if (!this.targetList.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed()) {
                    throw JException('Exception', "Trying to add a dead: " + jstr(advancedRTSGameLayer));
                }
                this.targetList.add(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetList);
            }
        }
    }
    

    @override
    bool isWaypointListEmptyOrOnlyTargets() {
        return false;
    }
    

    bool insertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer) {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName());
            if (rtsLayer.isDestroyed()) {
                throw JException('Exception', "Trying to add a dead: " + jstr(rtsLayer));
            }
            this.targetList.addAt(index, rtsLayer);
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetList);
            return true;
        }
        return false;
    }
    

    void move() {
        if (this.isMoving()) {
            this.setMovingFromStopped(false);
        } else {
            this.setMovingFromStopped(true);
        }
        this.setMoving(false);
    }
    

    void setRandomGeographicMapCellHistory(BasicArrayList pathsList) {
        final int size = pathsList.size();
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList);
        if (size > 0) {
            final BasicArrayList geographicMapCellPositionBasicArrayList = (BasicArrayListUtil.getInstance().getRandom(pathsList) as BasicArrayList);
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
    }
    

    void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList) {
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN);
        }
        this.currentGeographicMapCellHistoryP.init();
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint(true);
        this.getCompleteTimeDelayHelper().setStartTimeTNT();
    }
    

    bool canInsertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer) {
        if (this.targetList.size() > 4) {
        } else if (this.targetList.contains(rtsLayer)) {
        } else {
            return true;
        }
        return false;
    }
    

    void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition) {
    }
    

    void moveAwayFromBuilding(BuildingLayer buildingLayer) {
        final GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
        final BasicArrayList list = buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER)) {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface((this.FAKE_WAYPOINT_LAYER as CollidableDestroyableDamageableLayer));
                final BasicArrayList pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList);
            }
        }
    }
    

    @override
    bool needToMove() {
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove(this.associatedAdvancedRTSGameLayer, this);
        if (this.isTrackingWaypoint() || this.sensorAction == SensorActionFactory.getInstance().EVADE || (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && this.getCurrentTargetDistance() >= this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight())) {
            this.repeatedToLong.setStartTimeTNT();
            return true;
        }
        if (this.repeatedToLong.isTimeTNT()) {
            final String message = "Repeating too long: " + this.getMovementLogicAsString();
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
    }
    

    @override
    String getMovementLogicAsString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("isTrackingWaypoint: ");
        stringBuffer.appendboolean(this.isTrackingWaypoint());
        stringBuffer.append(" sensorAction: ");
        stringBuffer.append(this.sensorAction.name);
        stringBuffer.append(" getCurrentTargetLayerInterface: ");
        stringBuffer.append(StringUtil.getInstance().toString1(this.currentTargetLayerInterfaceP));
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(" Target Range: ");
            stringBuffer.appendint(this.getCurrentTargetDistance());
            stringBuffer.append(" >= ");
            stringBuffer.appendint((this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight()).toInt());
        }
        return stringBuffer.toString();
    }
    

    bool isMovingFromStopped() {
        return this.movingFromStopped;
    }
    

    void setMovingFromStopped(bool movingFromStopped) {
        this.movingFromStopped = movingFromStopped;
    }
    

    @override
    void setWaypointPathsList(covariant BasicArrayList waypointPathsList) {
        this.waypointPathsListP = waypointPathsList;
    }
    

    @override
    BasicArrayList getWaypointPathsList() {
        return this.waypointPathsListP;
    }
    

    bool isMoving() {
        return this.moving;
    }
    

    void setMoving(bool moving) {
        this.moving = moving;
    }
    

    @override
    bool isTrackingWaypoint() {
        return this.trackingWaypoint;
    }
    

    BasicArrayList getPossibleTargetList() {
        return this.possibleTargetList;
    }
    

    void setLastPathGeographicMapCellPosition(GeographicMapCellPosition lastPathGeographicMapCellPosition) {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getLastPathGeographicMapCellPosition() {
        return this.lastPathGeographicMapCellPosition;
    }
    

    void setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition currentPathGeographicMapCellPosition) {
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
    }
    

    @override
    GeographicMapCellPosition getCurrentPathGeographicMapCellPosition() {
        return this.currentPathGeographicMapCellPosition;
    }
    

    void setSensorAction(SensorAction sensorAction) {
        this.sensorAction = sensorAction;
    }
    

    SensorAction getSensorAction() {
        return this.sensorAction;
    }
    

    void setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer currentTargetLayerInterface) {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
    }
    

    @override
    CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface() {
        return this.currentTargetLayerInterfaceP;
    }
    

    void setCurrentTargetDistance(int currentTargetDistance) {
        this.currentTargetDistance = currentTargetDistance;
    }
    

    int getCurrentTargetDistance() {
        return this.currentTargetDistance;
    }
    

    TimeDelayHelper getCompleteTimeDelayHelper() {
        return this.completeTimeDelayHelper;
    }
    

    @override
    GeographicMapCellHistory getCurrentGeographicMapCellHistory() {
        return this.currentGeographicMapCellHistoryP;
    }
    

    void setTrackingWaypoint(bool trackingWaypoint) {
        this.trackingWaypoint = trackingWaypoint;
    }
}

