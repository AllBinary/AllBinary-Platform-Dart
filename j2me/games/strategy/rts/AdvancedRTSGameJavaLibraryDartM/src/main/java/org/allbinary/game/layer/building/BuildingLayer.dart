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
// package org.allbinary.game.layer.building

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/ag/weapon/media/audio/ExplosionBasicSound.dart';
import 'package:allbinary/org/allbinary/animation/NullAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/NullIndexedAnimationFactory.dart';
import 'package:allbinary/org/allbinary/game/identification/GroupFactory.dart';
import 'package:allbinary/org/allbinary/game/input/form/NullRTSFormInputFactory.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/input/form/VisibleCellPositionsSingleton.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSProperties.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableRTSBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/Waypoint.dart';
import 'package:allbinary/org/allbinary/game/view/TileLayerPositionIntoViewPosition.dart';
import 'package:allbinary/org/allbinary/graphics/RectangleFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/RotationAnimationInterfaceCompositeInterface.dart';
import 'package:allbinary/org/allbinary/direction/Direction.dart';
import 'package:allbinary/org/allbinary/direction/DirectionFactory.dart';
import 'package:allbinary/org/allbinary/game/combat/damage/DamageFloaters.dart';
import 'package:allbinary/org/allbinary/game/health/Health.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/GeographicMapCellPositionAreaBase.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEvent.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEventHandler.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/paint/Paintable.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/media/audio/SecondaryPlayerQueueFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/SelectSound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/animation/RotationAnimation.dart';
import 'package:allbinary/org/allbinary/game/layer/building/SimulatedBuildingPropertiesFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/building/BuildingPropertiesFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/building/BuildingInfoHudPaintable.dart';

class BuildingLayer extends AdvancedRTSGameLayer implements RotationAnimationInterfaceCompositeInterface, TrackingEventListenerInterface {
    int buildingLevelCost = 0;
    int productivity = 0;
    int efficiency = 0;
    int efficiencyPerLevel = 0;
    late TrackingEvent trackingEvent;
    late DamageFloaters damageFloaters;
    late Paintable damageFloatersPaintableInterface;
    late Paintable healthBar;
    late ABHashtable pathsHashtable;
    bool local = false;
    late TimeDelayHelper timeDelayHelper;

    // Java field initializers run after the base constructor
    void initFieldsBuildingLayer() {
    this.buildingLevelCost = 0;
    this.productivity = 0;
    
    
    
    
    
    
    
    this.local = false;
    this.timeDelayHelper = TimeDelayHelper(3000);
    }
    

    static BuildingLayer createSimulated() {
        final AnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance();
        final AnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance();
        return BuildingLayer(RemoteInfo.REMOTE_INFO, SimulatedBuildingPropertiesFactory.getInstance(), AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0);
    }
    

    BuildingLayer(RemoteInfo remoteInfo, BuildingPropertiesFactory buildingPropertiesFactory, AdvancedRTSProperties advancedRTSProperties, List<Group?> groupInterface, String rootName, String name, Health healthInterface, RTSFormInput rtsFormInput, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y) : super(remoteInfo, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition()) {
        this.initFieldsBuildingLayer();
        
        this.setCollidableInferface(CollidableRTSBehavior(true));
        this.getWaypointBehavior().setWaypoint(Waypoint(this, SelectSound.getInstance()));
        this.damageFloaters = buildingPropertiesFactory.getDamageFloaters(this);
        this.damageFloatersPaintableInterface = buildingPropertiesFactory.damageFloatersPaintableInterface;
        this.healthBar = buildingPropertiesFactory.getHealthBar(this);
        this.pathsHashtable = buildingPropertiesFactory.getHashtable();
        this.setMaxLevel(30);
        this.setProductivity(1);
        this.setEfficiency(this.calculateEfficiency());
        this.efficiencyPerLevel = buildingPropertiesFactory.getEfficiencyPerLevel(this);
        this.efficiency = this.efficiencyPerLevel;
        this.generateMoveOutOfBuildAreaPaths();
        this.trackingEvent = buildingPropertiesFactory.getTrackingEvent(this);
    }
    

    @override
    void initVisibility(covariant RTSPlayerLayerInterface rtsPlayerLayerInterface) {
        final AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = ((rtsPlayerLayerInterface as dynamic) as AdvancedRTSPlayerLayerInterface);
        if (advancedRTSPlayerLayerInterface.isLocalPlayer()) {
            this.local = true;
            this.addVisibility();
        } else {
            this.local = false;
        }
        super.initVisibility(rtsPlayerLayerInterface);
    }
    

    @override
    void construct(covariant RTSPlayerLayerInterface rtsPlayerLayerInterface) {
        super.construct(rtsPlayerLayerInterface);
        TrackingEventHandler.getInstance().addListenerInterface(this);
    }
    

