/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import 'package:allbinary/org/allbinary/game/collision/CollisionType.dart';
import 'package:allbinary/org/allbinary/game/collision/CollisionTypeFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableCompositeLayer.dart';

class CollidableRTSBehavior extends CollidableDestroyableDamageableBehavior {
    

    CollidableRTSBehavior(bool collidable) : super(collidable) {
        
    }
    

    @override
    bool isCollision(covariant CollidableCompositeLayer ownerLayer, covariant CollidableCompositeLayer collidableInterfaceCompositeInterface) {
        final CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        final CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType == collisionTypeFactory.PICKUP) {
        } else if (collisionType == collisionTypeFactory.COLLISION) {
            return super.isCollision(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            if (collidableInterfaceCompositeInterface.getX2() <= ownerLayer.getXP() || collidableInterfaceCompositeInterface.getY2() <= ownerLayer.getYP() || collidableInterfaceCompositeInterface.getYP() >= ownerLayer.getY2() || collidableInterfaceCompositeInterface.getXP() >= ownerLayer.getX2()) {
                return false;
            } else {
                return true;
            }
        }
        return false;
    }
    

    @override
    void collide(covariant CollidableCompositeLayer ownerLayer, covariant CollidableCompositeLayer collidableInterfaceCompositeInterface) {
        final CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        final CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType == collisionTypeFactory.PICKUP) {
        } else if (collisionType == collisionTypeFactory.COLLISION) {
            super.collide(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideNone(ownerLayer, collidableInterfaceCompositeInterface);
        }
    }
    

    void collideNone(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterface) {
    }
}

