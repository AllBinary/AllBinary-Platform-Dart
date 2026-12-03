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
// package org.allbinary.game.layer.geographic.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/javax/microedition/lcdui/NullImage.dart';
import 'package:allbinary/org/allbinary/graphics/Anchor.dart';
import 'package:allbinary/org/allbinary/image/PaintableToImageUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/view/ViewPositionBase.dart';
import 'package:allbinary/org/allbinary/game/layer/geographic/map/MiniMapLayer.dart';

class ImageMiniMapLayer extends MiniMapLayer {
    late Image image_jfield;
    int anchor = 0;

    // Java field initializers run after the base constructor
    void initFieldsImageMiniMapLayer() {
    this.image_jfield = NullImage.NULL_IMAGE;
    this.anchor = Anchor.TOP_LEFT;
    }
    

    ImageMiniMapLayer(BasicGeographicMap geographicMapInterface, ViewPositionBase viewPosition) : super(geographicMapInterface, viewPosition) {
        this.initFieldsImageMiniMapLayer();
        
    }
    

    @override
    void init() {
        int aWidth = this.allBinaryTiledLayer.getWidth();
        int aHeight = this.allBinaryTiledLayer.getHeight();
        this.image_jfield = PaintableToImageUtil.getImage(this.allBinaryTiledLayer, aWidth, aHeight);
    }
    

    @override
    void paint(covariant Graphics graphics) {
        graphics.drawImage(this.image_jfield, this.x, this.y, this.anchor);
        this.paintDots(graphics);
    }
}

