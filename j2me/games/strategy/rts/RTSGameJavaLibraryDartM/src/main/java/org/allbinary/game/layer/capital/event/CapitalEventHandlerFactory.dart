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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast
// package org.allbinary.game.layer.capital.event

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/event/CapitalEventHandler.dart';

class CapitalEventHandlerFactory {
    static final List<CapitalEventHandler?> capitalEventHandlerArray = List<CapitalEventHandler?>.filled(10, null);
    

    static final bool staticInitializer = () {
        for (int index = CapitalEventHandlerFactory.capitalEventHandlerArray.length - 1; index >= 0; index--) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index] = CapitalEventHandler();
        }
        return true;
    }();
    

    static CapitalEventHandler getInstance1(Group groupInterface) {
        final int groupId = groupInterface.getGroupId();
        return CapitalEventHandlerFactory.capitalEventHandlerArray[groupId]!;
    }
    

    static void removeAll() {
        for (int index = CapitalEventHandlerFactory.capitalEventHandlerArray.length - 1; index >= 0; index--) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index]!.removeAllListeners();
        }
    }
}

