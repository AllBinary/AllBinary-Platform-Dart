// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.graphics.form

import 'package:allbinary/allbinary_java.dart';

class ScreenInfo {
    static final ScreenInfo instance = ScreenInfo();
    int SMALL_WIDTH = 0;
    int SMALL_HEIGHT = 0;
    int MEDIUM_WIDTH = 0;
    int MEDIUM_HEIGHT = 0;

    // Java field initializers run after the base constructor
    void initFieldsScreenInfo() {
    this.SMALL_WIDTH = 320;
    this.SMALL_HEIGHT = 240;
    this.MEDIUM_WIDTH = 800;
    this.MEDIUM_HEIGHT = 600;
    }

    ScreenInfo() {
        this.initFieldsScreenInfo();
    }
    

    static ScreenInfo getInstance() {
        return ScreenInfo.instance;
    }
}

