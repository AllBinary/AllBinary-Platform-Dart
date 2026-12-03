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
// package org.allbinary.game.layer.pickup

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerCircularPool.dart';
import 'package:allbinary/org/allbinary/game/layer/pickup/PickupLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/pickup/PickedUpLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactoryInterface.dart';

class PickupLayerCircularStaticPool extends AllBinaryLayerCircularPool {
    static PickupLayerCircularStaticPool SINGLETON = PickupLayerCircularStaticPool();
    

    PickupLayerCircularStaticPool() {
    }
    

    static PickupLayerCircularStaticPool getInstance() {
        return PickupLayerCircularStaticPool.SINGLETON;
    }
    

    PickedUpLayerInterface getInstanceXYZ(PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface, int x, int y, int z) {
        final PickupLayer pickupLayer = (this.getNextInstance() as PickupLayer);
        pickupLayer.initXYZ(x, y, z);
        pickupLayer.init(pickedUpLayerInterfaceFactoryInterface, pickedUpLayerInterfaceFactoryInterface.getAnimationInterface());
        return pickupLayer;
    }
}

