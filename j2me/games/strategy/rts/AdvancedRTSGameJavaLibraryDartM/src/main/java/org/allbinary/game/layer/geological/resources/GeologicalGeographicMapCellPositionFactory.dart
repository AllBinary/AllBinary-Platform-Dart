/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/rand/MyRandomFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/geological/resources/GeologicalGeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/game/layer/geological/resources/GeologicalResource.dart';

class GeologicalGeographicMapCellPositionFactory implements GeographicMapCellPositionFactoryInterface {
    late List<int> resourcePerMapCellType;

    // Java field initializers run after the base constructor
    void initFieldsGeologicalGeographicMapCellPositionFactory() {
    
    }
    

    GeologicalGeographicMapCellPositionFactory(List<int> resourcePerMapCellType) {
        this.initFieldsGeologicalGeographicMapCellPositionFactory();
        this.resourcePerMapCellType = resourcePerMapCellType;
    }
    

    @override
    GeographicMapCellPosition getInstance7(covariant BasicGeographicMap geographicMapInterface, int i_column, int i_row, int columns, int rows, int width, int height) {
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int resources = (this.resourcePerMapCellType[tiledLayer.getCell(i_column, i_row)] + MyRandomFactory.getInstance().getAbsoluteNextInt(1000)).toInt();
        return GeologicalGeographicMapCellPosition(i_column, i_row, columns, rows, width, height, GeologicalResource(resources));
    }
}

