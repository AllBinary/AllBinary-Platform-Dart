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
import 'package:allbinary/org/allbinary/layer/Layer.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';

class BasicGeographicMapUtil {
    static final BasicGeographicMapUtil instance = BasicGeographicMapUtil();
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsBasicGeographicMapUtil() {
    this.logUtil = LogUtil.getInstance();
    }

    BasicGeographicMapUtil() {
        this.initFieldsBasicGeographicMapUtil();
    }
    

    static BasicGeographicMapUtil getInstance() {
        return BasicGeographicMapUtil.instance;
    }
    

    int getBorderingRow(int direction, GeographicMapCellPosition oldGeographicMapCellPosition) {
        final int LOCATION_CHANGE = 1;
        switch (direction) {
            case 0:
                return oldGeographicMapCellPosition.getRow();
            case 1:
                return oldGeographicMapCellPosition.getRow();
            case 2:
                return (oldGeographicMapCellPosition.getRow() + LOCATION_CHANGE) as int;
            case 3:
                return (oldGeographicMapCellPosition.getRow() - LOCATION_CHANGE) as int;
            default:
                throw JException('Exception', "Only Four Directions");
        }
    }
    

    int getBorderingColumn(int direction, GeographicMapCellPosition oldGeographicMapCellPosition) {
        final int LOCATION_CHANGE = 1;
        switch (direction) {
            case 0:
                return (oldGeographicMapCellPosition.getColumn() - LOCATION_CHANGE) as int;
            case 1:
                return (oldGeographicMapCellPosition.getColumn() + LOCATION_CHANGE) as int;
            case 2:
                return oldGeographicMapCellPosition.getColumn();
            case 3:
                return oldGeographicMapCellPosition.getColumn();
            default:
                throw JException('Exception', "Only Four Directions");
        }
    }
    

    bool isSameCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition) {
        final int fromColumn = fromGeographicMapCellPosition.getColumn();
        final int fromRow = fromGeographicMapCellPosition.getRow();
        final int goColumn = toGeographicMapCellPosition.getColumn();
        final int goRow = toGeographicMapCellPosition.getRow();
        if (fromColumn == goColumn && fromRow == goRow) {
            return true;
        } else {
            return false;
        }
    }
    

    List<Layer?> createAllBinaryTiledLayerArray(List<BasicGeographicMap?> geographicMapInterfaceArray) {
        final List<Layer?> tiledLayerArray = List<Layer?>.filled(geographicMapInterfaceArray.length, null);
        return this.getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, 0);
    }
    

    List<Layer?> getAllBinaryTiledLayerArray(List<BasicGeographicMap?> geographicMapInterfaceArray, List<Layer?> tiledLayerArray, int startIndex) {
        late BasicGeographicMap geographicMapInterface;
        final int size = geographicMapInterfaceArray.length;
        int count = 0;
        for (int index = size + startIndex; --index >= startIndex; ) {
            geographicMapInterface = geographicMapInterfaceArray[index]!;
            tiledLayerArray[count++] = geographicMapInterface.getAllBinaryTiledLayer();
        }
        return tiledLayerArray;
    }
    

    void move(List<BasicGeographicMap?> geographicMapInterfaceArray, int dx, int dy) {
        late BasicGeographicMap geographicMapInterface;
        final int size = geographicMapInterfaceArray.length;
        for (int index = size; --index >= 0; ) {
            geographicMapInterface = geographicMapInterfaceArray[index]!;
            geographicMapInterface.getAllBinaryTiledLayer().moveDXY(dx, dy);
        }
    }
    

    void setPosition(List<BasicGeographicMap?> geographicMapInterfaceArray, int x, int y) {
        late BasicGeographicMap geographicMapInterface;
        final int size = geographicMapInterfaceArray.length;
        for (int index = size; --index >= 0; ) {
            geographicMapInterface = geographicMapInterfaceArray[index]!;
            geographicMapInterface.getAllBinaryTiledLayer().setPosition(x, y, geographicMapInterface.getAllBinaryTiledLayer().getZP());
        }
    }
}

