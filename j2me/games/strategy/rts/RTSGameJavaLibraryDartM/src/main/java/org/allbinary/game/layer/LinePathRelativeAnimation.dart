/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/layer/Layer.dart';
import 'package:allbinary/org/allbinary/game/layer/LinePathAnimation.dart';

class LinePathRelativeAnimation extends LinePathAnimation {
    static final LinePathRelativeAnimation instanceC = LinePathRelativeAnimation();
    

    static LinePathAnimation getInstance() {
        return LinePathRelativeAnimation.instanceC;
    }
    

    @override
    void paint(covariant Graphics graphics, covariant GPoint point, covariant GPoint nextPoint, covariant Layer tiledLayer) {
        graphics.drawLine(nextPoint.getX() - tiledLayer.getXP(), nextPoint.getY() - tiledLayer.getYP(), point.getX() - tiledLayer.getXP(), point.getY() - tiledLayer.getYP());
    }
}

