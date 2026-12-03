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
// package org.allbinary.emulator.swt

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/thread/NullRunnable.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Display.dart';

class SWTProcessor {
    static final SWTProcessor instance = SWTProcessor();
    late Runnable runnable;

    // Java field initializers run after the base constructor
    void initFieldsSWTProcessor() {
    this.runnable = NullRunnable.getInstance();
    }
    

    static SWTProcessor getInstance() {
        return SWTProcessor.instance;
    }
    

    SWTProcessor() {
        this.initFieldsSWTProcessor();
    }
    

    void process(Display display) {
        display.sleep();
    }
}

