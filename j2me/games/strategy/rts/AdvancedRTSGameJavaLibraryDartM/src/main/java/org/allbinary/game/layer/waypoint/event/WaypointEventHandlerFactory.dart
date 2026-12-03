/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint.event

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/event/WaypointEventHandler.dart';

class WaypointEventHandlerFactory {
    static final List<WaypointEventHandler?> eventHandlerArray = <WaypointEventHandler?>[WaypointEventHandler(), WaypointEventHandler(), WaypointEventHandler(), WaypointEventHandler(), WaypointEventHandler(), WaypointEventHandler(), WaypointEventHandler(), WaypointEventHandler(), WaypointEventHandler(), WaypointEventHandler()];
    

    static WaypointEventHandler getInstance1(Group groupInterface) {
        final int groupId = groupInterface.getGroupId();
        return WaypointEventHandlerFactory.eventHandlerArray[groupId]!;
    }
    

    static void removeAll() {
        for (int index = (WaypointEventHandlerFactory.eventHandlerArray.length - 1).toInt(); index >= 0; index--) {
            WaypointEventHandlerFactory.eventHandlerArray[index]!.removeAllListeners();
        }
    }
}

