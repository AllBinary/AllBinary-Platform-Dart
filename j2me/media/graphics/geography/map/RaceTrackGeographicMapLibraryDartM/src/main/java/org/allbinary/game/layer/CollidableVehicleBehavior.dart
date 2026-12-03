/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
import 'package:allbinary/org/allbinary/game/layer/pickup/PickedUpLayerInterface.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/game/collision/CollidableInterfaceCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/collision/CollisionType.dart';
import 'package:allbinary/org/allbinary/game/collision/CollisionTypeFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/VehiclePropertiesCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableCompositeLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/VehicleProperties.dart';
import 'package:allbinary/org/allbinary/game/layer/VehicleFrictionProperties.dart';

class CollidableVehicleBehavior extends CollidableDestroyableDamageableBehavior {
    int totalImpactVelocity = 0;
    int halfImpactVelocityX = 0;
    int halfImpactVelocityY = 0;

    // Java field initializers run after the base constructor
    void initFieldsCollidableVehicleBehavior() {
    this.totalImpactVelocity = 0;
    this.halfImpactVelocityX = 0;
    this.halfImpactVelocityY = 0;
    }
    

    CollidableVehicleBehavior(bool collidable) : super(collidable) {
        this.initFieldsCollidableVehicleBehavior();
        
    }
    

    @override
    void collide(covariant CollidableCompositeLayer ownerLayer, covariant CollidableCompositeLayer collidableInterfaceCompositeInterface) {
        final CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        final CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType == collisionTypeFactory.PICKUP) {
            final CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = (((ownerLayer as dynamic) as CollidableDestroyableDamageableLayer));
            collidableDestroyableDamageableLayer.getPickupBehavior().doPickupLayer(((collidableInterfaceCompositeInterface as dynamic) as PickedUpLayerInterface));
        } else if (collisionType == collisionTypeFactory.COLLISION) {
            super.collide(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideVehicle(ownerLayer, ((collidableInterfaceCompositeInterface as dynamic) as VehiclePropertiesCompositeInterface));
        }
    }
    

    @override
    void collideInterface(covariant CollidableCompositeLayer ownerLayer, covariant CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log("Don't Use Interface Version It Is Slower", this);
    }
    

    void collideVehicle(CollidableCompositeLayer ownerLayer, VehiclePropertiesCompositeInterface vehiclePropertiesCompositeInterface) {
        final VehiclePropertiesCompositeInterface ownerVehicleLayerInterface = (((ownerLayer as dynamic) as VehiclePropertiesCompositeInterface));
        final VehicleProperties ownerVehicleProperties = ownerVehicleLayerInterface.getVehicleProperties();
        final VehicleProperties vehicleProperties = vehiclePropertiesCompositeInterface.getVehicleProperties();
        final int impactVelocityX = (ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()).toInt();
        final int impactVelocityY = (ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()).toInt();
        if (impactVelocityX != 0) {
            this.halfImpactVelocityX = (impactVelocityX >> 1);
            ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX);
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX);
        } else {
        }
        if (impactVelocityY != 0) {
            this.halfImpactVelocityY = (impactVelocityY >> 1);
            ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().addlong(this.halfImpactVelocityY);
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityY);
        } else {
        }
        this.collideFriction(ownerVehicleLayerInterface);
        this.collideFriction(vehiclePropertiesCompositeInterface);
        this.totalImpactVelocity = (impactVelocityX + impactVelocityY) as int;
    }
    

    void collideFriction(VehiclePropertiesCompositeInterface vehiclePropertiesCompositeInterface) {
        final VehicleFrictionProperties vehicleFrictionProperties = vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties();
        vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties().friction(vehiclePropertiesCompositeInterface.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getCrashFrictionNominator());
    }
}

