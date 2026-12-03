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
// package org.allbinary.game.input.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/LayerPositionFinderInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.dart';

class AdvancedRTSGameLayerPositionFinder implements LayerPositionFinderInterface {
    static final AdvancedRTSGameLayerPositionFinder instance = AdvancedRTSGameLayerPositionFinder();
    

    static AdvancedRTSGameLayerPositionFinder getInstance() {
        return AdvancedRTSGameLayerPositionFinder.instance;
    }
    

    AdvancedRTSGameLayerPositionFinder() {
    }
    

    @override
    AllBinaryLayer getLayerInterface(covariant GeographicMapCellPosition geographicMapCellPosition) {
        AllBinaryLayer layerInterface = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        if (layerInterface == AllBinaryLayer.NULL_ALLBINARY_LAYER) {
            layerInterface = WaypointCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        }
        return layerInterface;
    }
}

