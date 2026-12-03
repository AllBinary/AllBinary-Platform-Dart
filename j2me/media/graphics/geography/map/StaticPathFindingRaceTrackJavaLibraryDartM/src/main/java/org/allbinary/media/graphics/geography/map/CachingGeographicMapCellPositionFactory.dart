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
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';

class CachingGeographicMapCellPositionFactory extends BasicGeographicMapCellPositionFactory {
    

    CachingGeographicMapCellPositionFactory(BasicGeographicMap geographicMapInterface) : super(geographicMapInterface) {
        
    }
    

    @override
    GeographicMapCellPosition createInstance(int i_column, int i_row, int width, int height) {
        final ABHashtable hashtable = GeographicMapCellPositionFactory.getHashtable();
        final String cellPositionKey = CellPosition.toStringColRow(i_column, i_row);
        dynamic cellPositionCanBeNull = hashtable.get(cellPositionKey);
        if (cellPositionCanBeNull == null) {
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance7(this.geographicMapInterface, i_column, i_row, this.getColumns(), this.getRows(), width, height);
            this.geographicMapCellPositionArray[i_row]![i_column] = (cellPositionCanBeNull as GeographicMapCellPosition);
            hashtable.put(cellPositionKey, cellPositionCanBeNull);
        }
        return (cellPositionCanBeNull as GeographicMapCellPosition);
    }
}

