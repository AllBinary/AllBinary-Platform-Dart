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
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/logic/java/character/CharArrayFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/font/MyFontProcessor.dart';
import 'package:allbinary/org/allbinary/input/motion/button/CommonButtons.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerCompositePaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/UpgradableWideRTSLayerPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';

class UpgradableRTSLayerHudPaintable extends SelectionHudPaintable {
    static final UpgradableRTSLayerHudPaintable instance = UpgradableRTSLayerHudPaintable();
    late String PERCENT;
    late CollidableDestroyableDamageableLayer rtsLayer;
    int costY = 0;
    int costY1 = 0;
    int percentCompleteX2 = 0;
    late RTSLayerCompositePaintable rtsLayerCompositePaintableLateInit;
    int charHeight = 0;
    int charWidth = 0;
    int percentComplete = 0;
    int percentCompleteX = 0;
    late List<int> percentCompleteArray;
    int currentTotalDigits = 0;

    // Java field initializers run after the base constructor
    void initFieldsUpgradableRTSLayerHudPaintable() {
    this.PERCENT = "%";
    this.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
    this.costY = 0;
    this.costY1 = 0;
    this.percentCompleteX2 = 0;
    
    this.charHeight = 0;
    this.charWidth = 0;
    this.percentComplete = 0;
    this.percentCompleteX = 0;
    this.percentCompleteArray = CharArrayFactory.getInstance().getZeroCharArray();
    this.currentTotalDigits = 0;
    }
    

    static UpgradableRTSLayerHudPaintable getInstance() {
        return UpgradableRTSLayerHudPaintable.instance;
    }
    

    UpgradableRTSLayerHudPaintable() {
        this.initFieldsUpgradableRTSLayerHudPaintable();
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        super.updateMeasurement(graphics);
        final Font font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.charWidth = MyFontProcessor.defaultCharWidth(font);
    }
    

    @override
    void update() {
        super.update();
        final CommonButtons commonButtons = CommonButtons.getInstance();
        this.costY = ((this.y + commonButtons.STANDARD_BUTTON_SIZE).toInt());
        this.costY1 = ((this.y + commonButtons.STANDARD_BUTTON_SIZE - this.charHeight).toInt());
        this.percentCompleteX2 = ((this.imageX + commonButtons.STANDARD_BUTTON_SIZE - this.charWidth).toInt()) as int;
        final DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        if (displayInfoSingleton.getLastWidth() > 320) {
            this.rtsLayerCompositePaintableLateInit = UpgradableWideRTSLayerPaintable(this);
        } else {
            this.rtsLayerCompositePaintableLateInit = RTSLayerCompositePaintable(this);
        }
    }
    

    @override
    void updateSelectionInfo() {
        final RTSLayer rtsLayer = (this.getRtsLayer() as RTSLayer);
        this.rtsLayerCompositePaintableLateInit.update(rtsLayer);
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.setName(rtsLayer.getName());
    }
    

    @override
    void updateInfo() {
        final RTSLayer rtsLayer = (this.getRtsLayer() as RTSLayer);
        this.percentComplete = rtsLayer.getPercentComplete();
        if (this.percentComplete < 10) {
            this.percentCompleteX = 32;
        } else if (this.percentComplete < 100) {
            this.percentCompleteX = 24;
        } else {
            this.percentCompleteX = 16;
        }
        this.percentCompleteArray = this.getPrimitiveLongUtil().getCharArray(this.percentComplete);
        this.currentTotalDigits = this.getPrimitiveLongUtil().getCurrentTotalDigits();
    }
    

    @override
    void paint(covariant Graphics graphics) {
        super.paint(graphics);
        this.rtsLayerCompositePaintableLateInit.paint(graphics);
        graphics.drawChars(this.percentCompleteArray, 0, this.currentTotalDigits, this.imageX + this.percentCompleteX, this.costY, 0);
        graphics.drawString(this.PERCENT, this.percentCompleteX2, this.costY, 0);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }
    

    void setRtsLayer(RTSLayer rtsLayer) {
        this.rtsLayer = rtsLayer;
    }
    

    CollidableDestroyableDamageableLayer getRtsLayer() {
        return this.rtsLayer;
    }
}

