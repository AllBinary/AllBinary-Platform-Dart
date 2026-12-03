/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer.capital.event

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';

class CapitalEvent extends AllBinaryEventObject {
    int value = 0;

    // Java field initializers run after the base constructor
    void initFieldsCapitalEvent() {
    this.value = 0;
    }
    

    CapitalEvent(dynamic anyType) : super(anyType) {
        this.initFieldsCapitalEvent();
        
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("CapitalEvent: Value: \n");
        stringBuffer.appendint(this.getValue());
        return stringBuffer.toString();
    }
    

    int getValue() {
        return this.value;
    }
    

    void setValue(int value) {
        this.value = value;
    }
}

