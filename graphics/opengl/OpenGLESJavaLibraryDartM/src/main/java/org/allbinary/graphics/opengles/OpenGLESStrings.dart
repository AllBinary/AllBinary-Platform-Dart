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
// package org.allbinary.graphics.opengles

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';

class OpenGLESStrings {
    

    void set(GL10 gl) {
        throw JException('RuntimeException', '');
    }
    

    void initFont(GL10 gl, int width, int height) {
        throw JException('RuntimeException', '');
    }
    

    void update(GL10 gl, int width, int height) {
        throw JException('RuntimeException', '');
    }
    

    void drawChar(GL10 gl, Graphics graphics, int character, int x, int y, int anchor) {
        throw JException('RuntimeException', '');
    }
    

    void drawChars(GL10 gl, Graphics graphics, List<int> data, int offset, int length, int x, int y, int anchor) {
        throw JException('RuntimeException', '');
    }
    

    void drawString(GL10 gl, Graphics graphics, String string, int x, int y, int anchor) {
        throw JException('RuntimeException', '');
    }
    

    void drawSubstring(GL10 gl, Graphics graphics, String string, int offset, int len, int x, int y, int anchor) {
        throw JException('RuntimeException', '');
    }
    

    int charWidth(int ch) {
        throw JException('RuntimeException', '');
    }
    

    int charsWidth(List<int> ch, int offset, int length) {
        throw JException('RuntimeException', '');
    }
    

    int stringWidth([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is String) {
            return this.stringWidth$1(p0);
        }
        if (!identical(p2, jnone) && p0 is String && p1 is int && p2 is int) {
            return this.stringWidth$3(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'stringWidth');
    }

    int stringWidth$1(String string) {
        throw JException('RuntimeException', '');
    }
    

    int stringWidth$3(String string, int offset, int len) {
        throw JException('RuntimeException', '');
    }
}

