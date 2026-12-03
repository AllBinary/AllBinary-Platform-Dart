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
import 'package:allbinary/org/allbinary/game/layer/CollidableCompositeLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableRTSBehavior.dart';
import 'package:allbinary/org/allbinary/game/collision/CollidableInterfaceCompositeInterface.dart';

class CollidableWaypointBehavior extends CollidableRTSBehavior {
    

    CollidableWaypointBehavior(bool collidable) : super(collidable) {
        
    }
    

    @override
    bool isCollision(covariant CollidableCompositeLayer ownerLayer, covariant CollidableCompositeLayer collisionLayer) {
        return false;
    }
    

    @override
    void collide(covariant CollidableCompositeLayer ownerLayer, covariant CollidableCompositeLayer collisionLayer) {
    }
    

    @override
    bool isCollisionInterface(covariant CollidableCompositeLayer ownerLayer, covariant CollidableInterfaceCompositeInterface collidableInterface) {
        return false;
    }
    

    @override
    void collideInterface(covariant CollidableCompositeLayer ownerLayer, covariant CollidableInterfaceCompositeInterface collidableInterface) {
    }
}

