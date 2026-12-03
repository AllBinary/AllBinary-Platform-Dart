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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/NullAnimationFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/font/MyFontProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontInterface.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/paint/InitUpdatePaintable.dart';
import 'package:allbinary/org/allbinary/input/motion/button/CommonButtons.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonLocationHelper.dart';
import 'package:allbinary/org/allbinary/logic/math/PrimitiveLongUtil.dart';

class SelectionHudPaintable extends InitUpdatePaintable implements UpdateMyFontInterface {
    int y = 0;
    late PrimitiveLongUtil primitiveLongUtil;
    late MyFontProcessor updateMyFontProcessor;
    late MyFontProcessor myFontProcessor;
    int x = 0;
    int textX = 0;
    int imageX = 0;
    late BasicColor basicColor;
    int color = 0;
    int width = 0;
    int height = 0;
    dynamic name;
    late Animation animationInterface;
    int backgroundColor = 0;

    // Java field initializers run after the base constructor
    void initFieldsSelectionHudPaintable() {
    this.y = CommonButtons.getInstance().STANDARD_BUTTON_SIZE + 17;
    
    this.updateMyFontProcessor = UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.x = 0;
    this.textX = 0;
    this.imageX = 0;
    this.basicColor = BasicColorFactory.getInstance().BLACK;
    this.color = 0;
    this.width = 0;
    this.height = 0;
    this.name = StringUtil.getInstance().EMPTY_STRING;
    this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance1(0);
    this.backgroundColor = BasicColorFactory.getInstance().GREY.intValue();
    }
    

    SelectionHudPaintable() {
        this.initFieldsSelectionHudPaintable();
        this.update();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000);
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        final CommonButtons commonButtons = CommonButtons.getInstance();
        final Font font = graphics.getFont();
        this.setHeight((commonButtons.STANDARD_BUTTON_SIZE + font.getHeight()).toInt());
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    @override
    void update() {
        final CommonButtons commonButtons = CommonButtons.getInstance();
        final TouchButtonLocationHelper touchButtonLocationHelper = TouchButtonLocationHelper();
        final DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        this.x = ((commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf()).toInt()) as int;
        this.textX = ((this.getX() + 4).toInt()) as int;
        this.width = ((displayInfoSingleton.getLastWidth() - this.getX() * 2).toInt()) as int;
        this.imageX = ((this.getWidth() + touchButtonLocationHelper.getColumnsRemainderHalf() - 10).toInt()) as int;
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    void updateSelectionInfo() {
    }
    

    void updateInfo() {
    }
    

    PrimitiveLongUtil getPrimitiveLongUtil() {
        return this.primitiveLongUtil;
    }
    

    void setAnimationInterface(Animation animationInterface) {
        this.animationInterface = animationInterface;
    }
    

    Animation getAnimationInterface() {
        return this.animationInterface;
    }
    

    void setName(String name) {
        this.name = name;
    }
    

    String getName() {
        return this.name;
    }
    

    @override
    void setBasicColorP(covariant BasicColor basicColor) {
        this.basicColor = basicColor;
        this.setColor(basicColor.intValue());
    }
    

    BasicColor getBasicColorP() {
        return this.basicColor;
    }
    

    void setColor(int color) {
        this.color = color;
    }
    

    int getColor() {
        return this.color;
    }
    

    int getWidth() {
        return this.width;
    }
    

    void setHeight(int height) {
        this.height = height;
    }
    

    int getHeight() {
        return this.height;
    }
    

    int getX() {
        return this.x;
    }
    

    @override
    void paint(covariant Graphics graphics) {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.backgroundColor);
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor(this.getColor());
        graphics.drawString(this.getName(), this.textX, this.y, 0);
    }
}

