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
import 'package:allbinary/org/allbinary/logic/math/MathUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';

class BasicGeographicMap extends SimpleGeographicMap implements GeographicMapInterface {
    static final List<BasicGeographicMap?> NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = List<BasicGeographicMap?>.filled(0, null);
    late MathUtil mathUtil;
    late BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
    late GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface;
    late GeographicMapCellTypeFactory geographicMapCellTypeFactory_jfield;

    // Java field initializers run after the base constructor
    void initFieldsBasicGeographicMap() {
    this.mathUtil = MathUtil.getInstance();
    
    
    
    }
    

    BasicGeographicMap(int id, String name, List<int> cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer tiledLayer, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor, GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory) : super(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor) {
        this.initFieldsBasicGeographicMap();
        
        this.geographicMapCellPositionFactoryInterface = geographicMapCellPositionFactoryInterface;
        this.geographicMapCellPositionFactory = geographicMapCellPositionBaseFactory.getInstance1(this);
        this.geographicMapCellTypeFactory_jfield = geographicMapCellTypeFactory;
    }
    

    GeographicMapCellPosition getCellPosition(int direction, GeographicMapCellPosition oldGeographicMapCellPosition) {
        switch (direction) {
            case 0:
                return this.geographicMapCellPositionFactory.getAt((oldGeographicMapCellPosition.getColumn() - 1).toInt(), oldGeographicMapCellPosition.getRow());
            case 1:
                return this.geographicMapCellPositionFactory.getAt((oldGeographicMapCellPosition.getColumn() + 1).toInt(), oldGeographicMapCellPosition.getRow());
            case 2:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), (oldGeographicMapCellPosition.getRow() - 1).toInt());
            case 3:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), (oldGeographicMapCellPosition.getRow() + 1).toInt());
            default:
                throw JException('Exception', "Only Four Directions");
        }
    }
    

    GeographicMapCellPosition getCellPositionNoThrow(int direction, GeographicMapCellPosition oldGeographicMapCellPosition) {
        switch (direction) {
            case 0:
                if (oldGeographicMapCellPosition.getColumn() - 1 >= 0) {
                    return this.geographicMapCellPositionFactory.getAt((oldGeographicMapCellPosition.getColumn() - 1).toInt(), oldGeographicMapCellPosition.getRow());
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            case 1:
                if (oldGeographicMapCellPosition.getColumn() + 1 < this.getAllBinaryTiledLayer().getColumns()) {
                    return this.geographicMapCellPositionFactory.getAt((oldGeographicMapCellPosition.getColumn() + 1).toInt(), oldGeographicMapCellPosition.getRow());
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            case 2:
                if (oldGeographicMapCellPosition.getRow() - 1 >= 0) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), (oldGeographicMapCellPosition.getRow() - 1).toInt());
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            case 3:
                if (oldGeographicMapCellPosition.getRow() + 1 < this.getAllBinaryTiledLayer().getRows()) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), (oldGeographicMapCellPosition.getRow() + 1).toInt());
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            default:
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    }
    

    bool isOfFourDirections(GeographicMapCellPosition oldGeographicMapCellPosition, GeographicMapCellPosition newGeographicMapCellPosition) {
        for (int index = 0; index < 4; index++) {
            if (identical(newGeographicMapCellPosition, this.getCellPositionNoThrow(index, oldGeographicMapCellPosition))) {
                return true;
            }
        }
        return false;
    }
    

    @override
    GeographicMapCellPosition getCellPositionAtXY(int x, int y) {
        final AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        final int i_column = this.mathUtil.abs(x ~/ allBinaryTiledLayer.getCellHeight());
        final int i_row = this.mathUtil.abs(y ~/ allBinaryTiledLayer.getCellWidth());
        return this.geographicMapCellPositionFactory.getAt(i_column, i_row);
    }
    

    @override
    GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y) {
        final AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        final int i_column = this.mathUtil.abs(x ~/ allBinaryTiledLayer.getCellHeight());
        final int i_row = this.mathUtil.abs(y ~/ allBinaryTiledLayer.getCellWidth());
        if (allBinaryTiledLayer.getColumns() > i_column && allBinaryTiledLayer.getRows() > i_row) {
            try {
                return this.geographicMapCellPositionFactory.getAt(i_column, i_row);
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            }
        } else {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    }
    

    bool isOnMap(GeographicMapCellPosition geographicMapCellPosition) {
        final AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        final int i_column = geographicMapCellPosition.getColumn();
        final int i_row = geographicMapCellPosition.getRow();
        if (allBinaryTiledLayer.getColumns() > i_column && allBinaryTiledLayer.getRows() > i_row) {
            return true;
        } else {
            return false;
        }
    }
    

    BasicArrayList getCellPositionAtNoThrow(int x, int y, int x2, int y2, BasicArrayList geographicMapCellPositionList) {
        geographicMapCellPositionList.clear();
        final AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        final int i_columnMin = this.mathUtil.abs(x ~/ allBinaryTiledLayer.getCellHeight());
        final int i_rowMin = this.mathUtil.abs(y ~/ allBinaryTiledLayer.getCellWidth());
        final int i_columnMax = (this.mathUtil.abs(x2 ~/ allBinaryTiledLayer.getCellHeight()) + 1).toInt();
        final int i_rowMax = (this.mathUtil.abs(y2 ~/ allBinaryTiledLayer.getCellWidth()) + 1).toInt();
        for (int columnIndex = i_columnMin; columnIndex < i_columnMax; columnIndex++) {
            for (int rowIndex = i_rowMin; rowIndex < i_rowMax; rowIndex++) {
                if (allBinaryTiledLayer.getColumns() > columnIndex && allBinaryTiledLayer.getRows() > rowIndex) {
                    geographicMapCellPositionList.add(this.geographicMapCellPositionFactory.getAt(columnIndex, rowIndex));
                }
            }
        }
        return geographicMapCellPositionList;
    }
    

    @override
    bool getCellPositionsAt(covariant Layer layer, covariant List<List<GeographicMapCellPosition?>?> currentCellPositionArray, covariant List<List<GeographicMapCellPosition?>?> cellPositionArray) {
        bool hasChanged = false;
        final int size = cellPositionArray.length;
        final int size2 = cellPositionArray[0]!.length;
        final int xPortion = layer.getXP() ~/ (size - 1);
        final int yPortion = layer.getYP() ~/ (size - 1);
        for (int index = 0; index < size; index++) {
            for (int index2 = 0; index2 < size2; index2++) {
                final int x = xPortion * index;
                final int y = yPortion * index;
                cellPositionArray[index]![index2] = this.getCellPositionAtXY(x, y);
                if (currentCellPositionArray[index]![index2]! != cellPositionArray[index]![index2]!) {
                    hasChanged = true;
                }
            }
        }
        return hasChanged;
    }
    

    @override
    GeographicMapCellType getCellTypeAtXY(int x, int y) {
        GeographicMapCellPosition cellPosition = this.getCellPositionAtXY(x, y);
        return this.getCellTypeAt(cellPosition);
    }
    

    @override
    BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory() {
        return this.geographicMapCellPositionFactory;
    }
    

    @override
    GeographicMapCellPositionFactoryInterface getGeographicMapCellPositionFactoryInterface() {
        return this.geographicMapCellPositionFactoryInterface;
    }
    

    GeographicMapCellTypeFactory getGeographicMapCellTypeFactory() {
        return this.geographicMapCellTypeFactory_jfield;
    }
    

    @override
    int getId() {
        return super.getId();
    }
    

    @override
    String getName() {
        return super.getName();
    }
    

    @override
    void reset() {
        super.reset();
    }
    

    @override
    AllBinaryTiledLayer getAllBinaryTiledLayer() {
        return super.getAllBinaryTiledLayer();
    }
    

    @override
    int getCellTypeFromMapCellTypeInt(int cellTypeId) {
        return super.getCellTypeFromMapCellTypeInt(cellTypeId);
    }
    

    @override
    GeographicMapCellType getCellTypeAt(covariant GeographicMapCellPosition cellPosition) {
        return super.getCellTypeAt(cellPosition);
    }
    

    @override
    BasicColor getForegroundBasicColor() {
        return super.getForegroundBasicColor();
    }
    

    @override
    BasicColor getBackgroundBasicColor() {
        return super.getBackgroundBasicColor();
    }
}

