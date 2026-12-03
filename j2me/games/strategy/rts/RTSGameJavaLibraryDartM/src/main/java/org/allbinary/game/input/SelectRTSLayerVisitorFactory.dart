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
// package org.allbinary.game.input

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/util/visitor/Visitor.dart';
import 'package:allbinary/org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/input/SelectRTSLayerVisitor.dart';
import 'package:allbinary/org/allbinary/game/input/SelectedRTSLayersPlayerGameInput.dart';

class SelectRTSLayerVisitorFactory implements SelectRTSLayerVisitorFactoryInterface {
    static final SelectRTSLayerVisitorFactory instance = SelectRTSLayerVisitorFactory();
    

    static SelectRTSLayerVisitorFactory getInstance() {
        return SelectRTSLayerVisitorFactory.instance;
    }
    

    SelectRTSLayerVisitorFactory() {
    }
    

    @override
    Visitor create(dynamic selectedRTSLayersPlayerGameInput) {
        return SelectRTSLayerVisitor();
    }
}

