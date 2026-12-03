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
// package org.platform

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';

class ThreedObjResources {
    static final ThreedObjResources instance = ThreedObjResources();
    late ABHashtable hashtable;

    // Java field initializers run after the base constructor
    void initFieldsThreedObjResources() {
    this.hashtable = StdUtil.getInstance().createHashtable();
    }

    ThreedObjResources() {
        this.initFieldsThreedObjResources();
    }
    

    static ThreedObjResources getInstance() {
        return ThreedObjResources.instance;
    }
    

    String get(dynamic resourceName) {
        final String resourceName2 = (this.hashtable.get(resourceName) as String);
        if (resourceName2 != null) {
            return resourceName2;
        }
        return resourceName;
    }
}

