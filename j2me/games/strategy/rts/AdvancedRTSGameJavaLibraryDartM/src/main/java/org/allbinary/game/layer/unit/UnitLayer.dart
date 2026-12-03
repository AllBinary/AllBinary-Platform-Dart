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
import 'package:allbinary/javax/microedition/lcdui/Canvas.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/J2MEUtil.dart';
import 'package:allbinary/org/allbinary/ag/weapon/media/audio/ExplosionBasicSound.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/animation/NullAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/NullIndexedAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/RotationAnimation.dart';
import 'package:allbinary/org/allbinary/animation/caption/CaptionAnimationHelper.dart';
import 'package:allbinary/org/allbinary/animation/caption/CaptionAnimationHelperBase.dart';
import 'package:allbinary/org/allbinary/animation/vector/AdjustedCircleAnimation.dart';
import 'package:allbinary/org/allbinary/direction/Direction.dart';
import 'package:allbinary/org/allbinary/game/combat/damage/DamageFloaters.dart';
import 'package:allbinary/org/allbinary/game/combat/damage/PtsDamageFloaters.dart';
import 'package:allbinary/org/allbinary/game/combat/weapon/WeaponProperties.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/graphics/hud/BasicHudFactory.dart';
import 'package:allbinary/org/allbinary/game/health/Health.dart';
import 'package:allbinary/org/allbinary/game/health/HealthBar.dart';
import 'package:allbinary/org/allbinary/game/health/HealthBarTwodAnimation.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/identification/GroupCommonFactory.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEventFactory.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEventUtil.dart';
import 'package:allbinary/org/allbinary/game/input/form/VisibleCellPositionsSingleton.dart';
import 'package:allbinary/org/allbinary/game/input/form/WaypointRTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSProperties.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/LayerCaptionResources.dart';
import 'package:allbinary/org/allbinary/game/layer/LinePathRelativeAnimation.dart';
import 'package:allbinary/org/allbinary/game/layer/PathAnimation.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer2LogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer2SelectedLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerSelectedLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/SensorActionFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/SteeringVisitor.dart';
import 'package:allbinary/org/allbinary/game/layer/TiledLayerUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/VehicleFrictionProperties.dart';
import 'package:allbinary/org/allbinary/game/layer/VehicleProperties.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/building/BuildingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/BuildingEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/BuildingEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/event/CapitalEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/event/CapitalEventHandlerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/geographic/map/LayerPartialCellPositionsUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/special/SpecialDownGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/layer/special/SpecialFireGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/layer/special/SpecialLeftGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/layer/special/SpecialRightGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/layer/special/SpecialUpGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/MultipassNoCacheWaypoint.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/NoCacheWaypoint.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointBase.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/event/WaypointEventHandlerFactory.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/game/part/weapon/BasicWeaponPart.dart';
import 'package:allbinary/org/allbinary/game/part/weapon/SalvoInterface.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityProperties.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEvent.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEventHandler.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/graphics/CellPositionFactory.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/paint/NullPaintable.dart';
import 'package:allbinary/org/allbinary/graphics/paint/Paintable.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/layer/Layer.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/logic/math/BasicDecimal.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/math/AngleFactory.dart';
import 'package:allbinary/org/allbinary/math/AngleInfo.dart';
import 'package:allbinary/org/allbinary/math/FrameUtil.dart';
import 'package:allbinary/org/allbinary/math/LayerDistanceUtil.dart';
import 'package:allbinary/org/allbinary/math/NamedAngle.dart';
import 'package:allbinary/org/allbinary/media/audio/AttackSound.dart';
import 'package:allbinary/org/allbinary/media/audio/SecondaryPlayerQueueFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/string/CommonPhoneStrings.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';
import 'package:allbinary/org/allbinary/view/ViewPositionBase.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/CollidableUnitBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointBehavior2.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointBehavior.dart';

