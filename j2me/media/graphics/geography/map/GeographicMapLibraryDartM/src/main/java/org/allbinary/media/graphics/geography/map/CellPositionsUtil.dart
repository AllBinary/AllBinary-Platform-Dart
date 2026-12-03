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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';

class CellPositionsUtil {
    static final CellPositionsUtil instance = CellPositionsUtil();
    late BasicArrayList reusableSingleThreadedSurroundingList;
    late List<List<int>?> surroundArray;

    // Java field initializers run after the base constructor
    void initFieldsCellPositionsUtil() {
    this.reusableSingleThreadedSurroundingList = BasicArrayListS(8);
    this.surroundArray = <List<int>>[<int>[-1, -1], <int>[0, -1], <int>[1, -1], <int>[-1, 1], <int>[0, 1], <int>[1, 1], <int>[1, 0], <int>[-1, 0]];
    }

    CellPositionsUtil() {
        this.initFieldsCellPositionsUtil();
    }
    

    static CellPositionsUtil getInstance() {
        return CellPositionsUtil.instance;
    }
    

    BasicArrayList getAll(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition topRightGeographicMapCellPosition, int columns, int rows, BasicArrayList reusableList) {
        reusableList.clear();
        final BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        final int lastColumn = (topRightGeographicMapCellPosition.getColumn() + columns).toInt();
        final int lastRow = (topRightGeographicMapCellPosition.getRow() + rows).toInt();
        if ((columns > 1 && lastColumn > geographicMapInterface.getAllBinaryTiledLayer().getColumns()) || (rows > 1 && lastRow > geographicMapInterface.getAllBinaryTiledLayer().getRows())) {
            return reusableList;
        }
        for (int rowIndex = 0; rowIndex < rows; rowIndex++) {
            for (int columnIndex = 0; columnIndex < columns; columnIndex++) {
                GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionFactory.getAt((topRightGeographicMapCellPosition.getColumn() + columnIndex).toInt(), (topRightGeographicMapCellPosition.getRow() + rowIndex).toInt());
                reusableList.add(geographicMapCellPosition);
            }
        }
        return reusableList;
    }
    

    BasicArrayList getAllSurrounding(BasicGeographicMap geographicMapInterface, BasicArrayList occupyList, BasicArrayList reusableList) {
        reusableList.clear();
        for (int index = (occupyList.size() - 1).toInt(); index >= 0; index--) {
            final GeographicMapCellPosition layerGeographicMapCellPosition = (occupyList.get(index) as GeographicMapCellPosition);
            final BasicArrayList surroundingGeographicMapCellPositionList = this.getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, this.reusableSingleThreadedSurroundingList);
            for (int index2 = (surroundingGeographicMapCellPositionList.size() - 1).toInt(); index2 >= 0; index2--) {
                final GeographicMapCellPosition geographicMapCellPosition = (surroundingGeographicMapCellPositionList.get(index2) as GeographicMapCellPosition);
                if (!reusableList.contains(geographicMapCellPosition) && !occupyList.contains(geographicMapCellPosition)) {
                    reusableList.add(geographicMapCellPosition);
                }
            }
        }
        return reusableList;
    }
    

    BasicArrayList getAllSurroundingAt(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition layerGeographicMapCellPosition, BasicArrayList reusableSurroundingList) {
        reusableSurroundingList.clear();
        final BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int row = 0;
        int column = 0;
        for (int index = 0; index < 8; index++) {
            column = ((layerGeographicMapCellPosition.getColumn() + this.surroundArray[index]![0]).toInt()) as int;
            row = ((layerGeographicMapCellPosition.getRow() + this.surroundArray[index]![1]).toInt()) as int;
            if (tiledLayer.isOnTileLayer(column, row)) {
                final GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                reusableSurroundingList.add(geographicMapCellPosition);
            }
        }
        return reusableSurroundingList;
    }
}

