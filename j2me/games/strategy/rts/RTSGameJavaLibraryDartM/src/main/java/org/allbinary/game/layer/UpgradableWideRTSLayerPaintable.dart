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
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerCompositePaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/UpgradableRTSLayerHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';

class UpgradableWideRTSLayerPaintable extends RTSLayerCompositePaintable {
    late String cost;

    // Java field initializers run after the base constructor
    void initFieldsUpgradableWideRTSLayerPaintable() {
    this.cost = StringUtil.getInstance().EMPTY_STRING;
    }
    

    UpgradableWideRTSLayerPaintable(UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable) : super(upgradableRTSLayerHudPaintable) {
        this.initFieldsUpgradableWideRTSLayerPaintable();
        
    }
    

    @override
    void update(covariant RTSLayer rtsLayer) {
        super.update(rtsLayer);
        this.setCost(StringMaker().append(this.getUpgradeCost()).append(CommonSeps.getInstance().SPACE).append(this.getDownGradeCost()).toString());
    }
    

    @override
    void paint(covariant Graphics graphics) {
        graphics.drawString(this.getCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
    }
    

    void setCost(String cost) {
        this.cost = cost;
    }
    

    String getCost() {
        return this.cost;
    }
}

