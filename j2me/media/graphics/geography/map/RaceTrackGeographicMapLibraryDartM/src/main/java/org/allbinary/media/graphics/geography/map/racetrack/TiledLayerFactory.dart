/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
import 'package:allbinary/javax/microedition/lcdui/game/TiledLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.dart';

class TiledLayerFactory {
    

    TiledLayer getInstance1(RaceTrackData raceTrackData) {
        final List<List<int>?> mapArray = raceTrackData.getMapArray();
        return TiledLayer(mapArray[0]!.length, mapArray.length, raceTrackData.getTileSetImage(), raceTrackData.getCellWidth(), raceTrackData.getCellHeight());
    }
    

    TiledLayer getMiniInstance(RaceTrackData raceTrackData) {
        final List<List<int>?> mapArray = raceTrackData.getMapArray();
        return TiledLayer(mapArray[0]!.length, mapArray.length, raceTrackData.getMiniTileSetImage(), raceTrackData.getMiniCellWidth(), raceTrackData.getMiniCellHeight());
    }
}

