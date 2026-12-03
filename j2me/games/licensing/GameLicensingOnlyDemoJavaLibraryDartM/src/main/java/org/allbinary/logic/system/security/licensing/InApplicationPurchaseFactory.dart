/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.logic.system.security.licensing

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/LockableFeature.dart';

class InApplicationPurchaseFactory {
    static final InApplicationPurchaseFactory instance = InApplicationPurchaseFactory();
    

    static InApplicationPurchaseFactory getInstance() {
        return InApplicationPurchaseFactory.instance;
    }
    

    InApplicationPurchaseFactory() {
    }
    

    void init(dynamic anyType, dynamic stateObject) {
    }
    

    void onCreate(dynamic anyType, dynamic stateObject) {
    }
    

    void onStart() {
    }
    

    void onResult(int requestCode, int resultCode, dynamic data) {
    }
    

    void onSaveState(dynamic anyType) {
    }
    

    void onStop() {
    }
    

    void onDestroy() {
    }
    

    void purchase(LockableFeature lockableFeature) {
    }
    

    bool isPurchased(LockableFeature lockableFeature) {
        return false;
    }
    

    void add(LockableFeature lockableFeature) {
    }
    

    String getUserName() {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    bool isEnabled() {
        return false;
    }
}