class UnitLayer extends AdvancedRTSGameLayer implements BuildingEventListenerInterface, TrackingEventListenerInterface {
    static final BasicArrayList partialPositionList = BasicArrayListS(4);
    static const int SENSOR_RANGE_MULTIPLIER = 6;
    static const String MOVE = "Moving";
    late BasicColorFactory basicColorFactory;
    late GroupCommonFactory groupCommonFactory;
    late LayerPartialCellPositionsUtil layerPartialCellPositionsUtil;
    late LayerDistanceUtil layerDistanceUtil_jfield;
    late AngleFactory angleFactory;
    late CellPositionFactory cellPositionFactory;
    int maxResourceLoad = 0;
    late VehicleProperties vehicleProperties;
    late BasicDecimal accelerationBasicDecimal;
    late BasicDecimal decelerationBasicDecimal;
    late TrackingEvent trackingEvent;
    late DamageFloaters damageFloaters;
    late Paintable damageFloatersPaintableInterface;
    late Paintable healthBar;
    late Sound moveSoundInterface;
    late RotationAnimation initResourceAnimation;
    late IndexedAnimation resourceAnimation;
    late PathAnimation initPathAnimation;
    late Animation pathAnimation;
    late CaptionAnimationHelperBase captionAnimationHelper;
    late RotationAnimation decalAnimation;
    late LayerInterfaceFactoryInterface waypointLayerInterfaceFactoryInterface;
    int resourceLoad = 0;
    int weaponRange = 0;
    late RTSLayerLogHelper rtsLogHelper;
    late RotationAnimation rotationAnimationInterfaceP;
    dynamic movementAngle;
    late GeographicMapCellPosition steeringInsideGeographicMapCellPosition;
    late BasicArrayList sensorGeographicMapCellPositionList;
    late CapitalEvent CAPITAL_EVENT;

    // Java field initializers run after the base constructor
    void initFieldsUnitLayer() {
    this.basicColorFactory = BasicColorFactory.getInstance();
    this.groupCommonFactory = GroupCommonFactory.getInstance();
    this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance();
    this.layerDistanceUtil_jfield = LayerDistanceUtil.getInstance();
    this.angleFactory = AngleFactory.getInstance();
    this.cellPositionFactory = CellPositionFactory.getInstance();
    
    
    this.accelerationBasicDecimal = BasicDecimal(1600);
    this.decelerationBasicDecimal = BasicDecimal(-1000);
    
    
    
    
    
    
    this.resourceAnimation = (NullIndexedAnimationFactory.getFactoryInstance().getInstance1(0) as IndexedAnimation);
    
    this.pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance1(0);
    this.captionAnimationHelper = CaptionAnimationHelper(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(LayerCaptionResources.getInstance().RESOURCE).getInstance1(0), -23, -25, 6, 0);
    
    
    this.resourceLoad = 0;
    this.weaponRange = 0;
    this.rtsLogHelper = RTSLayerLogHelper.getInstance();
    
    this.movementAngle = this.angleFactory.NOT_ANGLE;
    this.steeringInsideGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.sensorGeographicMapCellPositionList = BasicArrayListD();
    this.CAPITAL_EVENT = CapitalEvent(this);
    }
    

