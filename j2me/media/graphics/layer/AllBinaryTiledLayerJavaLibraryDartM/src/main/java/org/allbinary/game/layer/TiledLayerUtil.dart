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
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';

class TiledLayerUtil {
    static final TiledLayerUtil instance = TiledLayerUtil();
    

    static TiledLayerUtil getInstance() {
        return TiledLayerUtil.instance;
    }
    

    int keepOnBorderdMapX(AllBinaryTiledLayer terrainTiledLayer, int x, int width, int mapBorderBufferWidth) {
        int newX = x;
        int maxRight = (terrainTiledLayer.getWidth() - width - mapBorderBufferWidth).toInt();
        if (x + width > maxRight) {
            newX = maxRight;
        }
        if (x < mapBorderBufferWidth) {
            newX = mapBorderBufferWidth;
        }
        return newX;
    }
    

    int keepOnBorderdMapY(AllBinaryTiledLayer terrainTiledLayer, int y, int height, int mapBorderBufferHeight) {
        int newY = y;
        int maxBottom = (terrainTiledLayer.getHeight() - height - mapBorderBufferHeight).toInt();
        if (y + height > maxBottom) {
            newY = maxBottom;
        }
        if (y < mapBorderBufferHeight) {
            newY = mapBorderBufferHeight;
        }
        return newY;
    }
    

    int keepOnMapX(AllBinaryTiledLayer terrainTiledLayer, int x, int width) {
        int newX = x;
        int maxRight = (terrainTiledLayer.getWidth() - width).toInt();
        if (x >= maxRight) {
            newX = maxRight;
        }
        if (x < 0) {
            newX = 0;
        }
        return newX;
    }
    

    int keepOnMapY(AllBinaryTiledLayer terrainTiledLayer, int y, int height) {
        int newY = y;
        int maxBottom = (terrainTiledLayer.getHeight() - height).toInt();
        if (y >= maxBottom) {
            newY = maxBottom;
        }
        if (y < 0) {
            newY = 0;
        }
        return newY;
    }
}

