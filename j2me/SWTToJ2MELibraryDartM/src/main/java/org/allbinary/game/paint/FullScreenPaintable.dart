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
// package org.allbinary.game.paint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/graphics/Anchor.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/font/MyFontProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontInterface.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/paint/Paintable.dart';

//SwtToJ2ME
class FullScreenPaintable extends Paintable implements UpdateMyFontInterface {
    late DisplayInfoSingleton displayInfo;
    late MyFontProcessor myFontProcessor;
    late String FULLSCREEN_TEXT;
    int anchor = 0;
    int Y = 0;
    int beginWidth = 0;

    // Java field initializers run after the base constructor
    void initFieldsFullScreenPaintable() {
    this.displayInfo = DisplayInfoSingleton.getInstance();
    this.myFontProcessor = UpdateMyFontProcessor(this);
    this.FULLSCREEN_TEXT = "F11 - Toggle Fullscreen";
    this.anchor = Anchor.TOP_LEFT;
    this.Y = 0;
    this.beginWidth = 0;
    }
    

    static FullScreenPaintable getInstance() {
        return FullScreenPaintable();
    }
    

    FullScreenPaintable() {
        this.initFieldsFullScreenPaintable();
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        final Font font = graphics.getFont();
        this.Y = ((4 * font.getHeight()).toInt()) as int;
        this.beginWidth = (font.stringWidth(this.FULLSCREEN_TEXT) >> 1);
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    @override
    void paint(covariant Graphics graphics) {
        this.myFontProcessor.process(graphics);
        final int halfWidth = this.displayInfo.getLastHalfWidth();
        final int height = this.displayInfo.getLastHeight();
        graphics.drawString(this.FULLSCREEN_TEXT, halfWidth - this.beginWidth, height - this.Y, this.anchor);
    }
}

