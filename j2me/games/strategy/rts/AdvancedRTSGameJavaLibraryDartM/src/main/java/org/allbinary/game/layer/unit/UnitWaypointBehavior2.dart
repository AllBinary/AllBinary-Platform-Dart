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
import 'package:allbinary/org/allbinary/J2MEUtil.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/layer/SteeringVisitor.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/MultipassWaypointPathRunnable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointPathRunnable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointPathRunnableBase.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointBase.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEventHandler.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/java/bool/BooleanFactory.dart';
import 'package:allbinary/org/allbinary/math/LayerDistanceUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/thread/PathFindingThreadPool.dart';
import 'package:allbinary/org/allbinary/thread/ThreadPool.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitLayer.dart';

class UnitWaypointBehavior2 extends UnitWaypointBehavior {
    static final BasicArrayList runningWaypointPathList = BasicArrayListD();
    static const String TARGET_DISTANCE = "Target Distance";
    static const String TARGET_LAYER = "Target Layer";
    late LogUtil logUtil;
    late UnitWaypointStrings unitWaypointStrings_jfield;
    late BasicColorFactory basicColorFactory;
    late LayerDistanceUtil layerDistanceUtil;
    late ThreadPool pathFindingThreadPool;
    late TimeDelayHelper progressTimeDelayHelper;
    late BasicArrayList wanderPathsList;
    late WaypointPathRunnableBase waypointPathRunnable;
    int sensorRange = 0;
    int closeRange = 0;
    dynamic nextUnvisitedPathGeographicMapCellPosition;
    late GeographicMapCellPosition afterNextUnvisitedPathGeographicMapCellPosition;
    bool waitingOnTargetPath = false;
    bool waitingOnWaypointPath = false;
    late CollidableDestroyableDamageableLayer targetWithoutCachedPathLayerInterface;
    late BuildingSteeringVisitor buildingSteeringVisitor;

    // Java field initializers run after the base constructor
    void initFieldsUnitWaypointBehavior2() {
    this.logUtil = LogUtil.getInstance();
    this.unitWaypointStrings_jfield = UnitWaypointStrings.getInstance();
    this.basicColorFactory = BasicColorFactory.getInstance();
    this.layerDistanceUtil = LayerDistanceUtil.getInstance();
    this.pathFindingThreadPool = PathFindingThreadPool.getInstance();
    
    
    
    this.sensorRange = 0;
    this.closeRange = 0;
    this.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.waitingOnTargetPath = false;
    this.waitingOnWaypointPath = false;
    this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
    this.buildingSteeringVisitor = BuildingSteeringVisitor(this);
    }
    

    UnitWaypointBehavior2(UnitLayer ownerAdvancedRTSGameLayer, AdvancedRTSGameLayer fakeWaypoint) : super(ownerAdvancedRTSGameLayer, fakeWaypoint) {
        this.initFieldsUnitWaypointBehavior2();
        
        this.progressTimeDelayHelper = TimeDelayHelper(5000);
        this.wanderPathsList = BasicArrayListD();
        final Features features = Features.getInstance();
        this.waypointPathRunnable = (J2MEUtil.isHTML() ? MultipassWaypointPathRunnable() : WaypointPathRunnable());
    }
    

    @override
    void initRange(int weaponRange) {
        super.initRange(weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = (weaponRange * 4) as int;
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
    }
    

    @override
    GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition() {
        return this.nextUnvisitedPathGeographicMapCellPosition;
    }
    

    @override
    bool isRunning() {
        if (this.waypointPathRunnable.isRunning()) {
            return true;
        } else {
            return false;
        }
    }
    

    @override
    void processTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
        if (this.waypointPathRunnable.isRunning()) {
            if (this.waypointPathsListP != UnitWaypointBehavior2.runningWaypointPathList) {
                this.waypointPathRunnable.setRunning(false);
                if (this.waitingOnTargetPath) {
                    this.setTargetPath();
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath((this.waypointPathRunnable.getTargetLayer() as AdvancedRTSGameLayer));
                } else {
                    throw JException('Exception', "Should not happen");
                }
            } else {
                return;
            }
        }
        this.processTargetList();
        if (!this.waypointPathRunnable.isRunning()) {
            this.processWaypoint();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.processTargeting();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.teleportIfNoProgress();
        } else {
            return;
        }
    }
    

    void onEnemyMovement(AdvancedRTSGameLayer layerInterface) {
        final int anotherTargetDistance = this.layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface);
        if (layerInterface == this.currentTargetLayerInterfaceP) {
            this.setCurrentTargetDistance(anotherTargetDistance);
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
    }
    

