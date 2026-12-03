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
// package org.allbinary.media.graphics.geography.pathfinding

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase.dart';

class PathFindingNodeCostInfoFactory extends PathFindingNodeCostInfoFactoryBase {
    

    PathFindingNodeCostInfoFactory(int max) {
    }
    

    @override
    void create(covariant BasicGeographicMap geographicMapInterface, covariant GeographicMapCellPosition goingToGeographicMapCellPosition, covariant GeographicMapCellPosition geographicMapCellPosition, int costFromStart, int costToEnd) {
    }
    

    @override
    int getTotalCost(covariant BasicGeographicMap geographicMapInterface, covariant GeographicMapCellPosition comingFromGeographicMapCellPosition, covariant GeographicMapCellPosition geographicMapCellPosition) {
        final GeographicMapCellType geographicMapCellType = geographicMapInterface.getCellTypeAt(comingFromGeographicMapCellPosition);
        final GeographicMapCellType geographicMapCellType2 = geographicMapInterface.getCellTypeAt(geographicMapCellPosition);
        final RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = (geographicMapCellType as RaceTrackGeographicMapCellType);
        final RaceTrackGeographicMapCellType raceTrackGeographicMapCellType2 = (geographicMapCellType2 as RaceTrackGeographicMapCellType);
        return (raceTrackGeographicMapCellType.getTravelCost() + raceTrackGeographicMapCellType2.getTravelCost()) as int;
    }
}

