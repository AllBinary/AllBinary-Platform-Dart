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
// package org.allbinary.logic.util.cache

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/util/cache/AbstractArrayListPool.dart';
import 'package:allbinary/org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/logic/util/cache/CacheableInterface.dart';

class BasicArrayListResetablePool extends AbstractArrayListPool {
    

    BasicArrayListResetablePool(CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface) : super(cacheableInterfaceFactoryInterface) {
        
    }
    

    @override
    void clear() {
    }
    

    @override
    CacheableInterface remove(dynamic key) {
        int size = this.buffers.size();
        if (size > 0) {
            return (this.buffers.removeAt(size - 1) as CacheableInterface);
        } else {
            return this.cacheableInterfaceFactoryInterface.getInstance1(key);
        }
    }
}