    @override
    void onMovement(covariant TrackingEvent trackingEvent) {
        try {
            final AdvancedRTSGameLayer layerInterface = (trackingEvent.getLayerInterface() as AdvancedRTSGameLayer);
            if (layerInterface.getGroupInterface()[0]! != this.getGroupInterface()[0]!) {
                layerInterface.onMovementFound(this.trackingEvent);
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e);
            }
        }
    }
    

    @override
    void processBuiltTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
        if (this.getHealthInterface().isDamaged()) {
            this.setAnimationInterface(this.destroyAnimationInterface);
        }
        if (!this.getHealthInterface().isAlive()) {
            if (this.isReadyForExplosion()) {
                final int currentFrame = this.destroyAnimationInterface.getFrame();
                final int size = (this.destroyAnimationInterface.getSize() - 1).toInt();
                if (currentFrame == size && !this.timeDelayHelper.isTimeTNT()) {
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
                this.timeDelayHelper.setStartTimeTNT();
                this.setReadyForExplosion(true);
            }
        } else {
            super.processBuiltTick(allBinaryLayerManager);
        }
        this.indexedButShouldBeRotationAnimationInterface.nextFrame();
    }
    

    int calculateEfficiency() {
        return this.efficiencyPerLevel;
    }
    

    @override
    int getCost() {
        final int total = RTSLayerUtil.getInstance().getCostExponential((this.getLevel() * this.getBuildingLevelCost()));
        return (total).toSigned(32);
    }
    

    @override
    int getDowngradeCost() {
        final int downgradeCost = RTSLayerUtil.getInstance().getCostExponential(((this.getLevel() - 1) * this.getBuildingLevelCost()));
        this.logUtil.putF("Cost: " + jstr(downgradeCost), this, "getDowngradeCost");
        return (downgradeCost).toSigned(32) * 9 ~/ 10;
    }
    

    @override
    int getUpgradeCost() {
        final int upgradeCost = RTSLayerUtil.getInstance().getCostExponential(((this.getLevel() + 1) * this.getBuildingLevelCost()));
        return (upgradeCost).toSigned(32);
    }
    

    @override
    void downgrade() {
        super.downgrade();
        this.setProductivity((this.getProductivity() - 1).toInt());
        this.setEfficiency((this.getEfficiency() - this.calculateEfficiency()).toInt());
        this.getHealthInterface().setMaxHealth((this.getHealthInterface().getMaxHealth() - ((this.getLevel() + 1) * 100)).toInt());
    }
    

    @override
    void upgrade() {
        super.upgrade();
        this.setProductivity((this.getProductivity() + 1).toInt());
        this.setEfficiency((this.getEfficiency() + this.calculateEfficiency()).toInt());
        this.getHealthInterface().setMaxHealth((this.getHealthInterface().getMaxHealth() + (this.getLevel() * 100)).toInt());
    }
    

    int getBuildingLevelCost() {
        return this.buildingLevelCost;
    }
    

    void setBuildingLevelCost(int buildingLevelCost) {
        this.buildingLevelCost = buildingLevelCost;
    }
    

    int getProductivity() {
        return this.productivity;
    }
    

    void setProductivity(int productivity) {
        this.productivity = productivity;
    }
    

    int getEfficiency() {
        return this.efficiency;
    }
    

    void setEfficiency(int efficiency) {
        this.efficiency = efficiency;
    }
    

    void generateMoveOutOfBuildAreaPaths() {
        final BasicArrayList occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        final BasicArrayList surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        final Direction NO_DIRECTION = DirectionFactory.getInstance().NO_DIRECTION;
        final GeographicMapDirectionUtil geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance();
        late BasicArrayList pathsList;
        late GeographicMapCellPosition occupyGeographicMapCellPosition;
        late GeographicMapCellPosition surroundGeographicMapCellPosition;
        late BasicArrayList list;
        for (int index2 = (occupyList.size() - 1).toInt(); index2 >= 0; index2--) {
            pathsList = BasicArrayListD();
            occupyGeographicMapCellPosition = (occupyList.get(index2) as GeographicMapCellPosition);
            for (int index = (surroundList.size() - 1).toInt(); index >= 0; index--) {
                surroundGeographicMapCellPosition = (surroundList.get(index) as GeographicMapCellPosition);
                if (geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition) != NO_DIRECTION) {
                    list = BasicArrayListS(1);
                    list.add(surroundGeographicMapCellPosition);
                    pathsList.add(list);
                }
            }
            this.pathsHashtable.put(occupyGeographicMapCellPosition, pathsList);
        }
    }
    

    @override
    BasicArrayList getMoveOutOfBuildAreaPath(covariant GeographicMapCellPosition geographicMapCellPosition) {
        final BasicArrayList pathsList = (this.pathsHashtable.get(geographicMapCellPosition) as BasicArrayList);
        return pathsList;
    }
    

    @override
    BasicArrayList getEndGeographicMapCellPositionList() {
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
    }
    

    @override
    bool shouldHandleStartSameAsEnd() {
        return false;
    }
    

    @override
    void paint(covariant Graphics graphics) {
        if (this.isVisible()) {
            super.paint(graphics);
            this.damageFloatersPaintableInterface.paint(graphics);
            this.healthBar.paint(graphics);
        }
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
    

    void addVisibility() {
        final GeographicMapCellPositionAreaBase geographicMapCellPositionArea = this.geographicMapCellPositionAreaBase;
        final BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(occupyList);
        final BasicArrayList surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(surroundList);
    }
    

    void removeVisibility() {
        final BasicArrayList occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(occupyList);
        final BasicArrayList surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(surroundList);
    }
    

    @override
    void setDestroyed(bool destroyed) {
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            DropCellPositionHistory.getInstance().removeAll(this);
            TrackingEventHandler.getInstance().removeListener(this);
            if (this.local) {
                this.removeVisibility();
            }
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
    

    @override
    SelectionHudPaintable createHudPaintable() {
        final BuildingInfoHudPaintable buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance();
        buildingInfoHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        buildingInfoHudPaintable.setRtsLayer(this);
        return buildingInfoHudPaintable;
    }
    

    @override
    SelectionHudPaintable getHudPaintable() {
        final BuildingInfoHudPaintable buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance();
        return buildingInfoHudPaintable;
    }
    

    @override
    int getType() {
        return BuildingLayer.getStaticType();
    }
    

    static int getStaticType() {
        return 2;
    }
    

    @override
    RotationAnimation getRotationAnimationInterface() {
        return super.getRotationAnimationInterface();
    }
    

    @override
    void setFrame(int index) {
        super.setFrame(index);
    }
}

