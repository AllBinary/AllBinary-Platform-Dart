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
// package org.allbinary.game.layer.geological.resources

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLayer.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/game/layer/geological/resources/GeologicalResourceInfoHudPaintableSingleton.dart';
import 'package:allbinary/org/allbinary/game/layer/geological/resources/GeologicalResourceInfoHudPaintable.dart';

class ResourceWaypointLayer extends WaypointLayer {
    

    ResourceWaypointLayer(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, List<Group?> groupInterface, String rootName, String name, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y) : super(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        
    }
    

    @override
    SelectionHudPaintable createHudPaintable() {
        GeologicalResourceInfoHudPaintable rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton.getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
    }
    

    @override
    SelectionHudPaintable getHudPaintable() {
        GeologicalResourceInfoHudPaintable rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton.getInstance();
        return rtsLayerHudPaintable;
    }
}

