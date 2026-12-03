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
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/javax/microedition/lcdui/NullImage.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomImageItem.dart';
import 'package:allbinary/org/allbinary/logic/java/character/CharArrayFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/font/MyFontProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontInterface.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontProcessor.dart';
import 'package:allbinary/org/allbinary/logic/math/PrimitiveLongUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSInterface.dart';

class TechnologyRTSInterfaceImageItem extends ABCustomImageItem implements UpdateMyFontInterface {
    late RTSInterface rtsInterface;
    late PrimitiveLongUtil primitiveLongUtil;
    late String LEVEL;
    late String COST;
    late String DOLLAR;
    late MyFontProcessor myFontProcessor_jfield;
    late List<int> costString;
    int costLength = 0;
    late List<int> levelString;
    int levelLength = 0;
    int adjustedCostLabelY = 0;
    int adjustedCostX = 0;
    int adjustedCostY = 0;
    int adjustedLevelX = 0;
    int adjustedLevelY = 0;

    // Java field initializers run after the base constructor
    void initFieldsTechnologyRTSInterfaceImageItem() {
    
    this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000);
    this.LEVEL = "Level";
    this.COST = "Cost";
    this.DOLLAR = "\$";
    this.myFontProcessor_jfield = UpdateMyFontProcessor(this);
    this.costString = CharArrayFactory.getInstance().getZeroCharArray();
    this.costLength = 0;
    this.levelString = CharArrayFactory.getInstance().getZeroCharArray();
    this.levelLength = 0;
    this.adjustedCostLabelY = 0;
    this.adjustedCostX = 0;
    this.adjustedCostY = 0;
    this.adjustedLevelX = 0;
    this.adjustedLevelY = 0;
    }
    

    TechnologyRTSInterfaceImageItem(String label, Image img, int layout, String altText, BasicColor basicColor, RTSInterface rtsInterface) : super(label, img, layout, altText, basicColor, 0) {
        this.initFieldsTechnologyRTSInterfaceImageItem();
        
        this.rtsInterface = rtsInterface;
        this.update();
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        final Font font = graphics.getFont();
        final int fontHeight = font.getHeight();
        int imageHeight = 0;
        final Image image = this.getImage();
        if (image != NullImage.NULL_IMAGE) {
            imageHeight = image.getHeight();
        }
        this.adjustedCostLabelY = (-this.yOffset + imageHeight - (3 * fontHeight)) as int;
        this.adjustedCostY = (-this.yOffset + imageHeight - (2 * fontHeight)) as int;
        this.adjustedCostX = ((2 + (this.DOLLAR.length * (fontHeight - 1))).toInt()) as int;
        this.adjustedLevelY = (-this.yOffset + imageHeight - fontHeight) as int;
        this.adjustedLevelX = ((2 + (this.LEVEL.length * (fontHeight - 1))).toInt()) as int;
        this.myFontProcessor_jfield = MyFontProcessor.getInstance();
    }
    

    RTSInterface getRtsInterface() {
        return this.rtsInterface;
    }
    

    void update() {
        this.costString = this.primitiveLongUtil.getCharArray(this.getRtsInterface().getUpgradeCost());
        this.levelString = this.primitiveLongUtil.getCharArray(this.getRtsInterface().getLevel());
    }
    

    @override
    void paintXY(covariant Graphics graphics, int x, int y) {
        this.myFontProcessor_jfield.process(graphics);
        super.paintXY(graphics, x, y);
        int xa = x + 2;
        graphics.drawString(this.COST, xa, y + this.adjustedCostLabelY, 0);
        graphics.drawString(this.DOLLAR, xa, y + this.adjustedCostY, 0);
        graphics.drawChars(this.costString, 0, this.costLength, x + this.adjustedCostX, y + this.adjustedCostY, 0);
        graphics.drawString(this.LEVEL, xa, y + this.adjustedLevelY, 0);
        graphics.drawChars(this.levelString, 0, this.levelLength, x + this.adjustedLevelX, y + this.adjustedLevelY, 0);
    }
}

