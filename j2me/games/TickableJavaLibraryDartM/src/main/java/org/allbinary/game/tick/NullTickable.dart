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
// package org.allbinary.game.tick

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/game/tick/TickableInterface.dart';

class NullTickable implements TickableInterface {
    static final NullTickable SINGLETON = NullTickable();
    late String NAME;

    // Java field initializers run after the base constructor
    void initFieldsNullTickable() {
    this.NAME = "NulLTickable";
    }

    NullTickable() {
        this.initFieldsNullTickable();
    }
    

    static NullTickable getInstance() {
        return NullTickable.SINGLETON;
    }
    

    @override
    void processTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
    }
    

    @override
    String getName() {
        return this.NAME;
    }
}

