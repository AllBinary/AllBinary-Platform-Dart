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
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface.dart';

class BasicGeographicMapCellPositionFactory {
    late LogUtil logUtil;
    late List<List<GeographicMapCellPosition?>?> geographicMapCellPositionArray;
    late BasicGeographicMap geographicMapInterface;
    late GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface;
    int columns = 0;
    int rows = 0;
    late AllBinaryTiledLayer tiledLayer;

    // Java field initializers run after the base constructor
    void initFieldsBasicGeographicMapCellPositionFactory() {
    this.logUtil = LogUtil.getInstance();
    
    
    
    
    
    
    }
    

    BasicGeographicMapCellPositionFactory(BasicGeographicMap geographicMapInterface) {
        this.initFieldsBasicGeographicMapCellPositionFactory();
        this.geographicMapInterface = geographicMapInterface;
        this.geographicMapCellPositionFactoryInterface = this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface();
        this.tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        this.columns = this.tiledLayer.getColumns();
        this.rows = this.tiledLayer.getRows();
        this.geographicMapCellPositionArray = List<List<GeographicMapCellPosition?>>.generate(this.rows, (_) => List<GeographicMapCellPosition?>.filled(this.columns, null));
        this.init();
    }
    

    void init() {
        final AllBinaryTiledLayer tiledLayer = this.tiledLayer;
        final int columns = this.getColumns();
        final int rows = this.getRows();
        final int width = tiledLayer.getCellWidth();
        final int height = tiledLayer.getCellHeight();
        for (int column = 0; column < columns; column++) {
            for (int row = 0; row < rows; row++) {
                this.createInstance(column, row, width, height);
            }
        }
    }
    

    void visit(GeographicMapCellPositionFactoryInitVisitorInterface geographicMapCelPositionFactoryInitVisitorInterface) {
        final AllBinaryTiledLayer tiledLayer = this.tiledLayer;
        final int columns = this.getColumns();
        final int rows = this.getRows();
        try {
            late GeographicMapCellPosition cellPosition;
            for (int column = 0; column < columns; column++) {
                for (int row = 0; row < rows; row++) {
                    cellPosition = this.getAt(column, row);
                    geographicMapCelPositionFactoryInitVisitorInterface.visit(tiledLayer, cellPosition);
                }
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonSeps commonSeps = CommonSeps.getInstance();
            this.logUtil.put(StringMaker().append(commonSeps.BRACKET_OPEN).appendint(rows).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(columns).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e);
            throw e;
            }
        }
    }
    

    GeographicMapCellPosition getAt(int i_column, int i_row) {
        return this.geographicMapCellPositionArray[i_row]![i_column]!;
    }
    

    GeographicMapCellPosition getInstance1(GeographicMapCellPosition anotherMapGeographicMapCellPosition) {
        return this.getAt(anotherMapGeographicMapCellPosition.getColumn(), anotherMapGeographicMapCellPosition.getRow());
    }
    

    GeographicMapCellPosition createInstance(int i_column, int i_row, int width, int height) {
        dynamic cellPositionCanBeNull = this.geographicMapCellPositionArray[i_row]![i_column]!;
        if (cellPositionCanBeNull == null) {
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance7(this.geographicMapInterface, i_column, i_row, this.columns, this.rows, width, height);
            this.geographicMapCellPositionArray[i_row]![i_column] = (cellPositionCanBeNull as GeographicMapCellPosition);
        }
        return (cellPositionCanBeNull as GeographicMapCellPosition);
    }
    

    int getColumns() {
        return this.columns;
    }
    

    int getRows() {
        return this.rows;
    }
}

