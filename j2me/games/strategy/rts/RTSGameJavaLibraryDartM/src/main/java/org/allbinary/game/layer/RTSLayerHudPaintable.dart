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
import 'package:allbinary/org/allbinary/AndroidUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/part/weapon/BasicWeaponPart.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';

class RTSLayerHudPaintable extends SelectionHudPaintable implements UpdateMyFontInterface {
    static final RTSLayerHudPaintable instance = RTSLayerHudPaintable();
    late List<String?> weaponProperties;
    late CollidableDestroyableDamageableLayer rtsLayer;
    int costY = 0;
    int costY1 = 0;
    int fontHeight = 0;

    // Java field initializers run after the base constructor
    void initFieldsRTSLayerHudPaintable() {
    this.weaponProperties = StringUtil.getInstance().getArrayInstance();
    this.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
    this.costY = 0;
    this.costY1 = 0;
    this.fontHeight = 0;
    }
    

    static RTSLayerHudPaintable getInstance() {
        return RTSLayerHudPaintable.instance;
    }
    

    RTSLayerHudPaintable() {
        this.initFieldsRTSLayerHudPaintable();
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        super.updateMeasurement(graphics);
        final Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.costY1 = ((this.y + ((this.weaponProperties.length + 1) * this.fontHeight)).toInt());
        if (!AndroidUtil.isAndroid()) {
            this.costY = this.costY1;
        } else {
            this.costY = ((this.y + ((this.weaponProperties.length + 2) * this.fontHeight)).toInt());
        }
    }
    

    @override
    void updateSelectionInfo() {
        this.setName(this.getRtsLayer().getName());
        final BasicWeaponPart partInterface = (this.getRtsLayer().getPartInterfaceArray()[0]! as BasicWeaponPart);
        this.weaponProperties = partInterface.getWeaponProperties().toStringArray();
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    @override
    void paint(covariant Graphics graphics) {
        super.paint(graphics);
        final int size = this.weaponProperties.length;
        for (int index = 0; index < size; index++) {
            graphics.drawString(this.weaponProperties[index]!, this.textX, this.y + ((index + 1) * this.fontHeight), 0);
        }
    }
    

    void setRtsLayer(RTSLayer rtsLayer) {
        this.rtsLayer = rtsLayer;
    }
    

    CollidableDestroyableDamageableLayer getRtsLayer() {
        return this.rtsLayer;
    }
}

