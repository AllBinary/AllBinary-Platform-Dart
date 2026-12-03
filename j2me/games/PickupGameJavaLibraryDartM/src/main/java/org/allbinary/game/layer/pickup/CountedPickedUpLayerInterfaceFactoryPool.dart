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
// package org.allbinary.game.layer.pickup

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';

class CountedPickedUpLayerInterfaceFactoryPool {
    static CountedPickedUpLayerInterfaceFactoryPool SINGLETON = CountedPickedUpLayerInterfaceFactoryPool();
    late BasicArrayList list;

    // Java field initializers run after the base constructor
    void initFieldsCountedPickedUpLayerInterfaceFactoryPool() {
    
    }
    

    CountedPickedUpLayerInterfaceFactoryPool() {
        this.initFieldsCountedPickedUpLayerInterfaceFactoryPool();
        this.list = BasicArrayListD();
    }
    

    BasicArrayList getList() {
        return this.list;
    }
    

    static CountedPickedUpLayerInterfaceFactoryPool getInstance() {
        return CountedPickedUpLayerInterfaceFactoryPool.SINGLETON;
    }
    

    static void init() {
        CountedPickedUpLayerInterfaceFactoryPool.SINGLETON = CountedPickedUpLayerInterfaceFactoryPool();
    }
}

