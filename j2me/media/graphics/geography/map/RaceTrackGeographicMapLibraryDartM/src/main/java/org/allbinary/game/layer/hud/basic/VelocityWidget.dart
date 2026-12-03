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
// package org.allbinary.game.layer.hud.basic

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureUtil.dart';
import 'package:allbinary/org/allbinary/game/graphics/hud/BasicHud.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/font/MyFontProcessor.dart';
import 'package:allbinary/org/allbinary/logic/math/MathUtil.dart';
import 'package:allbinary/org/allbinary/logic/math/PrimitiveLongSingleton.dart';
import 'package:allbinary/org/allbinary/logic/math/PrimitiveLongUtil.dart';

class VelocityWidget extends BasicHud {
    late List<int> KILOMETERS_PER_HOUR_STR;
    int totalChars = 0;
    int velocity = 0;
    int maxVelocity = 0;
    late List<int> string;
    int totalDigits = 0;
    int powerOfTenVelocity = 0;
    late PrimitiveLongUtil primitiveLongUtil;
    int offset = 0;
    int offset2 = 0;

    // Java field initializers run after the base constructor
    void initFieldsVelocityWidget() {
    this.KILOMETERS_PER_HOUR_STR = <int>[32, 107, 109, 47, 104];
    this.totalChars = this.KILOMETERS_PER_HOUR_STR.length;
    
    
    this.string = PrimitiveLongSingleton.getInstance().ZERO;
    this.totalDigits = 1;
    
    
    this.offset = 0;
    this.offset2 = 0;
    }
    

    VelocityWidget(int powerOfTenVelocity, int location, int direction, BasicColor basicColor) : super(location, direction, 2, basicColor) {
        this.initFieldsVelocityWidget();
        
        this.powerOfTenVelocity = powerOfTenVelocity;
        this.maxVelocity = powerOfTenVelocity;
        this.velocity = 0;
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(powerOfTenVelocity);
        this.updateMaxHeight = 14;
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        final Font font = graphics.getFont();
        this.updateMaxWidth = font.getSize() * (5 + MathUtil.getInstance().getTotalDigits(this.powerOfTenVelocity) + 1);
        super.updateMeasurement(graphics);
        this.offset = ((MyFontProcessor.defaultStringWidth(font, this.primitiveLongUtil.getMaxDigits()) + MyFontProcessor.defaultStringWidth(font, 2)).toInt()) as int;
        this.offset2 = ((this.offset - MyFontProcessor.defaultStringWidth(font, this.totalDigits) - MyFontProcessor.defaultStringWidth(font, 2)).toInt()) as int;
    }
    

    int get() {
        return this.velocity;
    }
    

    void add(int value) {
        this.set(this.velocity + value);
    }
    

    void set(int value) {
        int lastVelocity = this.velocity;
        this.velocity = value;
        if (this.velocity > this.maxVelocity) {
            this.velocity = 0;
        }
        if (lastVelocity != this.velocity) {
            this.string = this.primitiveLongUtil.getCharArray(this.velocity * 18);
            if (OpenGLFeatureUtil.getInstance().isAnyThreed()) {
                this.totalDigits = ((this.primitiveLongUtil.getCurrentTotalDigits() + 1).toInt()) as int;
            } else {
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
            }
            this.myFontProcessor = this.updateMyFontProcessor;
        }
    }
    

    void reduce(int value) {
        this.set(this.velocity - value);
    }
    

    void paint(Graphics graphics) {
        super.paintDXY(graphics, this.string, 0, this.totalDigits, this.KILOMETERS_PER_HOUR_STR, 0, this.totalChars, this.offset2, this.offset);
    }
}

