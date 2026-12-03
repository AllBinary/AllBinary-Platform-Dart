/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import 'package:allbinary/org/allbinary/animation/transition/shake/NoShakeAnimationListener.dart';
import 'package:allbinary/org/allbinary/animation/transition/shake/ShakeAnimationListener.dart';
import 'package:allbinary/org/allbinary/animation/transition/shake/ShakeAnimationListenerFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/GameConfigurationCentral.dart';
import 'package:allbinary/org/allbinary/game/tick/TickableInterface.dart';
import 'package:allbinary/org/allbinary/media/AllBinaryNoVibration.dart';
import 'package:allbinary/org/allbinary/media/AllBinaryVibration.dart';
import 'package:allbinary/org/allbinary/media/AllBinaryVibrationME.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';

class AdvancedRTSProperties {
    late ShakeAnimationListener shakeListener;
    late AllBinaryVibrationME vibration;
    int duration = 0;
    late TickableInterface waypointBehaviorBase;

    // Java field initializers run after the base constructor
    void initFieldsAdvancedRTSProperties() {
    
    
    
    
    }
    

    static AdvancedRTSProperties createPropertiesSimulated() {
        return AdvancedRTSProperties(NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER, AllBinaryNoVibration.NO_VIBRATION, 0, WaypointBehaviorBase());
    }
    

    static AdvancedRTSProperties createProperties() {
        return AdvancedRTSProperties(ShakeAnimationListenerFactory.getInstance(), AllBinaryVibration.getInstance(), (GameConfigurationCentral.getInstance().VIBRATION.getValue()).toInt() * 100, WaypointBehaviorBase());
    }
    

    AdvancedRTSProperties(ShakeAnimationListener shakeListener, AllBinaryVibrationME vibration, int duration, TickableInterface waypointBehaviorBase) {
        this.initFieldsAdvancedRTSProperties();
        this.shakeListener = shakeListener;
        this.vibration = vibration;
        this.duration = duration;
        this.waypointBehaviorBase = waypointBehaviorBase;
    }
}

