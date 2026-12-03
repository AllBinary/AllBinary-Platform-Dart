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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';

class MultiSelectPaintable extends SelectionHudPaintable {
    late BasicArrayList rootNameList;
    late List<int> totalCharArray;
    late String rootNamesString;
    late String TOTAL;
    int backgroundColor_jfield = 0;
    int totalWidth = 0;
    int textLine2Y = 0;

    // Java field initializers run after the base constructor
    void initFieldsMultiSelectPaintable() {
    this.rootNameList = BasicArrayListD();
    this.totalCharArray = NullUtil.getInstance().NULL_CHAR_ARRAY;
    this.rootNamesString = StringUtil.getInstance().EMPTY_STRING;
    this.TOTAL = "Total Selected: ";
    this.backgroundColor_jfield = BasicColorFactory.getInstance().GREY.intValue();
    this.totalWidth = 0;
    this.textLine2Y = 0;
    }
    

    MultiSelectPaintable() {
        this.initFieldsMultiSelectPaintable();
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        super.updateMeasurement(graphics);
        final Font font = graphics.getFont();
        this.totalWidth = font.stringWidth(this.TOTAL);
        this.textLine2Y = ((this.y + font.getHeight()).toInt());
    }
    

    @override
    void update([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is BasicArrayList) {
            this.update$1(p0);
            return;
        }
        if (identical(p0, jnone)) {
            this.update$0();
            return;
        }
        throw JException('NoSuchMethodError', 'update');
    }

    dynamic update$0() {
        return super.update();
    }

    void update$1(BasicArrayList list) {
        this.clear();
        int size = list.size();
        this.totalCharArray = this.getPrimitiveLongUtil().getCharArray(size);
        for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
            RTSLayer rtsLayer = (list.get(index) as RTSLayer);
            if (!this.rootNameList.contains(rtsLayer.getRootName())) {
                this.rootNameList.add(rtsLayer.getRootName());
            }
        }
        final String COMMA_SEP = CommonSeps.getInstance().COMMA_SEP;
        final StringMaker stringBuffer = StringMaker();
        for (int index = (this.rootNameList.size() - 1).toInt(); index >= 0; index--) {
            String rootName = (this.rootNameList.get(index) as String);
            stringBuffer.append(rootName);
            if (index != 0) {
                stringBuffer.append(COMMA_SEP);
            }
        }
        this.rootNamesString = stringBuffer.toString();
    }
    

    void clear() {
        this.rootNameList.clear();
    }
    

    @override
    void paint(covariant Graphics graphics) {
        graphics.setColor(this.backgroundColor_jfield);
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor(this.getColor());
        graphics.drawString(this.TOTAL, this.textX, this.y, 0);
        graphics.drawChars(this.totalCharArray, 0, this.getPrimitiveLongUtil().getCurrentTotalDigits(), this.textX + this.totalWidth, this.y, 0);
        graphics.drawString(this.rootNamesString, this.textX, this.textLine2Y, 0);
    }
}

