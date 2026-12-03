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
// package org.allbinary.media.graphics.geography.map.topview

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';

class BasicTopViewGeographicMapCellType {
    late LogUtil logUtil;
    late String name;
    int cost = 0;
    late List<int> types;

    // Java field initializers run after the base constructor
    void initFieldsBasicTopViewGeographicMapCellType() {
    this.logUtil = LogUtil.getInstance();
    
    
    
    }
    

    static BasicTopViewGeographicMapCellType createType(String name, int type, int cost) {
        final BasicArrayList types = BasicArrayListS(1);
        types.add(type);
        return BasicTopViewGeographicMapCellType(name, types, cost);
    }
    

    BasicTopViewGeographicMapCellType(String name, BasicArrayList types, int cost) {
        this.initFieldsBasicTopViewGeographicMapCellType();
        final int size = types.size();
        final List<int> typeArray = List<int>.filled(size, 0);
        late int typeAsInteger;
        int type = 0;
        for (int index = 0; index < size; index++) {
            typeAsInteger = ((types.get(index) as int));
            type = (typeAsInteger).toInt();
            if (GeographicMapCellTypeFactory.getInstance().getGeographicMapCellTypeArray()[type] == null) {
                RaceTrackGeographicMapCellType(name, type, cost, 0);
            } else {
            }
            typeArray[index] = type;
        }
        this.name = name;
        this.cost = cost;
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
    

    List<int> getTypes() {
        return this.types;
    }
    

    @override
    String toString() {
        final StringMaker stringMaker = StringMaker();
        final int size = this.types.length;
        for (int index = 0; index < size; index++) {
            stringMaker.appendint(this.types[index]).append(CommonSeps.getInstance().COMMA);
        }
        return stringMaker.toString();
    }
}

