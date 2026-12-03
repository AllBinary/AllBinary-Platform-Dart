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
// package org.allbinary

import 'package:allbinary/allbinary_java.dart';

//import org.allbinary.logic.communication.log.PreLogUtil;
class AppletUtil {
    static bool applet = false;
    

    AppletUtil() {
    }
    

    static void setApplet() {
        AppletUtil.applet = true;
    }
    

    static bool isAppletLoader(dynamic anyType) {
        return AppletUtil.applet;
    }
}