    UnitLayer(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, AdvancedRTSProperties advancedRTSProperties, List<Group?> groupInterface, String rootName, String name, VehicleProperties vehicleProperties, Health healthInterface, int maxResourceLoad, Sound moveSoundInterface, LayerInterfaceFactoryInterface waypointLayerInterfaceFactoryInterface, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface decalAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface resourceAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, Direction direction, int x, int y, int z, ViewPositionBase viewPosition) : super(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, WaypointRTSFormInput(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition) {
        this.initFieldsUnitLayer();
        
        this.setCollidableInferface(CollidableUnitBehavior(true));
        this.waypointLayerInterfaceFactoryInterface = waypointLayerInterfaceFactoryInterface;
        this.maxResourceLoad = (maxResourceLoad).toInt();
        this.moveSoundInterface = moveSoundInterface;
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS)) {
            this.damageFloaters = PtsDamageFloaters(this);
            this.damageFloatersPaintableInterface = this.damageFloaters;
        } else {
            this.damageFloatersPaintableInterface = NullPaintable.getInstance();
            this.damageFloaters = DamageFloaters();
        }
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS)) {
            this.healthBar = HealthBar(this, this.getHealthInterface(), HealthBarTwodAnimation((this as AllBinaryLayer), BasicHudFactory.getInstance().BOTTOMLEFT), -1);
        } else {
            this.healthBar = NullPaintable.getInstance();
        }
        this.decalAnimation = (decalAnimationInterfaceFactoryInterface.getInstance1(0) as RotationAnimation);
        this.initResourceAnimation = (resourceAnimationInterfaceFactoryInterface.getInstance1(0) as RotationAnimation);
        this.initResourceAnimation.setFrameByDirection(direction);
        this.decalAnimation.setFrameByDirection(direction);
        this.rotationAnimationInterfaceP = (this.indexedButShouldBeRotationAnimationInterface as RotationAnimation);
        this.rotationAnimationInterfaceP.setFrameByDirection(direction);
        this.setMaxLevel(12);
        this.vehicleProperties = vehicleProperties;
        this.trackingEvent = TrackingEvent(this);
        this.initPathAnimation = PathAnimation(this, LinePathRelativeAnimation.getInstance());
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        this.initPathAnimation.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    }
    

    @override
    void updateWaypointBehavior(covariant BasicGeographicMap geographicMapInterface) {
        final ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        hashtable.put(this.groupCommonFactory.ID, this.getGroupInterface());
        hashtable.put(Layer.ID, this);
        hashtable.put(AllBinaryGameLayerManager.ID, this.allBinaryGameLayerManagerP);
        this.setWaypointBehavior(UnitWaypointBehavior2(this, (this.waypointLayerInterfaceFactoryInterface.getNextInstance(hashtable, this.x, this.y, this.z) as AdvancedRTSGameLayer)));
        final Features features = Features.getInstance();
        final WaypointBase waypoint = (((J2MEUtil.isHTML() ? MultipassNoCacheWaypoint(this, AttackSound.getInstance()) : NoCacheWaypoint(this, AttackSound.getInstance())) as dynamic) as WaypointBase);
        this.getWaypointBehavior().setWaypoint(waypoint);
        super.updateWaypointBehavior(geographicMapInterface);
        this.initRangeHack();
    }
    

    @override
    void construct(covariant RTSPlayerLayerInterface rtsPlayerLayerInterface) {
        super.construct(rtsPlayerLayerInterface);
        TrackingEventHandler.getInstance().addListenerInterface(this);
        WaypointEventHandlerFactory.getInstance1(this.getGroupInterface()[0]!).addListenerInterface(this.getUnitWaypointBehavior());
        BuildingEventHandler.getInstance().addListenerInterface(this);
        this.getUnitWaypointBehavior().setCurrentPathGeographicMapCellPosition(this.getCurrentGeographicMapCellPosition());
        this.updateSensorGeographicMapCellPositionList();
        this.getUnitWaypointBehavior().setLastPathGeographicMapCellPosition(this.getUnitWaypointBehavior().getCurrentPathGeographicMapCellPosition());
    }
    

    void updateSensorGeographicMapCellPositionList() {
        if (VisibleCellPositionsSingleton.getInstance().shouldProcess()) {
            final GeographicMapCellPosition currentGeographicMapCellPosition = this.getCurrentGeographicMapCellPosition();
            this.sensorGeographicMapCellPositionList.clear();
            this.sensorGeographicMapCellPositionList.add(currentGeographicMapCellPosition);
            final int sensorRange = (this.weaponRange * UnitLayer.SENSOR_RANGE_MULTIPLIER).toInt();
            final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
            final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
            final AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
            final int totalCells = (sensorRange ~/ tiledLayer.getCellHeight()) ~/ 2;
            final BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
            final int column = currentGeographicMapCellPosition.getColumn();
            final int row = currentGeographicMapCellPosition.getRow();
            int lastColumn = column + totalCells;
            int lastRow = row + totalCells;
            if (lastColumn > tiledLayer.getColumns()) {
                lastColumn = tiledLayer.getColumns();
            }
            if (lastRow > tiledLayer.getRows()) {
                lastRow = tiledLayer.getRows();
            }
            int firstColumn = column - totalCells;
            int firstRow = row - totalCells;
            if (firstColumn < 0) {
                firstColumn = 0;
            }
            if (firstRow < 0) {
                firstRow = 0;
            }
            for (int index = lastColumn - 1; index >= firstColumn; index--) {
                for (int index2 = lastRow - 1; index2 >= firstRow; index2--) {
                    final GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionFactory.getAt(index, index2);
                    if (!this.sensorGeographicMapCellPositionList.contains(geographicMapCellPosition)) {
                        this.sensorGeographicMapCellPositionList.add(geographicMapCellPosition);
                    }
                }
            }
        }
    }
    

    BasicArrayList getSensorGeographicMapCellPositionList() {
        return this.sensorGeographicMapCellPositionList;
    }
    

    @override
    void select() {
        this.pathAnimation = this.initPathAnimation;
        super.select();
    }
    

    @override
    void deselect() {
        this.pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance1(0);
        super.deselect();
    }
    

    @override
    void setSelected(bool selected) {
        super.setSelected(selected);
        if (selected) {
            if (this.debug) {
                this.rtsLogHelper = RTSLayerSelectedLogHelper.getInstance();
            }
            this.rtsLayer2LogHelper = RTSLayer2SelectedLogHelper.getInstance();
        } else {
            if (this.debug) {
                this.rtsLogHelper = RTSLayerLogHelper.getInstance();
            }
            this.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance();
        }
    }
    

    @override
    void setClosestGeographicMapCellHistory(covariant BasicArrayList pathsList) {
        this.rtsLogHelper.setClosestGeographicMapCellHistory(this, pathsList);
        int closestIndex = -1;
        int shortestDistance = Integer.MAX_VALUE;
        int currentDistance = Integer.MAX_VALUE;
        for (int index = (pathsList.size() - 1).toInt(); index >= 0; index--) {
            final BasicArrayList geographicMapCellPositionBasicArrayList = (pathsList.get(index) as BasicArrayList);
            final GeographicMapCellPosition geographicMapCellPosition = (geographicMapCellPositionBasicArrayList.get((geographicMapCellPositionBasicArrayList.size() - 1).toInt()) as GeographicMapCellPosition);
            currentDistance = this.layerDistanceUtil_jfield.getDistanceAt(this, geographicMapCellPosition.getMidPoint());
            if (currentDistance < shortestDistance) {
                shortestDistance = currentDistance;
                closestIndex = index;
            }
        }
        if (closestIndex >= 0) {
            final BasicArrayList geographicMapCellPositionBasicArrayList = (pathsList.get(closestIndex) as BasicArrayList);
            final GeographicMapCellPosition geographicMapCellPosition = (geographicMapCellPositionBasicArrayList.get(0) as GeographicMapCellPosition);
            this.teleportTo(geographicMapCellPosition);
        }
    }
    

    @override
    void init(covariant GeographicMapCellHistory geographicMapCellHistory, covariant BasicArrayList geographicMapCellPositionBasicArrayList) {
        geographicMapCellHistory.trackAll(geographicMapCellPositionBasicArrayList);
    }
    

    @override
    void onMovement(covariant TrackingEvent trackingEvent) {
        try {
            final AdvancedRTSGameLayer layerInterface = (trackingEvent.getLayerInterface() as AdvancedRTSGameLayer);
            if (layerInterface.getGroupInterface()[0]! != this.getGroupInterface()[0]!) {
                this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface);
                layerInterface.onMovementFound(this.getTrackingEvent());
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e);
            }
        }
    }
    

    @override
    void onMovementFound(covariant TrackingEvent trackingEvent) {
        final AdvancedRTSGameLayer layerInterface = (trackingEvent.getLayerInterface() as AdvancedRTSGameLayer);
        if (layerInterface.getGroupInterface()[0]! != this.getGroupInterface()[0]!) {
            this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface);
        }
    }
    

    void initRangeHack() {
        final BasicWeaponPart basicWeaponPart = (this.getPartInterfaceArray()[0]! as BasicWeaponPart);
        final WeaponProperties weaponProperties = basicWeaponPart.getWeaponProperties();
        this.weaponRange = weaponProperties.getRange();
        this.initRangeAnimation = AdjustedCircleAnimation.createW(this.weaponRange, this.weaponRange, this.getWidth(), this.basicColorFactory.GREEN);
        final int sensorRange = (this.weaponRange * UnitLayer.SENSOR_RANGE_MULTIPLIER).toInt();
        this.initSensorRangeAnimation = AdjustedCircleAnimation.createW(sensorRange, sensorRange, this.getWidth(), this.basicColorFactory.RED);
        this.getUnitWaypointBehavior().initRange(this.weaponRange);
        this.fireTimeHelper.delay = ((weaponProperties.getReloadTime()).toSigned(32));
    }
    

    @override
    void processBuiltTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
        if (!this.getHealthInterface().isAlive()) {
            if (this.isReadyForExplosion()) {
                final int currentFrame = this.destroyAnimationInterface.getFrame();
                final int size = (this.destroyAnimationInterface.getSize() - 1).toInt();
                if (currentFrame == size) {
                    if (!this.getHealthInterface().isAlive()) {
                        this.setDestroyed(true);
                    }
                } else {
                    this.destroyAnimationInterface.nextFrame();
                }
            } else {
                this.setAnimationInterface(this.destroyAnimationInterface);
                SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance());
                this.shakeListener.onSmallShakeEvent();
                this.vibration.vibrate(this.duration, 0, 0);
                this.setReadyForExplosion(true);
            }
        } else {
            super.processBuiltTick(allBinaryLayerManager);
        }
        this.captionAnimationHelper.tick();
        this.getUnitWaypointBehavior().processTick(allBinaryLayerManager);
    }
    

    @override
    void teleportTo(covariant GeographicMapCellPosition geographicMapCellPosition) {
        final GPoint point = geographicMapCellPosition.getMidPoint();
        this.setPosition((point.getX() - this.getHalfWidth()).toInt(), (point.getY() - this.getHalfHeight()).toInt(), this.z);
    }
    

    @override
    GeographicMapCellPosition getCurrentGeographicMapCellPosition() {
        final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        final GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(this.x + this.getHalfWidth(), this.y + this.getHalfHeight());
        final RaceTrackGeographicMap raceTrackGeographicMap = (geographicMapInterface as RaceTrackGeographicMap);
        if (!raceTrackGeographicMap.isValid(geographicMapCellPosition)) {
            throw JException('Exception', "Position is not really on the map: " + jstr(geographicMapCellPosition));
        }
        return geographicMapCellPosition;
    }
    

    @override
    void fire(covariant AllBinaryLayerManager layerManager, covariant GameKeyEvent gameKeyEvent) {
        if (this.fireTimeHelper.isTimeTNT()) {
            this.fireAll(layerManager);
        } else {
            this.reload();
        }
    }
    

    @override
    void left() {
        this.initResourceAnimation.previousRotation();
        this.decalAnimation.previousRotation();
        this.rotationAnimationInterfaceP.previousRotation();
    }
    

    @override
    void right() {
        this.initResourceAnimation.nextRotation();
        this.decalAnimation.nextRotation();
        this.rotationAnimationInterfaceP.nextRotation();
    }
    

    @override
    void down() {
        final VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(this.decelerationBasicDecimal);
        }
    }
    

    @override
    void up() {
        final VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(this.accelerationBasicDecimal);
        }
    }
    

    @override
    void initInputProcessors() {
        this.inputProcessorArray[Canvas.RIGHT] = SpecialRightGameInputProcessor(this);
        this.inputProcessorArray[Canvas.LEFT] = SpecialLeftGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM0] = SpecialFireGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_POUND] = this.inputProcessorArray[Canvas.KEY_NUM0]!;
        this.inputProcessorArray[Canvas.DOWN] = SpecialDownGameInputProcessor(this);
        this.inputProcessorArray[Canvas.UP] = SpecialUpGameInputProcessor(this);
        super.initInputProcessors();
    }
    

    @override
    void processInput(covariant AllBinaryLayerManager layerManager) {
        final BasicArrayList list = this.getGameKeyEventList();
        final int size = list.size();
        for (int index = 0; index < size; index++) {
            dynamic anyType = list.get(index);
            int key = GameKeyEventUtil.getKey(anyType);
            this.inputProcessorArray[key]!.processEvent(layerManager, GameKeyEvent.NONE);
        }
        list.clear();
        this.groundFriction();
        this.move();
    }
    

    void accelerate(BasicDecimal accelerate) {
        this.getVehicleProperties().getVelocityProperties().addVelocityi(accelerate.getUnscaled(), this.rotationAnimationInterfaceP.getAngleInfoP().getAngle(), 90);
    }
    

    void fireAll(AllBinaryLayerManager layerManager) {
        final AngleInfo angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        final int angle = (angleInfo.getAngle() + this.slightAngle);
        this.hashtable.put(SmallIntegerSingletonFactory.getInstance().getAt(1), SmallIntegerSingletonFactory.getInstance().getAt(AngleFactory.getInstance().getAt(angle).getValue()));
        final SalvoInterface salvoInterface = (this.getPartInterfaceArray()[0]! as SalvoInterface);
        salvoInterface.process(layerManager, (angle).toSigned(16), 90);
    }
    

    @override
    void downgrade() {
        if (this.getLevel() > 1) {
            super.downgrade();
        }
    }
    

    @override
    void upgrade() {
        super.upgrade();
        this.initRangeHack();
    }
    

    void groundFriction() {
        final VehicleFrictionProperties vehicleFrictionProperties = this.getVehicleProperties().getVehicleFrictionProperties();
        this.getVehicleProperties().getVehicleFrictionProperties().friction(this.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getTireFrictionNominator());
    }
    

    @override
    void trackTo(covariant String reason) {
        final WaypointBehaviorBase waypointBehaviorBase = (this.waypointBehaviorBase as WaypointBehaviorBase);
        final GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        final GPoint point = nextUnvisitedPathGeographicMapCellPosition.getMidPoint();
        final int dx = ((this.getXP() + this.getHalfWidth()) - point.getX()).toInt();
        final int dy = ((this.getYP() + this.getHalfHeight()) - point.getY()).toInt();
        this.rtsLogHelper.trackTo(this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason);
        this.trackToDXY(dx, dy);
    }
    

    @override
    void trackToDXY(int dx, int dy) {
        final int angleOfTarget = 0;
        this.trackToDXYTargetAngle(dx, dy, angleOfTarget);
    }
    

    bool turnTo(int dx, int dy, int targetAngle) {
        final WaypointBehaviorBase waypointBehaviorBase = (this.waypointBehaviorBase as WaypointBehaviorBase);
        final GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        bool evading = false;
        if (this.getUnitWaypointBehavior().getSensorAction() == SensorActionFactory.getInstance().EVADE) {
            this.rtsLogHelper.evade(this);
            evading = true;
            targetAngle += (180) as int;
        }
        final AngleInfo angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        final int angle = FrameUtil.getInstance().adjustAngleToFrameAngle((angleInfo.getAngle() - 270).toInt());
        this.rtsLogHelper.turnTo(this, dx, dy, angleInfo, angle, this.movementAngle, evading, targetAngle);
        final GameKeyEventFactory gameKeyEventFactory = GameKeyEventFactory.getInstance();
        if (dx == 0 && dy == 0) {
            this.rtsLogHelper.doneMoving(this);
            return true;
        } else if ((this.movementAngle.getValue()) == angle) {
            if (dx > 0 && this.movementAngle == this.angleFactory.LEFT) {
                this.rtsLogHelper.movingLeft(this);
                return false;
            }
            if (dx < 0 && this.movementAngle == this.angleFactory.RIGHT) {
                this.rtsLogHelper.movingRight(this);
                return false;
            }
            if (dy > 0 && this.movementAngle == this.angleFactory.UP) {
                this.rtsLogHelper.movingUp(this);
                return false;
            }
            if (dy < 0 && this.movementAngle == this.angleFactory.DOWN) {
                this.rtsLogHelper.movingDown(this);
                return false;
            }
            this.rtsLogHelper.currentMoveEnded(this);
            if (this.movementAngle == this.angleFactory.LEFT || this.movementAngle == this.angleFactory.RIGHT) {
                this.handleDeltalY(dx, dy);
            } else if (this.movementAngle == this.angleFactory.UP || this.movementAngle == this.angleFactory.DOWN) {
                this.handleDeltalX(dx, dy);
            }
            return true;
        } else {
            if (nextUnvisitedPathGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                if (!identical(this.steeringInsideGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition)) {
                    if ((dx).abs() > (dy).abs() && dy != 0) {
                        this.handleDeltalY(dx, dy);
                    } else if (dx != 0) {
                        this.handleDeltalX(dx, dy);
                    } else {
                        this.handleDeltalY(dx, dy);
                    }
                }
                int deltaAngle2 = (this.movementAngle.getValue() - angle).toInt();
                if (deltaAngle2 > 0) {
                    this.rtsLogHelper.rotateRight(this);
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                } else {
                    this.rtsLogHelper.rotateLeft(this);
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                }
                return true;
            } else {
                this.rtsLogHelper.noRotation(this);
            }
            return false;
        }
    }
    

    void handleDeltalX(int dx, int dy) {
        final WaypointBehaviorBase waypointBehaviorBase = (this.waypointBehaviorBase as WaypointBehaviorBase);
        final GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dx > 0) {
            this.movementAngle = this.angleFactory.LEFT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            this.movementAngle = this.angleFactory.RIGHT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle);
    }
    

    void handleDeltalY(int dx, int dy) {
        final WaypointBehaviorBase waypointBehaviorBase = (this.waypointBehaviorBase as WaypointBehaviorBase);
        final GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dy > 0) {
            this.movementAngle = this.angleFactory.UP;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            this.movementAngle = this.angleFactory.DOWN;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle);
    }
    

    void trackToDXYTargetAngle(int dx, int dy, int targetAngle) {
        final BasicArrayList list = this.getUnitWaypointBehavior().getSteeringVisitorList();
        if (list.size() > 0) {
            for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
                final SteeringVisitor steeringVisitor = (list.get(index) as SteeringVisitor);
                final dynamic anyType = steeringVisitor.visit(this);
                if (anyType == null) {
                    list.removeAt(index);
                }
            }
            this.fireOrMove();
        } else if (!this.turnTo(dx, dy, targetAngle)) {
            this.fireOrMove();
        }
    }
    

    void fireOrMove() {
        final GameKeyEventFactory gameKeyEventFactory = GameKeyEventFactory.getInstance();
        if (this.getUnitWaypointBehavior().needToMove()) {
            this.rtsLayer2LogHelper.steeringUp(this);
            if (this.showMoreCaptionStates && !this.captionAnimationHelper.isShowing()) {
                this.captionAnimationHelper.update(UnitLayer.MOVE, this.basicColorFactory.GREEN);
            }
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.UP));
        } else {
            this.captionAnimationHelper.update(CommonPhoneStrings.getInstance().FIRE, this.basicColorFactory.RED);
            this.rtsLayer2LogHelper.steeringFireOrStop(this);
            this.allStop();
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.KEY_NUM0));
            TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent());
        }
    }
    

    @override
    void move([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            this.move$0();
            return;
        }
        if (!identical(p1, jnone) && p0 is int && p1 is int) {
            this.move$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'move');
    }

    dynamic move$2(covariant dynamic p0, covariant dynamic p1) {
        throw JException('AbstractMethodError', 'move');
    }

    void move$0() {
        try {
            final VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
            final int velocityXScaled = velocityProperties.getVelocityXBasicDecimalP().getScaled();
            final int velocityYScaled = velocityProperties.getVelocityYBasicDecimalP().getScaled();
            this.getUnitWaypointBehavior().move();
            if (velocityXScaled != 0 || velocityYScaled != 0) {
                this.getUnitWaypointBehavior().setMoving(true);
                final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
                final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
                this.layerPartialCellPositionsUtil.getAllDXY(geographicMapInterface, this, (velocityXScaled).toSigned(32), (velocityYScaled).toSigned(32), UnitLayer.getPartialpositionlist());
                final GeographicMapCellPosition cellPosition = (DropCellPositionHistory.getInstance().getCellPositionWithDrop(UnitLayer.getPartialpositionlist()) as GeographicMapCellPosition);
                if (cellPosition == this.cellPositionFactory.NONE) {
                    final AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    final TiledLayerUtil tiledLayerUtil = TiledLayerUtil.getInstance();
                    int x = this.x + (velocityXScaled).toSigned(32);
                    int y = this.y + (velocityYScaled).toSigned(32);
                    x = tiledLayerUtil.keepOnMapX(tiledLayer, x, this.getWidth());
                    y = tiledLayerUtil.keepOnMapY(tiledLayer, y, this.getHeight());
                    this.setPosition(x, y, this.z);
                } else {
                    final AllBinaryLayer allbinaryLayer = DropCellPositionHistory.getInstance().getLayerInterface(cellPosition);
                    this.getUnitWaypointBehavior().setMovingFromStopped(false);
                    this.getUnitWaypointBehavior().addBuildingChase(allbinaryLayer, cellPosition);
                }
            }
            if (this.getUnitWaypointBehavior().isMoving()) {
                TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent());
            } else {
                this.getUnitWaypointBehavior().setMovingFromStopped(false);
            }
            if (this.getUnitWaypointBehavior().isMovingFromStopped() && this.isVisible()) {
                SecondaryPlayerQueueFactory.getInstance().add(this.moveSoundInterface);
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "move", e);
            }
        }
    }
    

    @override
    void allStop() {
        final VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
        velocityProperties.getVelocityXBasicDecimalP().setint(0);
        velocityProperties.getVelocityYBasicDecimalP().setint(0);
    }
    

    @override
    void paint(covariant Graphics graphics) {
        if (this.isVisible()) {
            super.paint(graphics);
            final ViewPositionBase viewPosition = this.getViewPosition();
            int viewX = viewPosition.getX();
            int viewY = viewPosition.getY();
            this.decalAnimation.paintXY(graphics, viewX, viewY);
            this.rangeAnimation.paintXY(graphics, viewX, viewY);
            this.sensorRangeAnimation.paintXY(graphics, viewX, viewY);
            this.damageFloatersPaintableInterface.paint(graphics);
            this.healthBar.paint(graphics);
            this.captionAnimationHelper.paintXY(graphics, viewX, viewY);
            this.pathAnimation.paintXY(graphics, viewX, viewY);
            this.resourceAnimation.paintXY(graphics, viewX, viewY);
        }
    }
    

    @override
    void onBuildingEvent(covariant RTSLayerEvent event) {
        BuildingLayer buildingLayer = (event.getRtsLayer() as BuildingLayer);
        this.getUnitWaypointBehavior().moveAwayFromBuilding(buildingLayer);
    }
    

    VehicleProperties getVehicleProperties() {
        return this.vehicleProperties;
    }
    

    @override
    void damage(int damage, int damageType) {
        super.damage(damage, damageType);
        this.damageFloaters.add(damage);
        if (damage > 0) {
            this.getHealthInterface().damage(damage);
        }
    }
    

    @override
    int getDamage(int damageType) {
        return 0;
    }
    

    @override
    void setDestroyed(bool destroyed) {
        this.logUtil.putF(this.commonStrings.START, this, "setDestroyed");
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            WaypointEventHandlerFactory.getInstance1(this.getGroupInterface()[0]!).removeListener(this.getUnitWaypointBehavior());
            TrackingEventHandler.getInstance().removeListener(this);
            BuildingEventHandler.getInstance().removeListener(this);
            if (!this.getHealthInterface().isAlive()) {
                final int damage = this.getHealthInterface().getMaxHealth();
                if (damage > 10) {
                    SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance());
                    if (damage < 100) {
                        this.shakeListener.onSmallShakeEvent();
                        this.vibration.vibrate(this.duration, 0, 0);
                    } else if (damage < 1000) {
                        this.shakeListener.onMediumShakeEvent();
                        this.vibration.vibrate(this.duration * 2, 0, 0);
                    } else if (damage < 3000) {
                        this.shakeListener.onLargeShakeEvent();
                        this.vibration.vibrate(this.duration * 4, 0, 0);
                    }
                }
            }
        }
    }
    

    int getLoad() {
        return this.resourceLoad;
    }
    

    void clearResourceAnimation() {
        this.resourceAnimation = (NullIndexedAnimationFactory.getFactoryInstance().getInstance1(0) as IndexedAnimation);
    }
    

    @override
    void setLoad(int resource) {
        if (resource > 0) {
            this.resourceAnimation = this.initResourceAnimation;
        } else {
            this.clearResourceAnimation();
        }
        this.resourceLoad = resource;
    }
    

    void addLoad(int resource) {
        this.resourceLoad += (resource) as int;
    }
    

    @override
    void handleCost(covariant PathFindingLayerInterface ownerLayer) {
        if (this.getLoad() > 0) {
            this.CAPITAL_EVENT.setValue(this.getLoad());
            CapitalEventHandlerFactory.getInstance1(ownerLayer.getGroupInterface()[0]!).fireEvent(this.CAPITAL_EVENT);
            this.setLoad(0);
        }
    }
    

    @override
    SelectionHudPaintable createHudPaintable() {
        final RTSLayerHudPaintable rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
    }
    

    @override
    SelectionHudPaintable getHudPaintable() {
        final RTSLayerHudPaintable rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance();
        return rtsLayerHudPaintable;
    }
    

    @override
    int getType() {
        return 1;
    }
    

    static int getStaticType() {
        return 1;
    }
    

    UnitWaypointBehavior getUnitWaypointBehavior() {
        return (this.getWaypointBehavior() as UnitWaypointBehavior);
    }
    

    @override
    TrackingEvent getTrackingEvent() {
        return this.trackingEvent;
    }
    

    @override
    CaptionAnimationHelperBase getCaptionAnimationHelper() {
        return this.captionAnimationHelper;
    }
    

    @override
    bool isSelfUpgradeable() {
        return false;
    }
    

    int getMaxResourceLoad() {
        return this.maxResourceLoad;
    }
    

    static BasicArrayList getPartialpositionlist() {
        return UnitLayer.partialPositionList;
    }
}

