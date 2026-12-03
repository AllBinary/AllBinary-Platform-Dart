/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.item

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/graphics/font/MyFontProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontInterface.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontProcessor.dart';

class RTSLayerTextAnimation extends Animation implements UpdateMyFontInterface {
    dynamic image;
    dynamic text;
    late MyFontProcessor myFontProcessor;
    int fontHeight = 0;

    // Java field initializers run after the base constructor
    void initFieldsRTSLayerTextAnimation() {
    
    
    this.myFontProcessor = UpdateMyFontProcessor(this);
    this.fontHeight = 0;
    }
    

    RTSLayerTextAnimation(String text, Image image) {
        this.initFieldsRTSLayerTextAnimation();
        this.text = text;
        this.image = image;
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        final Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    @override
    void paintXY(covariant Graphics graphics, int x, int y) {
        this.myFontProcessor.process(graphics);
        super.paintXY(graphics, x, y);
        final int adjustedCostY = (this.image.getHeight() - this.fontHeight).toInt();
        graphics.drawString(this.text, x, y + adjustedCostY, 0);
    }
}

