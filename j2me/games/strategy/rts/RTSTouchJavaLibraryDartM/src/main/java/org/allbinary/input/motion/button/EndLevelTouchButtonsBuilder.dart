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
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonsListBuilder.dart';
import 'package:allbinary/org/allbinary/input/motion/button/BasicTouchButtonsBuilder.dart';
import 'package:allbinary/org/allbinary/input/motion/button/BuildingScrollTouchButtonsBuilder.dart';
import 'package:allbinary/org/allbinary/input/motion/button/UpgradeDowngradeTouchButtonsBuilder.dart';

class EndLevelTouchButtonsBuilder extends TouchButtonsListBuilder {
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsEndLevelTouchButtonsBuilder() {
    this.logUtil = LogUtil.getInstance();
    }

    EndLevelTouchButtonsBuilder() {
        this.initFieldsEndLevelTouchButtonsBuilder();
    }
    

    @override
    BasicArrayList getList() {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final BasicArrayList list = BasicArrayListD();
            list.addAllList(BasicTouchButtonsBuilder().getList());
            list.addAllList(BuildingScrollTouchButtonsBuilder().getList());
            list.addAllList(UpgradeDowngradeTouchButtonsBuilder().getList());
            this.addList(list);
            return list;
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
            }
        }
    }
}

