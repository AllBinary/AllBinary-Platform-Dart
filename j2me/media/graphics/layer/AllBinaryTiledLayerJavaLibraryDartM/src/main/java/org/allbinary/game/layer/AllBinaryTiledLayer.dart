/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/graphics/paint/PaintableInterface.dart';
import 'package:allbinary/org/allbinary/layer/Layer.dart';
import 'package:allbinary/org/allbinary/layer/NamedInterface.dart';

class AllBinaryTiledLayer extends Layer implements NamedInterface, PaintableInterface {
    int cellWidth = 0;
    int cellHeight = 0;
    int halfWidth = 0;
    int halfHeight = 0;
    int halfCellWidth = 0;
    int halfCellHeight = 0;
    late int dataId;

    // Java field initializers run after the base constructor
    void initFieldsAllBinaryTiledLayer() {
    
    
    
    
    
    
    
    }
    

    AllBinaryTiledLayer(int dataId, int width, int height, int cellWidth, int cellHeight) : super(0, 0) {
        this.initFieldsAllBinaryTiledLayer();
        
        this.dataId = dataId;
        this.setLayerWidth(width);
        this.setLayerHeight(height);
        super.setPosition(0, 0, 0);
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.halfWidth = (this.getWidth() >> 1);
        this.halfHeight = (this.getHeight() >> 1);
        this.halfCellWidth = (cellWidth >> 1);
        this.halfCellHeight = (cellHeight >> 1);
    }
    

    void setCells(List<List<int>?> mapTwoDArray) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("Start: r: ");
        stringBuffer.appendint(mapTwoDArray.length);
        stringBuffer.append(" c: ");
        stringBuffer.appendint(mapTwoDArray[0]!.length);
        stringBuffer.append(" rows: ");
        stringBuffer.appendint(this.getRows());
        stringBuffer.append(" columns: ");
        stringBuffer.appendint(this.getColumns());
        this.logUtil.putF(stringBuffer.toString(), this, "setCells");
        final int rows = this.getRows();
        final int columns = this.getColumns();
        for (int col = 0; col < columns; col++) {
            for (int row = 0; row < rows; row++) {
                this.setCell(col, row, mapTwoDArray[row]![col]);
            }
        }
    }
    

    void updateCells(List<List<int>?> mapTwoDArray, int fromTileId, int toTileId) {
        final int rows = this.getRows();
        final int columns = this.getColumns();
        for (int col = 0; col < columns; col++) {
            for (int row = 0; row < rows; row++) {
                if (fromTileId == mapTwoDArray[row]![col]) {
                    mapTwoDArray[row]![col] = toTileId;
                    this.setCell(col, row, mapTwoDArray[row]![col]);
                }
            }
        }
    }
    

    @override
    String getName() {
        return jClassName(this);
    }
    

    @override
    void paint(covariant Graphics graphics) {
    }
    

    @override
    void paintThreed(covariant Graphics graphics) {
    }
    

    int getX2() {
        return (this.x + this.getWidth()) as int;
    }
    

    int getY2() {
        return (this.y + this.getHeight()) as int;
    }
    

    int getZ2() {
        return (this.z + this.getDepth());
    }
    

    int getCellWidth() {
        return this.cellWidth;
    }
    

    int getCellHeight() {
        return this.cellHeight;
    }
    

    int getCell(int col, int row) {
        return -1;
    }
    

    int getColumns() {
        return -1;
    }
    

    int getRows() {
        return -1;
    }
    

    void setCell(int col, int row, int tileIndex) {
    }
    

    int getHalfWidth() {
        return this.halfWidth;
    }
    

    int getHalfHeight() {
        return this.halfHeight;
    }
    

    int getDataId() {
        return this.dataId;
    }
    

    int getHalfCellWidth() {
        return this.halfCellWidth;
    }
    

    int getHalfCellHeight() {
        return this.halfCellHeight;
    }
    

    bool isOnTileLayer(int column, int row) {
        if (this.getColumns() > column && this.getRows() > row && row >= 0 && column >= 0) {
            return true;
        } else {
            return false;
        }
    }
    

    int getAnimatedTile(int animationTileIndex) {
        return animationTileIndex;
    }
}

