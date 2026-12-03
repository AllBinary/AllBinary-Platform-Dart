/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer.building.event

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerEvent.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventListenerInterface.dart';
import 'package:allbinary/org/allbinary/logic/util/event/handler/BasicEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/BuildingEventListenerInterface.dart';

class LocalPlayerBuildingEventHandler extends BasicEventHandler {
    static LocalPlayerBuildingEventHandler eventHandler = LocalPlayerBuildingEventHandler();
    

    LocalPlayerBuildingEventHandler() {
    }
    

    static LocalPlayerBuildingEventHandler getInstance() {
        return LocalPlayerBuildingEventHandler.eventHandler;
    }
    

    @override
    void process(covariant AllBinaryEventObject eventObject, covariant EventListenerInterface eventListenerInterface) {
        final BuildingEventListenerInterface buildingEventListenerInterface = (((eventListenerInterface as dynamic) as BuildingEventListenerInterface));
        buildingEventListenerInterface.onBuildingEvent(((eventObject as dynamic) as RTSLayerEvent));
    }
}

