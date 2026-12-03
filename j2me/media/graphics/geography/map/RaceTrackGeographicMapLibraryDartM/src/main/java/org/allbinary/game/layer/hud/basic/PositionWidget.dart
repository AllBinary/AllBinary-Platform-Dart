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
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/game/graphics/hud/BasicHud.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';

//super.paint(graphics, positionString, currentPostString, offset2, offset);
class PositionWidget extends BasicHud {
    int position = 0;
    late String positionString;

    // Java field initializers run after the base constructor
    void initFieldsPositionWidget() {
    this.position = 0;
    this.positionString = StringUtil.getInstance().EMPTY_STRING;
    }
    

    PositionWidget(int position, int location, int direction, BasicColor basicColor) : super(location, direction, 2, basicColor) {
        this.initFieldsPositionWidget();
        
        this.updateMaxHeight = 10;
        this.updateMaxWidth = 40;
    }
    

    int get() {
        return this.position;
    }
    

    void set(int position) {
        this.position = position;
        this.positionString = PositionWidget.toString1(this.get());
    }
    

    void paint(Graphics graphics) {
        super.paintString(graphics, this.positionString);
    }
    

    static String toString1(int position) {
        StringMaker stringBuffer = StringMaker();
        stringBuffer.append(jstr(position));
        if (position == 1) {
            stringBuffer.append("st");
        } else if (position == 2) {
            stringBuffer.append("nd");
        } else if (position == 3) {
            stringBuffer.append("rd");
        } else {
            stringBuffer.append("th");
        }
        return stringBuffer.toString();
    }
}

