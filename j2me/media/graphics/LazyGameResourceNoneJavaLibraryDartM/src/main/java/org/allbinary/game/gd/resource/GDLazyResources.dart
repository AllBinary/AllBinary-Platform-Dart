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
// package org.allbinary.game.gd.resource

import 'package:allbinary/allbinary_java.dart';

class GDLazyResources {
    static final GDLazyResources instance = GDLazyResources();
    late List<int> imageResourceWidthArray;
    late List<int> imageResourceHeightArray;
    late List<String?> requiredResourcesBeforeLoadingArray;

    // Java field initializers run after the base constructor
    void initFieldsGDLazyResources() {
    this.imageResourceWidthArray = <int>[];
    this.imageResourceHeightArray = <int>[];
    this.requiredResourcesBeforeLoadingArray = <String?>[];
    }

    GDLazyResources() {
        this.initFieldsGDLazyResources();
    }
    

    static GDLazyResources getInstance() {
        return GDLazyResources.instance;
    }
}

