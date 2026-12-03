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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Canvas.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/NullAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/NullIndexedAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/transition/shake/ShakeAnimationListener.dart';
import 'package:allbinary/org/allbinary/direction/Direction.dart';
import 'package:allbinary/org/allbinary/direction/DirectionFactory.dart';
import 'package:allbinary/org/allbinary/game/GameTypeFactory.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/event/DestroyedEvent.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/event/DestroyedEventHandler.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/health/Health.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/identification/GroupFactory.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEventFactory.dart';
import 'package:allbinary/org/allbinary/game/input/form/NullRTSFormInputFactory.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/BuildingEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/Waypoint2LogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/Waypoint2SelectedLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointBase.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointRunnableSelectedLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointSelectedLogHelper.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/game/tick/NullTickable.dart';
import 'package:allbinary/org/allbinary/game/tick/TickableInterface.dart';
import 'package:allbinary/org/allbinary/game/view/TileLayerPositionIntoViewPosition.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/RectangleFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/math/AngleInfo.dart';
import 'package:allbinary/org/allbinary/math/FrameUtil.dart';
import 'package:allbinary/org/allbinary/media/AllBinaryVibrationME.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/view/ViewPositionBase.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSProperties.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerUtil.dart';

class AdvancedRTSGameLayer extends RTSLayer implements DestroyedEventListenerInterface {
    late ShakeAnimationListener shakeListener;
    late AllBinaryVibrationME vibration;
    int duration = 0;
    late PathFindingLayerInterface parentLayer;
    late TickableInterface waypointBehaviorBase;

    // Java field initializers run after the base constructor
    void initFieldsAdvancedRTSGameLayer() {
    
    
    
    this.parentLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    this.waypointBehaviorBase = NullTickable.getInstance();
    }
    

    static AdvancedRTSGameLayer createSimulated() {
        final AnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance();
        final AnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance();
        return AdvancedRTSGameLayer(RemoteInfo.REMOTE_INFO, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, TileLayerPositionIntoViewPosition());
    }
    

    AdvancedRTSGameLayer(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, AdvancedRTSProperties advancedRTSProperties, List<Group?> groupInterface, String rootName, String name, Health healthInterface, RTSFormInput rtsFormInput, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y, ViewPositionBase viewPosition) : super(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition) {
        this.initFieldsAdvancedRTSGameLayer();
        
        this.setVisible(false);
        this.setWaypointBehavior(WaypointBehaviorBase());
        this.shakeListener = advancedRTSProperties.shakeListener;
        this.vibration = advancedRTSProperties.vibration;
        this.duration = advancedRTSProperties.duration;
        this.setParentLayer(parentLayer);
    }
    

    @override
    void updateWaypointBehavior(covariant BasicGeographicMap geographicMapInterface) {
        super.updateWaypointBehavior(geographicMapInterface);
        this.getWaypointBehavior().getWaypoint().setAllBinaryGameLayerManager(this.allBinaryGameLayerManagerP);
    }
    

    void initVisibility(RTSPlayerLayerInterface rtsPlayerLayerInterface) {
        AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = ((rtsPlayerLayerInterface as dynamic) as AdvancedRTSPlayerLayerInterface);
        if (advancedRTSPlayerLayerInterface.isLocalPlayer() || advancedRTSPlayerLayerInterface.getGameType() == GameTypeFactory.getInstance().BOT) {
            this.setVisible(true);
        } else {
            this.setVisible(false);
        }
    }
    

    @override
    void construct(covariant RTSPlayerLayerInterface rtsPlayerLayerInterface) {
        super.construct(rtsPlayerLayerInterface);
        this.initVisibility(rtsPlayerLayerInterface);
        BuildingEventHandler.getInstance().addListenerInterface(this.getWaypointBehavior().getWaypoint());
    }
    

