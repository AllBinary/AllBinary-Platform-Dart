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
// package org.allbinary.game.configuration.feature

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';

class InGameFeatureChoiceGroups {
    static InGameFeatureChoiceGroups gameFeatureChoiceGroupsExclusive = InGameFeatureChoiceGroups();
    static InGameFeatureChoiceGroups gameFeatureChoiceGroupsMultiple = InGameFeatureChoiceGroups();
    late ABHashtable hashtable;

    // Java field initializers run after the base constructor
    void initFieldsInGameFeatureChoiceGroups() {
    this.hashtable = StdUtil.getInstance().createHashtable();
    }
    

    InGameFeatureChoiceGroups() {
        this.initFieldsInGameFeatureChoiceGroups();
    }
    

    static InGameFeatureChoiceGroups getExclusiveInstance() {
        return InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive;
    }
    

    static InGameFeatureChoiceGroups getMultipleInstance() {
        return InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple;
    }
    

    ABHashtable get() {
        return this.hashtable;
    }
    

    void add(String name, BasicArrayList list) {
        this.hashtable.put(name, list);
    }
}

