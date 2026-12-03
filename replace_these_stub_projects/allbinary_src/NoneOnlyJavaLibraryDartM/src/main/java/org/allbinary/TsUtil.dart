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
// package org.allbinary

import 'package:allbinary/allbinary_java.dart';

//None - Do not use
class TsUtil {
    static final TsUtil instance = TsUtil();
    

    static TsUtil getInstance() {
        return TsUtil.instance;
    }
    

    int hashCode1(dynamic anyType) {
        return anyType.hashCode;
    }
    

    void waitFor(dynamic any, int timeoutMillis) {
        final dynamic anyType = any;
        anyType.wait(timeoutMillis);
    }
    

    List<int> getRecord(dynamic anyType, int recordId) {
        return List<int>.filled(0, 0);
    }
    

    int compareTo(String a, String b) {
        return a.compareTo(b);
    }
    

    bool equalIgnoreCase(String a, String b) {
        return (a.toLowerCase() == b.toLowerCase());
    }
    

    bool equalsNotstring(dynamic anyType, dynamic object2) {
        return anyType.equals(object2);
    }
    

    int toNumberFromChar(int value) {
        return value;
    }
    

    int toNumber(int value) {
        return value;
    }
    

    List<int> getByteArray(String string) {
        return JString.getBytes(string);
    }
    

    bool isItemListener(dynamic owner) {
        return false;
    }
    

    void printAvailableMethods(dynamic anyType) {
    }
    

    void gc() {
        JSystem.gc();
    }
}

