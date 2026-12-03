/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/layer/Layer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.dart';

class NullRaceTrackGeographicMap implements RaceTrackGeographicMapInterface {
    static final NullRaceTrackGeographicMap NULL_RACE_TRACK_GEOGRAPHIC_MAP = NullRaceTrackGeographicMap();
    

    @override
    int getId() {
        throw JException('RuntimeException', '');
    }
    

    @override
    String getName() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void reset() {
        throw JException('RuntimeException', '');
    }
    

    @override
    AllBinaryTiledLayer getAllBinaryTiledLayer() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool getCellPositionsAt(covariant Layer layer, covariant List<List<GeographicMapCellPosition?>?> currentCellPositionArray, covariant List<List<GeographicMapCellPosition?>?> cellPositionArray) {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellPosition getCellPositionAtXY(int x, int y) {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y) {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getCellTypeFromMapCellTypeInt(int cellTypeId) {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellType getCellTypeAtXY(int x, int y) {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellType getCellTypeAt(covariant GeographicMapCellPosition geographicMapCellPosition) {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory() {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellPositionFactoryInterface getGeographicMapCellPositionFactoryInterface() {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicColor getForegroundBasicColor() {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicColor getBackgroundBasicColor() {
        throw JException('RuntimeException', '');
    }
    

    @override
    RaceTrackInfo getRaceTrackInfo() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setRaceTrackInfo(covariant RaceTrackInfo aRaceTrackInfo) {
        throw JException('RuntimeException', '');
    }
    

    @override
    RaceTrackData getRaceTrackData() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setRaceTrackData(covariant RaceTrackData raceTrackData) {
        throw JException('RuntimeException', '');
    }
}

