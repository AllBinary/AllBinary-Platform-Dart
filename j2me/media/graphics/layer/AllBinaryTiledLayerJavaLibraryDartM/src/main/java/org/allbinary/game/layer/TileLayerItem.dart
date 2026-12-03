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
import 'package:allbinary/javax/microedition/lcdui/Screen.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItemInterface.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';

class TileLayerItem extends ABCustomItem implements ABCustomItemInterface {
    late AllBinaryTiledLayer tiledLayer;

    // Java field initializers run after the base constructor
    void initFieldsTileLayerItem() {
    
    }
    

    TileLayerItem(String label, AllBinaryTiledLayer tiledLayer, int layout, String altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : super(label, backgroundBasicColor, foregroundBasicColor) {
        this.initFieldsTileLayerItem();
        
        this.tiledLayer = tiledLayer;
    }
    

    @override
    void setOwner(dynamic owner) {
    }
    

    @override
    int getMinimumWidth() {
        return this.tiledLayer.getWidth();
    }
    

    @override
    int getMinimumHeight() {
        return this.tiledLayer.getHeight();
    }
    

    int getMinContentHeight() {
        return this.tiledLayer.getHeight();
    }
    

    int getMinContentWidth() {
        return this.tiledLayer.getWidth();
    }
    

    int getPrefContentHeight(int width) {
        return this.tiledLayer.getHeight();
    }
    

    int getPrefContentWidth(int height) {
        return this.tiledLayer.getWidth();
    }
    

    @override
    void paintXY(covariant Graphics graphics, int x, int y) {
        this.tiledLayer.setPosition(x, y, this.tiledLayer.getZP());
        this.tiledLayer.paint(graphics);
    }
    

    @override
    void paintUnselected(covariant Graphics graphics, int x, int y) {
    }
    

    @override
    String getLabel() {
        return super.getLabel();
    }
}

