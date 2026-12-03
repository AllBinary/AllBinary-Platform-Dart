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
// package org.allbinary.game.input

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/configuration/persistance/GamePersistanceStrings.dart';
import 'package:allbinary/org/allbinary/game/input/mapping/PersistentInputMapping.dart';
import 'package:allbinary/org/allbinary/input/motion/button/BasicTouchInputFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/TouchMotionGestureFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/TrackballMotionGestureFactory.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/allbinary/game/input/PCKeyFactory.dart';
import 'package:allbinary/org/allbinary/game/input/Input.dart';

class PCGameInputMapping extends PersistentInputMapping {
    

    PCGameInputMapping() : super(GamePersistanceStrings.getInstance().SAVED_INPUT_CONFIGURATION_RECORD_ID) {
        
    }
    

    @override
    void init(covariant AbeClientInformationInterface abeClientInformation) {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        PCKeyFactory.getInstance();
        TouchMotionGestureFactory.getInstance();
        TrackballMotionGestureFactory.getInstance();
        BasicTouchInputFactory.getInstance();
        super.init(abeClientInformation);
        if (this.getTotalMapped() == 0 || this.isDefaultNew()) {
            this.getInputMapping().addMapping(this.getDefault());
            this.save(abeClientInformation);
        }
    }
    

    @override
    bool isDelete(covariant Input input) {
        if (input == PCKeyFactory.getInstance().DEL) {
            return true;
        } else {
            return false;
        }
    }
    

    @override
    bool isSystemInput(covariant Input input) {
        return false;
    }
}

