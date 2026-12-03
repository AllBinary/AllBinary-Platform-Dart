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
// package org.allbinary.media.graphics.geography.map.platform

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';

class BasicPlatormGeographicMapCellType {
    late List<int> types;

    // Java field initializers run after the base constructor
    void initFieldsBasicPlatormGeographicMapCellType() {
    
    }
    

    static BasicPlatormGeographicMapCellType createType(int type) {
        final BasicArrayList types = BasicArrayListS(1);
        types.add(SmallIntegerSingletonFactory.getInstance().getAt(type));
        final BasicPlatormGeographicMapCellType basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType(types);
        return basicPlatormGeographicMapCellType;
    }
    

    BasicPlatormGeographicMapCellType(BasicArrayList types) {
        this.initFieldsBasicPlatormGeographicMapCellType();
        final int size = types.size();
        final List<int> typeArray = List<int>.filled(size, 0);
        late int typeAsInteger;
        int type = 0;
        for (int index = 0; index < size; index++) {
            typeAsInteger = ((types.get(index) as int));
            type = (typeAsInteger).toInt();
            GeographicMapCellType(type, 0);
            typeArray[index] = type;
        }
        this.types = typeArray;
    }
    

    bool isType(GeographicMapCellType type) {
        return this.hasType(type.getType());
    }
    

    bool hasType(int type) {
        final int size = this.types.length;
        for (int index = 0; index < size; index++) {
            if (this.types[index] == type) {
                return true;
            }
        }
        return false;
    }
}

