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
// package org.allbinary.media.graphics.geography.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';

class MultiGeographicMapBehavior {
    

    List<GeographicMapCellType?> getCellTypeAt(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition) {
        final int size = geographicMapInterfaceArray.length;
        GeographicMapCellType cellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE;
        for (int index = size; --index >= 0; ) {
            cellType = geographicMapInterfaceArray[index]!.getCellTypeAt(geographicMapCellPosition);
            geographicMapCellTypeArray[index] = cellType;
        }
        return geographicMapCellTypeArray;
    }
}

