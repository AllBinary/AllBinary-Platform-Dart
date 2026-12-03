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
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';

class GeographicMapCellTypeFactory {
    static final GeographicMapCellTypeFactory instance = GeographicMapCellTypeFactory();
    late LogUtil logUtil;
    late List<GeographicMapCellType?> geographicMapCellTypeArray;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellTypeFactory() {
    this.logUtil = LogUtil.getInstance();
    this.geographicMapCellTypeArray = List<GeographicMapCellType?>.filled(512, null);
    }

    GeographicMapCellTypeFactory() {
        this.initFieldsGeographicMapCellTypeFactory();
    }
    

    static GeographicMapCellTypeFactory getInstance() {
        return GeographicMapCellTypeFactory.instance;
    }
    

    GeographicMapCellType get(int type) {
        return this.geographicMapCellTypeArray[type]!;
    }
    

    List<GeographicMapCellType?> getGeographicMapCellTypeArray() {
        return this.geographicMapCellTypeArray;
    }
    

    int getStartType() {
        throw JException('RuntimeException', '');
    }
    

    int getEndType() {
        throw JException('RuntimeException', '');
    }
    

    int getEmptyType() {
        throw JException('RuntimeException', '');
    }
    

    bool isPath(GeographicMapCellType cellType) {
        throw JException('RuntimeException', '');
    }
}

