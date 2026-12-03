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
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInput.dart';

class NoPlayerGameInput extends PlayerGameInput {
    static final NoPlayerGameInput SINGLETON = NoPlayerGameInput();
    

    static NoPlayerGameInput getInstance() {
        return NoPlayerGameInput.SINGLETON;
    }
    

    NoPlayerGameInput() : super(BasicArrayListD(), BasicArrayListD(), -1) {
        
    }
    

    @override
    void onDownGameKeyEvent(covariant GameKeyEvent gameKeyEvent) {
    }
    

    @override
    void onUpGameKeyEvent(covariant GameKeyEvent gameKeyEvent) {
    }
}

