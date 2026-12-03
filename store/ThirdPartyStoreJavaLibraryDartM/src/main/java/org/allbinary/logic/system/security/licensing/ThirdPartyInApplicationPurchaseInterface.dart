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
import 'package:allbinary/org/allbinary/logic/system/security/licensing/LockableFeature.dart';

abstract interface class ThirdPartyInApplicationPurchaseInterface {
    

    bool isPurchased(LockableFeature lockableFeature);
    

    void onCreate(dynamic anyType, dynamic stateObject);
    

    void onDestroy();
    

    void onStart();
    

    void onActivityResult(int requestCode, int resultCode, dynamic dataObject);
    

    void onSaveInstanceState(dynamic anyType);
    

    void onStop();
    

    void requestPurchase(LockableFeature lockableFeature);
    

    void requestReceipts();
    

    void add(LockableFeature lockableFeature);
    

    String getUserName();
    

    bool isEnabled();
}