    void processPossibleTarget(AdvancedRTSGameLayer layerInterface, int anotherTargetDistance) {
        bool isShorterThanCurrentTargetDistance = this.getCurrentTargetDistance() > anotherTargetDistance;
        bool isCurrentTargetDestroyed = this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && this.currentTargetLayerInterfaceP.isDestroyed();
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget(layerInterface, anotherTargetDistance);
        } else if (this.isCloseRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget(layerInterface, anotherTargetDistance);
        }
    }
    

    void teleportIfNoProgress() {
        if (this.isTrackingWaypoint() || this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed()) {
            if (this.progressTimeDelayHelper.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPosition);
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                final GeographicMapCellPosition geographicMapCellPosition = (this.currentGeographicMapCellHistoryP.getTracked().get((this.currentGeographicMapCellHistoryP.getSize() - 1).toInt()) as GeographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
    }
    

    @override
    void setTarget([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) && p0 is AdvancedRTSGameLayer && p1 is int) {
            this.setTarget$2(p0, p1);
            return;
        }
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is PathFindingLayerInterface) {
            this.setTarget$1(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'setTarget');
    }

    dynamic setTarget$1(covariant dynamic p0) {
        throw JException('AbstractMethodError', 'setTarget');
    }

    void setTarget$2(AdvancedRTSGameLayer layerInterface, int anotherTargetDistance) {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.TARGET, BasicColorFactory.getInstance().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface(layerInterface);
        this.setTrackingWaypoint(false);
        this.targetList.clear();
        if (!this.isCloseRange(layerInterface, anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            final GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            final PathFindingLayerInterface pathFindingLayerInterface = ((this.currentTargetLayerInterfaceP as PathFindingLayerInterface));
            final WaypointBase waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint();
            final BasicArrayList list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            this.setWaypointPathsList(list);
            if (this.waypointPathsListP == null) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath();
            }
        }
    }
    

    void setTargetPath() {
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget();
                return;
            }
            if (this.currentTargetLayerInterfaceP == this.waypointPathRunnable.getTargetLayer()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
    }
    

    @override
    void setGeographicMapCellHistoryPath(covariant BasicArrayList geographicMapCellPositionBasicArrayList) {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        this.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    }
    

    void processWaypoint() {
        final int size = this.targetList.size();
        if (size > 0) {
            final AdvancedRTSGameLayer targetLayer = (this.targetList.get(0) as AdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.WAYPOINT_DESTROYED_SHORT, this.basicColorFactory.YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings_jfield.WAYPOINT_DESTROYED);
            } else {
                final GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
                        final AdvancedRTSGameLayer oldWaypointLayer = (this.currentTargetLayerInterfaceP as AdvancedRTSGameLayer);
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.ALL_VISITED_SHORT, this.basicColorFactory.GREEN);
                        this.removeWaypoint((this.currentTargetLayerInterfaceP as AdvancedRTSGameLayer), this.unitWaypointStrings_jfield.ALL_VISITED);
                    }
                } else if (this.currentTargetLayerInterfaceP == null || this.waypointOverridesAttacking) {
                    final BasicArrayList list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition);
                    this.setWaypointPathsList(list);
                    if (this.waypointPathsListP == null) {
                        this.waitingOnWaypointPath = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.THINKING, this.basicColorFactory.GREEN);
                        this.runWaypointPathTask(targetLayer);
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
    }
    

    void wander() {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.WANDERING, this.basicColorFactory.RED);
            this.wanderPathsList.clear();
            this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList());
            this.setRandomGeographicMapCellHistory(this.wanderPathsList);
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition());
        this.updateCurrentPathGeographicMapCellPosition();
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings_jfield.NEXT_PATH_NODE);
    }
    

    bool visitIfAtMidPoint(GeographicMapCellPosition geographicMapCellPosition) {
        final UnitLayer unitLayer = this.associatedAdvancedRTSGameLayer;
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION && identical(this.nextUnvisitedPathGeographicMapCellPosition, geographicMapCellPosition)) {
            final GPoint point = geographicMapCellPosition.getMidPoint();
            final GPoint afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint();
            bool beyondMidPoint = true;
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn()) {
            } else if (point.getX() < afterNextPoint.getX()) {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() < point.getX()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() > point.getX()) {
                    beyondMidPoint = false;
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow()) {
            } else if (point.getY() < afterNextPoint.getY()) {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() < point.getY()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() > point.getY()) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition);
            }
        }
        return false;
    }
    

    void processTargetList() {
        this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
        for (int index = (this.getPossibleTargetList().size() - 1).toInt(); index >= 0; index--) {
            final AdvancedRTSGameLayer layerInterface = (this.getPossibleTargetList().get(index) as AdvancedRTSGameLayer);
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface);
            } else {
                this.onEnemyMovement(layerInterface);
            }
        }
        if (this.targetWithoutCachedPathLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.waitingOnTargetPath = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.THINKING_ABOUT_TARGET, this.basicColorFactory.GREEN);
            this.runWaypointPathTask((this.currentTargetLayerInterfaceP as AdvancedRTSGameLayer));
        }
        this.getPossibleTargetList().clear();
    }
    

    void processTargeting() {
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint())) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget();
                return;
            }
            int dx = 0;
            int dy = 0;
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition();
                final GPoint point = this.nextUnvisitedPathGeographicMapCellPosition.getMidPoint();
                dx = ((this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth() - point.getX()).toInt()) as int;
                dy = ((this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight() - point.getY()).toInt()) as int;
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = (((this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth())).toInt()) as int;
                dy = (((this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight())).toInt()) as int;
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        } else {
            if (this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed()) {
                this.wander();
            } else {
                if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
                    this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.STOP, this.basicColorFactory.YELLOW);
                }
                this.associatedAdvancedRTSGameLayer.allStop();
            }
        }
    }
    

    void updateCurrentPathGeographicMapCellPosition() {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getFirstUnvisited();
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPosition);
        if (this.getCurrentPathGeographicMapCellPosition() != this.nextUnvisitedPathGeographicMapCellPosition) {
            this.progressTimeDelayHelper.setStartTimeTNT();
        }
    }
    

    void setWaypointPath(AdvancedRTSGameLayer waypointLayer) {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface(waypointLayer);
            final int MAX = Integer.MAX_VALUE;
            this.setCurrentTargetDistance(MAX);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.ALREADY_THERE_SHORT, this.basicColorFactory.YELLOW);
            this.removeWaypoint(waypointLayer, this.unitWaypointStrings_jfield.ALREADY_THERE);
        }
    }
    

    void runWaypointPathTask(AdvancedRTSGameLayer waypointLayer) {
        this.setWaypointPathsList(UnitWaypointBehavior2.runningWaypointPathList);
        if (this.waypointPathRunnable.isRunning()) {
            throw JException('Exception', "Should never be running here");
        }
        this.waypointPathRunnable.setRunning(true);
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool.runTask(this.waypointPathRunnable);
    }
    

    void removeWaypoint(RTSLayer waypointLayer, String reason) {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetList.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetList);
        if (this.currentTargetLayerInterfaceP == waypointLayer) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
    }
    

    @override
    void clearTarget() {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance());
        this.setTrackingWaypoint(false);
        final int MAX = Integer.MAX_VALUE;
        this.setCurrentTargetDistance(MAX);
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
    }
    

    @override
    bool isWaypointListEmptyOrOnlyTargets() {
        final BasicArrayList list = this.targetList;
        if (list.size() == 0) {
            return true;
        }
        for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
            final AdvancedRTSGameLayer layerInterface = (list.get(index) as AdvancedRTSGameLayer);
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false;
            }
        }
        return true;
    }
    

    bool isCloseRange(AdvancedRTSGameLayer layerInterface, int targetDistance) {
        return targetDistance < this.closeRange + layerInterface.getHalfHeight();
    }
    

    @override
    bool isInSensorRange(covariant CollidableDestroyableDamageableLayer layerInterface, int targetDistance) {
        return targetDistance < this.sensorRange + layerInterface.getHalfHeight();
    }
    

    @override
    String getCurrentTargetingStateString() {
        final StringMaker stringBuffer = StringMaker();
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(UnitWaypointBehavior2.TARGET_LAYER);
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append(" with ");
            stringBuffer.append(UnitWaypointBehavior2.TARGET_DISTANCE);
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.appendint(this.getCurrentTargetDistance());
        }
        return stringBuffer.toString();
    }
    

    @override
    void addWaypointFromUser(covariant AdvancedRTSGameLayer advancedRTSGameLayer) {
        if (advancedRTSGameLayer.isDestroyed()) {
            throw JException('Exception', "Trying to add a dead: " + jstr(advancedRTSGameLayer));
        }
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetList.clear();
        this.targetList.add(advancedRTSGameLayer);
        this.clearTarget();
    }
    

    @override
    void addBuildingChase(covariant AllBinaryLayer allbinaryLayer, covariant GeographicMapCellPosition cellPosition) {
        if (!this.buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor.getList().add(allbinaryLayer);
            this.buildingSteeringVisitor.getPositionList().add(cellPosition);
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor);
        }
    }
    

    bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition) {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
    }
}

