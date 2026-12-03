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
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/javax/microedition/lcdui/NullImage.dart';
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';

class RaceTrackData {
    late Image tileSetImage;
    late Image miniTileSetImage;
    int cellWidth = 0;
    int cellHeight = 0;
    int miniCellWidth = 0;
    int miniCellHeight = 0;
    late List<List<int>?> mapArray;
    late List<int> cellTypeIdToGeographicMapCellTypeArray;
    late List<CellPosition?> NO_OVER_PASSES_ARRAY;
    late List<CellPosition?> overPassGeographicMapCellPositionArray;
    late int id;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackData() {
    this.tileSetImage = NullImage.NULL_IMAGE;
    this.miniTileSetImage = NullImage.NULL_IMAGE;
    this.cellWidth = 0;
    this.cellHeight = 0;
    this.miniCellWidth = 0;
    this.miniCellHeight = 0;
    this.mapArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY;
    this.cellTypeIdToGeographicMapCellTypeArray = NullUtil.getInstance().NULL_INT_ARRAY;
    this.NO_OVER_PASSES_ARRAY = List<CellPosition?>.filled(0, null);
    this.overPassGeographicMapCellPositionArray = this.NO_OVER_PASSES_ARRAY;
    
    }
    

    RaceTrackData(int id, int cellWidth, int cellHeight, int miniCellWidth, int miniCellHeight, List<int> cellTypeIdToGeographicMapCellTypeArray, List<List<int>?> mapArray) {
        this.initFieldsRaceTrackData();
        this.id = id;
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.miniCellWidth = miniCellWidth;
        this.miniCellHeight = miniCellHeight;
        this.mapArray = mapArray;
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
    }
    

    void setMapArray(List<List<int>?> mapArray) {
        this.mapArray = mapArray;
    }
    

    List<List<int>?> getMapArray() {
        return this.mapArray;
    }
    

    void setCellTypeIdToGeographicMapCellTypeArray(List<int> cellTypeIdToGeographicMapCellTypeArray) {
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
    }
    

    List<int> getCellTypeIdToGeographicMapCellTypeArray() {
        return this.cellTypeIdToGeographicMapCellTypeArray;
    }
    

    void setCellWidth(int cellWidth) {
        this.cellWidth = cellWidth;
    }
    

    int getCellWidth() {
        return this.cellWidth;
    }
    

    void setCellHeight(int cellHeight) {
        this.cellHeight = cellHeight;
    }
    

    int getCellHeight() {
        return this.cellHeight;
    }
    

    List<CellPosition?> getOverPassGeographicMapCellPositionArray() {
        return this.overPassGeographicMapCellPositionArray;
    }
    

    void setOverPassGeographicMapCellPositionArray(List<CellPosition?> overPassGeographicMapCellPositionArray) {
        this.overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray;
    }
    

    Image getTileSetImage() {
        return this.tileSetImage;
    }
    

    void setTileSetImage(Image tileSetImage) {
        this.tileSetImage = tileSetImage;
    }
    

    Image getMiniTileSetImage() {
        return this.miniTileSetImage;
    }
    

    void setMiniTileSetImage(Image miniTileSetImage) {
        this.miniTileSetImage = miniTileSetImage;
    }
    

    int getMiniCellWidth() {
        return this.miniCellWidth;
    }
    

    void setMiniCellWidth(int miniCellWidth) {
        this.miniCellWidth = miniCellWidth;
    }
    

    int getMiniCellHeight() {
        return this.miniCellHeight;
    }
    

    void setMiniCellHeight(int miniCellHeight) {
        this.miniCellHeight = miniCellHeight;
    }
    

    void setId(int id) {
        this.id = id;
    }
    

    int getId() {
        return this.id;
    }
}

