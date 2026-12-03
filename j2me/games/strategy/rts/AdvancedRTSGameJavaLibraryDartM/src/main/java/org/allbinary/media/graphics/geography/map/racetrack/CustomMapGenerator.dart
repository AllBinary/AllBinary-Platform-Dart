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
// package org.allbinary.media.graphics.geography.map.racetrack

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLayer.dart';
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.dart';

class CustomMapGenerator extends CustomMapGeneratorBase {
    late List<List<int>?> customMapArray;
    late RaceTrackGeographicMap raceTrackGeographicMap;
    late GeographicMapCellTypeFactory geographicMapCellTypeFactory;
    late DropCellPositionHistory dropCellPositionHistory;

    // Java field initializers run after the base constructor
    void initFieldsCustomMapGenerator() {
    
    
    
    this.dropCellPositionHistory = DropCellPositionHistory.getInstance();
    }
    

    CustomMapGenerator(RaceTrackGeographicMap raceTrackGeographicMap) {
        this.initFieldsCustomMapGenerator();
        this.raceTrackGeographicMap = raceTrackGeographicMap;
        this.geographicMapCellTypeFactory = this.raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        final List<List<int>?> mapArray = raceTrackGeographicMap.getRaceTrackData().getMapArray();
        final int size2 = mapArray[0]!.length;
        this.customMapArray = List<List<int>>.generate(mapArray.length, (_) => List<int>.filled(size2, 0));
        if (mapArray.length != this.customMapArray.length || mapArray[0]!.length != this.customMapArray[0]!.length) {
            throw JException('Exception', "Array Incorrect");
        }
    }
    

    @override
    void copyMapIntoCustomMap() {
        List<List<int>?> mapArray = this.raceTrackGeographicMap.getRaceTrackData().getMapArray();
        int startIndex2 = (mapArray[0]!.length - 1).toInt();
        for (int index = (mapArray.length - 1).toInt(); index >= 0; index--) {
            for (int index2 = startIndex2; index2 >= 0; index2--) {
                this.customMapArray[index]![index2] = this.getCustomType(index2, index, mapArray[index]![index2]);
            }
        }
    }
    

    @override
    int getCustomType(int column, int row, int currentType) {
        final int emptyType = this.geographicMapCellTypeFactory.getEmptyType();
        final BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory();
        final CellPosition cellPosition = geographicMapCellPositionFactory.getAt(column, row);
        if (this.dropCellPositionHistory.isCellPositionWithDrop(cellPosition)) {
            final AllBinaryLayer layer = this.dropCellPositionHistory.getLayerInterface(cellPosition);
            if (layer == AllBinaryLayer.NULL_ALLBINARY_LAYER) {
                return emptyType;
            }
            final AdvancedRTSGameLayer rtsLayer = (layer as AdvancedRTSGameLayer);
            if (!(rtsLayer.getType() == WaypointLayer.getStaticType())) {
                return emptyType;
            }
        }
        return currentType;
    }
    

    @override
    List<List<int>?> getCustomMapArray() {
        return this.customMapArray;
    }
}

