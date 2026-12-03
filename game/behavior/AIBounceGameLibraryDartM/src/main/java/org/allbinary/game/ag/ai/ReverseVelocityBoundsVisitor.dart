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
// package org.allbinary.game.ag.ai

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/bounds/BoundsVisitorInterface.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityInterface.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityInterfaceCompositeInterface.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterface.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';

class ReverseVelocityBoundsVisitor implements BoundsVisitorInterface {
    late LogUtil logUtil;
    late VelocityInterface velocityInterface;
    late LayerInterface layerInterface;

    // Java field initializers run after the base constructor
    void initFieldsReverseVelocityBoundsVisitor() {
    this.logUtil = LogUtil.getInstance();
    
    
    }
    

    ReverseVelocityBoundsVisitor(LayerInterface layerInterface) {
        this.initFieldsReverseVelocityBoundsVisitor();
        this.layerInterface = layerInterface;
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = ((layerInterface as dynamic) as VelocityInterfaceCompositeInterface);
        this.velocityInterface = (velocityInterfaceCompositeInterface.getVelocityProperties() as VelocityInterface);
    }
    

    @override
    int getX() {
        return this.layerInterface.getXP();
    }
    

    @override
    int getY() {
        return this.layerInterface.getYP();
    }
    

    @override
    void minX() {
        if (this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled() < 0) {
            this.velocityInterface.getVelocityXBasicDecimalP().multiplyint(-1);
        }
    }
    

    @override
    void maxX() {
        if (this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled() > 0) {
            this.velocityInterface.getVelocityXBasicDecimalP().multiplyint(-1);
        }
    }
    

    @override
    void minY() {
        if (this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled() < 0) {
            this.velocityInterface.getVelocityYBasicDecimalP().multiplyint(-1);
        }
    }
    

    @override
    void maxY() {
        if (this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled() > 0) {
            this.velocityInterface.getVelocityYBasicDecimalP().multiplyint(-1);
        }
    }
}

