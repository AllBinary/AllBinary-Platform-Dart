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
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/game/TiledLayer.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';

class AllBinaryJ2METiledLayer extends AllBinaryTiledLayer {
    late TiledLayer tiledLayerP;
    int debugColor = 0;
    late Font font2;

    // Java field initializers run after the base constructor
    void initFieldsAllBinaryJ2METiledLayer() {
    
    
    this.font2 = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 4);
    }
    

    AllBinaryJ2METiledLayer(int dataId, TiledLayer tiledLayer, List<List<int>?> mapTwoDArray, int debugColor) : super(dataId, tiledLayer.getWidth(), tiledLayer.getHeight(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()) {
        this.initFieldsAllBinaryJ2METiledLayer();
        
        this.tiledLayerP = tiledLayer;
        this.debugColor = debugColor;
        this.setCells(mapTwoDArray);
    }
    

    @override
    void paint(covariant Graphics graphics) {
        this.tiledLayerP.paint(graphics);
    }
    

    void paintDebug(Graphics graphics) {
        final Font font = graphics.getFont();
        graphics.setFont(this.font2);
        graphics.setColor(this.debugColor);
        int x = this.tiledLayerP.getX();
        int y = this.tiledLayerP.getY();
        int firstColumn = 0;
        int firstRow = 0;
        final int totalColumns = this.tiledLayerP.getColumns();
        final int totalRows = this.tiledLayerP.getRows();
        int x0 = x;
        int tile = 0;
        final int tileHeight = this.tiledLayerP.getCellHeight();
        final int tileWidth = this.tiledLayerP.getCellWidth();
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final StringMaker stringMaker = StringMaker();
        for (int rowIndex = firstRow; rowIndex < totalRows; rowIndex++, y += (tileHeight) as int) {
            x = x0;
            for (int columnIndex = firstColumn; columnIndex < totalColumns; columnIndex++, x += (tileWidth) as int) {
                tile = this.tiledLayerP.getCell(columnIndex, rowIndex);
                if (tile < 0) {
                    tile = this.tiledLayerP.getAnimatedTile(tile);
                }
                if (tile == 0) {
                    continue;
                }
                tile--;
                stringMaker.delete(0, stringMaker.length());
                graphics.drawString(stringMaker.appendint(columnIndex).append(commonSeps.COMMA).appendint(rowIndex).append(commonSeps.COLON).appendint(tile).toString(), x + 5, y + 10, 0);
            }
        }
        graphics.setFont(font);
    }
    

    @override
    void moveDXY(int dx, int dy) {
        this.tiledLayerP.move(dx, dy);
        super.moveDXY(-dx, -dy);
    }
    

    @override
    void setPosition([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p2, jnone) && p0 is int && p1 is int && p2 is int) {
            this.setPosition$3(p0, p1, p2);
            return;
        }
        if (!identical(p1, jnone) && identical(p2, jnone) && p0 is int && p1 is int) {
            this.setPosition$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'setPosition');
    }

    dynamic setPosition$2(covariant dynamic p0, covariant dynamic p1) {
        throw JException('AbstractMethodError', 'setPosition');
    }

    void setPosition$3(int x, int y, int z) {
        this.tiledLayerP.setPosition(x, y);
        super.setPosition(-x, -y, z);
    }
    

    TiledLayer getTiledLayer() {
        return this.tiledLayerP;
    }
    

    @override
    int getCellWidth() {
        return this.tiledLayerP.getCellWidth();
    }
    

    @override
    int getCellHeight() {
        return this.tiledLayerP.getCellHeight();
    }
    

    @override
    int getCell(int col, int row) {
        return this.tiledLayerP.getCell(col, row);
    }
    

    @override
    int getColumns() {
        return this.tiledLayerP.getColumns();
    }
    

    @override
    int getRows() {
        return this.tiledLayerP.getRows();
    }
    

    @override
    void setCell(int col, int row, int index) {
        this.tiledLayerP.setCell(col, row, index);
    }
    

    @override
    int getAnimatedTile(int animationTileIndex) {
        return this.tiledLayerP.getAnimatedTile(animationTileIndex);
    }
}

