/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/behavior/GameLayerBehavior.dart';
import 'package:allbinary/org/allbinary/game/physics/acceleration/BasicAccelerationProperties.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityProperties.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/InitialJumpBehavior.dart';

class TopViewGameLayerBehavior extends GameLayerBehavior {
    int maxGravityActionIndex = 0;
    bool isJumpAction = false;
    bool isJumpOver = false;
    bool isFallingWithoutJumpAttempt = false;
    int gravityActionIndex = 0;

    // Java field initializers run after the base constructor
    void initFieldsTopViewGameLayerBehavior() {
    
    this.isJumpAction = true;
    this.isJumpOver = false;
    this.isFallingWithoutJumpAttempt = false;
    this.gravityActionIndex = 0;
    }
    

    TopViewGameLayerBehavior(int maxGravityActionIndex) {
        this.initFieldsTopViewGameLayerBehavior();
        this.maxGravityActionIndex = maxGravityActionIndex;
    }
    

    void gravity() {
        if (this.gravityActionIndex == 0) {
            this.gravityActionIndex++;
            this.isFallingWithoutJumpAttempt = true;
        }
    }
    

    void land(VelocityProperties velocityProperties) {
        velocityProperties.getVelocityYBasicDecimalP().setint(0);
        this.landReset();
    }
    

    void landReset() {
        this.gravityActionIndex = 0;
        this.isFallingWithoutJumpAttempt = false;
        this.isJumpAction = true;
        this.isJumpOver = false;
    }
    

    void up(VelocityProperties velocityProperties, BasicAccelerationProperties acceleration, InitialJumpBehavior jumpBehavior, int accelerationMultiplier) {
        if (!this.isJumpOver) {
            if (this.gravityActionIndex < this.maxGravityActionIndex) {
                final int acceleration2 = (-acceleration.getForward() * accelerationMultiplier).toInt();
                velocityProperties.getVelocityYBasicDecimalP().addint(acceleration2);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravityActionIndex++;
            } else {
            }
        } else {
        }
        if (this.isJumpAction) {
            jumpBehavior.process();
            this.isJumpAction = false;
        }
    }
    

    void inputFrames(VelocityProperties velocityProperties) {
        if (this.gravityActionIndex > 0 && velocityProperties.getVelocityYBasicDecimalP().getUnscaled() > 0) {
            this.isJumpOver = true;
        }
    }
}

