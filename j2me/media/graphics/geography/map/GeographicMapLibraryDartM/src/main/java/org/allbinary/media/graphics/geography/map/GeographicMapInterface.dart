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
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/layer/Layer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.dart';

abstract interface class GeographicMapInterface {
    

    int getId();
    

    String getName();
    

    void reset();
    

    AllBinaryTiledLayer getAllBinaryTiledLayer();
    

    bool getCellPositionsAt(Layer layer, List<List<GeographicMapCellPosition?>?> currentCellPositionArray, List<List<GeographicMapCellPosition?>?> cellPositionArray);
    

    GeographicMapCellPosition getCellPositionAtXY(int x, int y);
    

    GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y);
    

    int getCellTypeFromMapCellTypeInt(int cellTypeId);
    

    GeographicMapCellType getCellTypeAtXY(int x, int y);
    

    GeographicMapCellType getCellTypeAt(GeographicMapCellPosition geographicMapCellPosition);
    

    BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory();
    

    GeographicMapCellPositionFactoryInterface getGeographicMapCellPositionFactoryInterface();
    

    BasicColor getForegroundBasicColor();
    

    BasicColor getBackgroundBasicColor();
}

