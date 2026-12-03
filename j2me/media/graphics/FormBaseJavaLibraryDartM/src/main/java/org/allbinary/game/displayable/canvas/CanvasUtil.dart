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
// package org.allbinary.game.displayable.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Canvas.dart';
import 'package:allbinary/org/allbinary/string/CommonPhoneStrings.dart';

class CanvasUtil {
    

    CanvasUtil() {
    }
    

    static String getKeyName(int key) {
        final CommonPhoneStrings commonPhoneStrings = CommonPhoneStrings.getInstance();
        if (key == Canvas.UP) {
            return commonPhoneStrings.UP;
        } else if (key == Canvas.DOWN) {
            return commonPhoneStrings.DOWN;
        } else if (key == Canvas.RIGHT) {
            return commonPhoneStrings.RIGHT;
        } else if (key == Canvas.LEFT) {
            return commonPhoneStrings.LEFT;
        } else if (key == Canvas.FIRE) {
            return commonPhoneStrings.FIRE;
        }
        return "UNKNOWN KEY";
    }
}

