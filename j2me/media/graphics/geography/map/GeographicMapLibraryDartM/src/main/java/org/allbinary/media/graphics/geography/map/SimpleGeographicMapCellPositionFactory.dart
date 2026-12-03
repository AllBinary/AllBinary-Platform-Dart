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
// package org.allbinary.media.graphics.geography.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';

class SimpleGeographicMapCellPositionFactory implements GeographicMapCellPositionFactoryInterface {
    static final GeographicMapCellPosition NULL_GEOGRAPHIC_MAP_CELL_POSITION = GeographicMapCellPosition(-1, -1, -1, -1, -1, -1);
    

    @override
    GeographicMapCellPosition getInstance7(covariant BasicGeographicMap geographicMapInterface, int i_column, int i_row, int columns, int rows, int width, int height) {
        return GeographicMapCellPosition(i_column, i_row, columns, rows, width, height);
    }
}

