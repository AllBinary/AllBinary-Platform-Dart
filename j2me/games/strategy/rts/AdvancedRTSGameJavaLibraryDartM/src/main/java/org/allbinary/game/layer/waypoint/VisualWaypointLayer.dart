/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointInfoHudPaintableSingleton.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable.dart';

class VisualWaypointLayer extends WaypointLayer {
    

    VisualWaypointLayer(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, List<Group?> groupInterface, String rootName, String name, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y) : super(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        
    }
    

    @override
    SelectionHudPaintable createHudPaintable() {
        WaypointInfoHudPaintable rtsLayerHudPaintable = WaypointInfoHudPaintableSingleton.getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
    }
    

    @override
    SelectionHudPaintable getHudPaintable() {
        WaypointInfoHudPaintable rtsLayerHudPaintable = WaypointInfoHudPaintableSingleton.getInstance();
        return rtsLayerHudPaintable;
    }
}

