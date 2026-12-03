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
// package org.allbinary.media.graphics.geography.map.event

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/graphics/CellPositionFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';

class GeographicMapCellPositionEvent extends AllBinaryEventObject {
    late CellPosition geographicMapCellPosition;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellPositionEvent() {
    this.geographicMapCellPosition = CellPositionFactory.getInstance().NONE;
    }
    

    GeographicMapCellPositionEvent(dynamic anyType, CellPosition geographicMapCellPosition) : super(anyType) {
        this.initFieldsGeographicMapCellPositionEvent();
        
        this.geographicMapCellPosition = geographicMapCellPosition;
    }
    

    void init(dynamic anyType) {
        this.setSource(anyType);
    }
    

    void setGeographicMapCellPosition(GeographicMapCellPosition geographicMapCellPosition) {
        this.geographicMapCellPosition = geographicMapCellPosition;
    }
    

    GeographicMapCellPosition getGeographicMapCellPosition() {
        return (this.geographicMapCellPosition as GeographicMapCellPosition);
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("CellPositionEvent: ");
        stringBuffer.append("\nGeographicMapCellPosition: ");
        stringBuffer.append(StringUtil.getInstance().toString1(this.getGeographicMapCellPosition()));
        return stringBuffer.toString();
    }
}

