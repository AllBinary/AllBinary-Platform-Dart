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
// package org.allbinary.logic.system.security.licensing

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/thirdparty/store/LongArrayIdentifierInterface.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformation.dart';

class StoreAppClientInformation extends AbeClientInformation implements LongArrayIdentifierInterface {
    late List<int> longArrayIdentifier;

    // Java field initializers run after the base constructor
    void initFieldsStoreAppClientInformation() {
    
    }
    

    StoreAppClientInformation(String name, String version, String specialName, String shortName, List<int> longArrayIdentifier) : super(name, version, specialName, shortName) {
        this.initFieldsStoreAppClientInformation();
        
        this.longArrayIdentifier = longArrayIdentifier;
    }
    

    @override
    List<int> getLongArrayIdentifier() {
        return this.longArrayIdentifier;
    }
}

