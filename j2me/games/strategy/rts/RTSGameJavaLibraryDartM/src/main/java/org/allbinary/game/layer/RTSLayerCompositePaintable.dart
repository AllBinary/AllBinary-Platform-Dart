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
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/graphics/paint/Paintable.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/game/layer/UpgradableRTSLayerHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';

class RTSLayerCompositePaintable extends Paintable {
    late String upgradeCost;
    late String downGradeCost;
    late String UPGRADE;
    late String DOWNGRADE;
    late UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable;

    // Java field initializers run after the base constructor
    void initFieldsRTSLayerCompositePaintable() {
    this.upgradeCost = StringUtil.getInstance().EMPTY_STRING;
    this.downGradeCost = StringUtil.getInstance().EMPTY_STRING;
    this.UPGRADE = "Up: \$";
    this.DOWNGRADE = "Down: \$-";
    
    }
    

    RTSLayerCompositePaintable(UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable) {
        this.initFieldsRTSLayerCompositePaintable();
        this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable;
    }
    

    void update(RTSLayer rtsLayer) {
        if (rtsLayer.isUpgradeable()) {
            this.setUpgradeCost(StringMaker().append(this.UPGRADE).appendint(rtsLayer.getUpgradeCost()).toString());
        } else {
            this.setUpgradeCost(StringUtil.getInstance().EMPTY_STRING);
        }
        if (rtsLayer.isDowngradeable()) {
            this.setDownGradeCost(StringMaker().append(this.DOWNGRADE).appendint(rtsLayer.getDowngradeCost()).toString());
        } else {
            this.setDownGradeCost(StringUtil.getInstance().EMPTY_STRING);
        }
    }
    

    @override
    void paint(covariant Graphics graphics) {
        graphics.drawString(this.getDownGradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, 0);
        graphics.drawString(this.getUpgradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
    }
    

    void setUpgradeCost(String upgradeCost) {
        this.upgradeCost = upgradeCost;
    }
    

    String getUpgradeCost() {
        return this.upgradeCost;
    }
    

    void setDownGradeCost(String downGradeCost) {
        this.downGradeCost = downGradeCost;
    }
    

    String getDownGradeCost() {
        return this.downGradeCost;
    }
}

