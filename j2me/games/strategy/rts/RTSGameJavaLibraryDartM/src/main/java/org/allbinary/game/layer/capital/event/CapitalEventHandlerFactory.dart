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
// package org.allbinary.game.layer.capital.event

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/event/CapitalEventHandler.dart';

class CapitalEventHandlerFactory {
    static List<CapitalEventHandler?> get capitalEventHandlerArray { CapitalEventHandlerFactory.jclinit(); return CapitalEventHandlerFactory.capitalEventHandlerArray_jstatic; }
    static set capitalEventHandlerArray(List<CapitalEventHandler?> jvalue) { CapitalEventHandlerFactory.jclinit(); CapitalEventHandlerFactory.capitalEventHandlerArray_jstatic = jvalue; }
    static List<CapitalEventHandler?> capitalEventHandlerArray_jstatic = List<CapitalEventHandler?>.filled(10, null);
    

    static bool jclinitStarted = false;
    static void jclinit() {
        if (CapitalEventHandlerFactory.jclinitStarted) { return; }
        CapitalEventHandlerFactory.jclinitStarted = true;
        CapitalEventHandlerFactory.staticInitializer();
    }

    static void staticInitializer() {
        for (int index = (CapitalEventHandlerFactory.capitalEventHandlerArray.length - 1).toInt(); index >= 0; index--) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index] = CapitalEventHandler();
        }
    }
    

    static CapitalEventHandler getInstance1(Group groupInterface) {
        CapitalEventHandlerFactory.jclinit();
        final int groupId = groupInterface.getGroupId();
        return CapitalEventHandlerFactory.capitalEventHandlerArray[groupId]!;
    }
    

    static void removeAll() {
        CapitalEventHandlerFactory.jclinit();
        for (int index = (CapitalEventHandlerFactory.capitalEventHandlerArray.length - 1).toInt(); index >= 0; index--) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index]!.removeAllListeners();
        }
    }
}

