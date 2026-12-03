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
import 'package:allbinary/org/allbinary/game/layer/hud/LapInfo.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';

class LapWidget extends BasicHud {
    late String LAP_STR;
    late String OF_STR;
    late String string;

    // Java field initializers run after the base constructor
    void initFieldsLapWidget() {
    this.LAP_STR = "Lap ";
    this.OF_STR = " of ";
    this.string = StringUtil.getInstance().EMPTY_STRING;
    }
    

    LapWidget(int location, int direction, BasicColor basicColor) : super(location, direction, 2, basicColor) {
        this.initFieldsLapWidget();
        
        this.updateMaxHeight = 15;
        this.updateMaxWidth = 40;
    }
    

    void update(LapInfo lapInfo) {
        StringMaker stringBuffer = StringMaker();
        stringBuffer.delete(0, stringBuffer.length());
        stringBuffer.append(this.LAP_STR);
        stringBuffer.appendint(lapInfo.getCurrentLap());
        stringBuffer.append(this.OF_STR);
        stringBuffer.appendint(lapInfo.getTotalLaps());
        this.string = stringBuffer.toString();
    }
    

    void paint(Graphics graphics) {
        super.paintString(graphics, this.string);
    }
}

