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
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/health/Health.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/input/form/NullRTSFormInputFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSProperties.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/view/TileLayerPositionIntoViewPosition.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/media/audio/AttackSound.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/CollidableWaypointBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/Waypoint.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointCellPositionHistory.dart';

class WaypointLayer extends AdvancedRTSGameLayer {
    

    WaypointLayer(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, List<Group?> groupInterface, String rootName, String name, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y) : super(remoteInfo, parentLayer, AdvancedRTSProperties.createProperties(), groupInterface, rootName, name, Health(1000), NullRTSFormInputFactory.getInstance(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition()) {
        
        this.setCollidableInferface(CollidableWaypointBehavior(true));
        this.getWaypointBehavior().setWaypoint(Waypoint(this, AttackSound.getInstance()));
        this.setAnimationInterface(this.indexedButShouldBeRotationAnimationInterface);
    }
    

    @override
    void construct(covariant RTSPlayerLayerInterface rtsPlayerLayerInterface) {
        this.percentCompleteP = 100;
        this.initVisibility(rtsPlayerLayerInterface);
    }
    

    @override
    void paint(covariant Graphics graphics) {
        if (this.isVisible()) {
            super.paint(graphics);
        }
    }
    

    @override
    void processTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
        try {
            this.indexedButShouldBeRotationAnimationInterface.nextFrame();
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e);
            }
        }
    }
    

    @override
    void damage(int damage, int damageType) {
    }
    

    @override
    int getDamage(int damageType) {
        return 0;
    }
    

    @override
    void setDestroyed(bool destroyed) {
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            WaypointCellPositionHistory.getInstance().removeLayer(this);
        }
    }
    

    @override
    int getType() {
        return WaypointLayer.getStaticType();
    }
    

    static int getStaticType() {
        return 4;
    }
    

    @override
    bool isSelfUpgradeable() {
        return false;
    }
}

