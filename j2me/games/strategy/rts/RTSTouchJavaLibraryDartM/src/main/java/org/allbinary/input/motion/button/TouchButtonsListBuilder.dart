/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.input.motion.button

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/input/motion/button/BaseTouchInput.dart';

class TouchButtonsListBuilder extends BaseTouchInput {
    late BasicArrayList baseTouchInputList;

    // Java field initializers run after the base constructor
    void initFieldsTouchButtonsListBuilder() {
    this.baseTouchInputList = BasicArrayListD();
    }

    TouchButtonsListBuilder() {
        this.initFieldsTouchButtonsListBuilder();
    }
    

    void addList(BasicArrayList list) {
        final int size = this.baseTouchInputList.size();
        late BaseTouchInput baseTouchInput;
        for (int index = 0; index < size; index++) {
            baseTouchInput = (this.baseTouchInputList.get(index) as BaseTouchInput);
            list.addAllList(baseTouchInput.getList());
        }
    }
    

    void add(dynamic baseTouchInput) {
        this.baseTouchInputList.add(baseTouchInput);
    }
}

