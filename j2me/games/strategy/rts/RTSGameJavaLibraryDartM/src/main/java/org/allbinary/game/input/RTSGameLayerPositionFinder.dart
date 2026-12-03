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
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/game/input/LayerPositionFinderInterface.dart';

class RTSGameLayerPositionFinder implements LayerPositionFinderInterface {
    static final RTSGameLayerPositionFinder instance = RTSGameLayerPositionFinder();
    

    static RTSGameLayerPositionFinder getInstance() {
        return RTSGameLayerPositionFinder.instance;
    }
    

    RTSGameLayerPositionFinder() {
    }
    

    @override
    AllBinaryLayer getLayerInterface(covariant GeographicMapCellPosition geographicMapCellPosition) {
        return DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
    }
}

