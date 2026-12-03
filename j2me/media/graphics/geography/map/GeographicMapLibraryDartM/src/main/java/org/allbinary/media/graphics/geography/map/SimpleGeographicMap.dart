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
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';

class SimpleGeographicMap {
    late CommonStrings commonStrings;
    late int id;
    late String name;
    late List<int> cellTypeIdToGeographicMapCellType;
    late AllBinaryTiledLayer tiledLayer;
    late BasicColor foregroundBasicColor;
    late BasicColor backgroundBasicColor;
    late GeographicMapCellTypeFactory geographicMapCellTypeFactory;

    // Java field initializers run after the base constructor
    void initFieldsSimpleGeographicMap() {
    this.commonStrings = CommonStrings.getInstance();
    
    
    
    
    this.foregroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR;
    this.backgroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR;
    this.geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
    }
    

    SimpleGeographicMap(int id, String name, List<int> cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer tiledLayer, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor) {
        this.initFieldsSimpleGeographicMap();
        this.id = id;
        this.name = name;
        this.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType;
        this.tiledLayer = tiledLayer;
        this.setBackgroundBasicColor(backgroundBasicColor);
        this.setForegroundBasicColor(foregroundBasicColor);
    }
    

    int getId() {
        return this.id;
    }
    

    String getName() {
        return this.name;
    }
    

    void reset() {
    }
    

    AllBinaryTiledLayer getAllBinaryTiledLayer() {
        return this.tiledLayer;
    }
    

    GeographicMapCellType getCellTypeAt(GeographicMapCellPosition cellPosition) {
        final int i_column = cellPosition.getColumn();
        final int i_row = cellPosition.getRow();
        int cellTypeId = this.tiledLayer.getCell(i_column, i_row);
        if (cellTypeId < 0) {
            cellTypeId = this.tiledLayer.getAnimatedTile(cellTypeId);
        }
        return this.geographicMapCellTypeFactory.get(this.cellTypeIdToGeographicMapCellType[cellTypeId]);
    }
    

    int getCellTypeFromMapCellTypeInt(int cellTypeId) {
        return this.cellTypeIdToGeographicMapCellType[cellTypeId];
    }
    

    BasicColor getForegroundBasicColor() {
        return this.foregroundBasicColor;
    }
    

    void setForegroundBasicColor(BasicColor foregroundBasicColor) {
        this.foregroundBasicColor = foregroundBasicColor;
    }
    

    BasicColor getBackgroundBasicColor() {
        return this.backgroundBasicColor;
    }
    

    void setBackgroundBasicColor(BasicColor backgroundBasicColor) {
        this.backgroundBasicColor = backgroundBasicColor;
    }
}

