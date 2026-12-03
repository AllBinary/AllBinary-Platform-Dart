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
// package org.allbinary.game.view

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/layer/Layer.dart';
import 'package:allbinary/org/allbinary/layer/NullLayer.dart';
import 'package:allbinary/org/allbinary/view/ViewPosition.dart';

class TileLayerPositionIntoViewPosition extends ViewPosition {
    late Layer tiledLayer;

    // Java field initializers run after the base constructor
    void initFieldsTileLayerPositionIntoViewPosition() {
    this.tiledLayer = NullLayer.getInstance();
    }
    

    TileLayerPositionIntoViewPosition() : super(0, 0, 0) {
        this.initFieldsTileLayerPositionIntoViewPosition();
        
    }
    

    @override
    int getX() {
        return (super.getX() - this.tiledLayer.getXP()) as int;
    }
    

    @override
    int getY() {
        return (super.getY() - this.tiledLayer.getYP()) as int;
    }
    

    @override
    int getZ() {
        return (super.getZ() - this.tiledLayer.getZP()) as int;
    }
    

    void setTiledLayer(AllBinaryTiledLayer tiledLayer) {
        this.tiledLayer = tiledLayer;
    }
}

