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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/DestroyableInterface.dart';
import 'package:allbinary/org/allbinary/game/identification/GroupInterfaceCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/input/GameKeyEventSourceInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLayerInterface.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GeographicMapCellPositionAreaBase.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer2LogHelper.dart';

abstract interface class PathFindingLayerInterface implements WaypointLayerInterface, GameKeyEventSourceInterface, GroupInterfaceCompositeInterface, DestroyableInterface {
    

    BasicArrayList getEndGeographicMapCellPositionList();
    

    bool shouldHandleStartSameAsEnd();
    

    GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea();
    

    SelectionHudPaintable getHudPaintable();
    

    void handleCost(PathFindingLayerInterface ownerLayer);
    

    PathFindingLayerInterface getParentLayer();
    

    RTSLayer2LogHelper getRTSLayer2LogHelper();
    

    void setTarget(PathFindingLayerInterface targetGameLayer);
}