class BuildingSteeringVisitor extends SteeringVisitor {
    covariant late UnitWaypointBehavior2 jouter;

    late BasicArrayList positionList;

    // Java field initializers run after the base constructor
    void initFieldsBuildingSteeringVisitor() {
        this.positionList = BasicArrayListD();
    }

    BuildingSteeringVisitor(this.jouter) {
        this.initFieldsBuildingSteeringVisitor();
    }
        

        @override
        Object visit(dynamic anyType) {
            final LogUtil logUtil = LogUtil.getInstance();
            try {
                if (this.getList().size() > 0) {
                    final AllBinaryLayer allbinaryLayer = (this.getList().get(0) as AllBinaryLayer);
                    final GeographicMapCellPosition cellPosition = (this.getPositionList().get(0) as GeographicMapCellPosition);
                    final bool clear = this.jouter.buildingChase(allbinaryLayer, cellPosition);
                    if (clear) {
                        this.getList().clear();
                        this.positionList.clear();
                        return NullUtil.getInstance().NULL_OBJECT;
                    }
                    return BooleanFactory.getInstance().FALSE;
                }
                return NullUtil.getInstance().NULL_OBJECT;
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                final CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return NullUtil.getInstance().NULL_OBJECT;
                }
            }
        }
        

        BasicArrayList getPositionList() {
            return this.positionList;
        }
}

