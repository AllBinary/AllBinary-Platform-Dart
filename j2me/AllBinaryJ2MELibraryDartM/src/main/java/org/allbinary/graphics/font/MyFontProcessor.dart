/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.font

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';

class MyFontProcessor {
    static final MyFontProcessor instance = MyFontProcessor();
    

    static int defaultCharWidth(Font font) {
        return font.charWidth(67);
    }
    

    static int defaultStringWidth(Font font, int size) {
        return (MyFontProcessor.defaultCharWidth(font) * size) as int;
    }
    

    static MyFontProcessor getInstance() {
        return MyFontProcessor.instance;
    }
    

    void process(Graphics graphics) {
    }
}

