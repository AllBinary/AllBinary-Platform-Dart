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
// package org.allbinary.media.graphics.geography.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';

class GeographicMapCellType {
    static final List<GeographicMapCellType?> NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = List<GeographicMapCellType?>.filled(0, null);
    static final GeographicMapCellType NULL_GEOGRAPHIC_MAP_CELL_TYPE = GeographicMapCellType(Integer.MIN_VALUE, 0);
    late LogUtil logUtil;
    int type = 0;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellType() {
    this.logUtil = LogUtil.getInstance();
    
    }
    

    GeographicMapCellType(int type, int reset) {
        this.initFieldsGeographicMapCellType();
        this.type = type;
        if (type != Integer.MIN_VALUE) {
            final GeographicMapCellTypeFactory geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
            final List<GeographicMapCellType?> geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray();
            if (geographicMapCellTypeArray[type] == null || reset == 1) {
                geographicMapCellTypeArray[type] = this;
            } else {
                if (reset != -1) {
                    throw JException('RuntimeException', '');
                }
            }
        }
    }
    

    int getType() {
        return this.type;
    }
    

    @override
    String toString() {
        return SmallIntegerSingletonFactory.getInstance().getAt(this.type).toString();
    }
}

