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
import 'package:allbinary/org/allbinary/game/layer/CostLayerInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/rts/technology/event/TechEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/graphics/font/MyFontProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontInterface.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontProcessor.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/math/PrimitiveLongUtil.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';

class RTSLayerCostAnimation extends Animation implements TechEventListenerInterface, UpdateMyFontInterface {
    late LogUtil logUtil;
    late PrimitiveLongUtil primitiveLongUtil;
    late String DOLLAR;
    dynamic image;
    late CostLayerInterfaceFactoryInterface layerInterfaceFactoryInterface;
    late MyFontProcessor myFontProcessor;
    late List<int> costString;
    int len = 0;
    int adjustedCostX = 0;
    int fontHeight = 0;

    // Java field initializers run after the base constructor
    void initFieldsRTSLayerCostAnimation() {
    this.logUtil = LogUtil.getInstance();
    this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000);
    this.DOLLAR = "\$";
    
    
    this.myFontProcessor = UpdateMyFontProcessor(this);
    this.costString = NullUtil.getInstance().NULL_CHAR_ARRAY;
    this.len = 0;
    this.adjustedCostX = 0;
    this.fontHeight = 0;
    }
    

    RTSLayerCostAnimation(Image image, CostLayerInterfaceFactoryInterface layerInterfaceFactoryInterface) {
        this.initFieldsRTSLayerCostAnimation();
        this.image = image;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
        this.update();
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        final Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.adjustedCostX = font.stringWidth(this.DOLLAR);
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject event) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    @override
    void onTechEvent(covariant AllBinaryEventObject event) {
        try {
            this.update();
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "onTechEvent", e);
            }
        }
    }
    

    void update() {
        this.len = 0;
        this.costString = this.primitiveLongUtil.getCharArray(this.layerInterfaceFactoryInterface.getCost());
        this.len = this.primitiveLongUtil.getCurrentTotalDigits();
    }
    

    @override
    void paintXY(covariant Graphics graphics, int x, int y) {
        this.myFontProcessor.process(graphics);
        super.paintXY(graphics, x, y);
        final int adjustedCostY = (this.image.getHeight() - this.fontHeight).toInt();
        int xa = x + 2;
        graphics.drawString(this.DOLLAR, xa, y + adjustedCostY, 0);
        graphics.drawChars(this.costString, 0, this.len, x + this.adjustedCostX, y + adjustedCostY, 0);
    }
}