    @override
    void setDestroyed(bool destroyed) {
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            BuildingEventHandler.getInstance().removeListener(this.getWaypointBehavior().getWaypoint());
            BuildingEventHandler.getInstance().removeListener(this);
            DestroyedEventHandler.getInstance().addListener(this);
            RTSLayerUtil.getInstance().destroyAndClear(this.getWaypointBehavior().getOwnedWaypointList());
        }
    }
    

    @override
    PathFindingLayerInterface getParentLayer() {
        return this.parentLayer;
    }
    

    void setParentLayer(PathFindingLayerInterface parentLayer) {
        this.parentLayer = parentLayer;
    }
    

    @override
    WaypointBehaviorBase getWaypointBehavior() {
        return (this.waypointBehaviorBase as WaypointBehaviorBase);
    }
    

    void setWaypointBehavior(WaypointBehaviorBase unitWaypointHelper) {
        this.waypointBehaviorBase = unitWaypointHelper;
    }
    

    @override
    WaypointLogHelper getWaypointLogHelper() {
        return this.waypointLogHelperP;
    }
    

    @override
    Waypoint2LogHelper getWaypoint2LogHelper() {
        return this.waypoint2LogHelperP;
    }
    

    @override
    WaypointRunnableLogHelper getWaypointRunnableLogHelper() {
        return this.waypointRunnableLogHelperP;
    }
    

    @override
    bool shouldAddWaypointFromBuilding() {
        if (this.parentLayer != NullPathFindingLayer.NULL_PATH_FINDING_LAYER) {
            final AdvancedRTSGameLayer parentAdvancedRTSGameLayer = (this.parentLayer as AdvancedRTSGameLayer);
            if (parentAdvancedRTSGameLayer.getType() != 1) {
                return true;
            }
        }
        return false;
    }
    

    @override
    bool isWaypointListEmptyOrOnlyTargets() {
        if (this.getType() != 1) {
            return true;
        }
        return false;
    }
    

    @override
    bool buildingChase(covariant AllBinaryLayer allbinaryLayer, covariant GeographicMapCellPosition cellPosition) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getCurrentGeographicMapCellPosition();
        final Direction buildingDirection = GeographicMapDirectionUtil.getInstance().getDirectionFromCellPositionToAdjacentCellPosition(geographicMapCellPosition, cellPosition);
        final AngleInfo angleInfo = this.getRotationAnimationInterface().getAngleInfoP();
        final int angle = FrameUtil.getInstance().adjustAngleToFrameAngle((angleInfo.getAngle() + 90).toInt());
        final GameKeyEventFactory gameKeyEventFactory = GameKeyEventFactory.getInstance();
        if (buildingDirection == DirectionFactory.getInstance().UP) {
            this.rtsLayer2LogHelper.buildingAbove(this);
            if (angle > 180 && angle < 360) {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle <= 190) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle >= 170) {
                    return true;
                }
            }
        } else if (buildingDirection == DirectionFactory.getInstance().DOWN) {
            this.rtsLayer2LogHelper.buildingDown(this);
            if (angle > 180 && angle < 360) {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle > 315) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle < 45) {
                    return true;
                }
            }
        } else if (buildingDirection == DirectionFactory.getInstance().LEFT) {
            this.rtsLayer2LogHelper.buildingLeft();
            if (angle > 90 && angle < 270) {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle < 135) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle > 45) {
                    return true;
                }
            }
        } else if (buildingDirection == DirectionFactory.getInstance().RIGHT) {
            this.rtsLayer2LogHelper.buildingRight();
            if (angle > 90 && angle < 270) {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle > 225) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle < 315 && angle > 180) {
                    return true;
                }
            }
        } else {
            return true;
        }
        return false;
    }
    

    @override
    BasicArrayList getSurroundingGeographicMapCellPositionList() {
        final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
    }
    

    @override
    void setSelected(bool selected) {
        super.setSelected(selected);
        if (this.debug) {
            if (selected) {
                this.waypointLogHelperP = WaypointSelectedLogHelper.getInstance();
                this.waypoint2LogHelperP = Waypoint2SelectedLogHelper.getInstance();
                this.waypointRunnableLogHelperP = WaypointRunnableSelectedLogHelper.getInstance();
            } else {
                this.waypointLogHelperP = WaypointLogHelper.getInstance();
                this.waypoint2LogHelperP = Waypoint2LogHelper.getInstance();
                this.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance();
            }
        }
    }
    

    @override
    void onDestroyed(covariant DestroyedEvent destroyedEvent) {
        try {
            AllBinaryLayer layerInterface = destroyedEvent.getLayerInterface();
            if (layerInterface == this) {
                DestroyedEventHandler.getInstance().removeListener(this);
                WaypointBase waypoint = (this.getWaypointBehavior().getWaypoint() as WaypointBase);
                waypoint.reset();
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDestroyed", e);
            }
        }
    }
}

