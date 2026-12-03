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
import 'package:allbinary/org/allbinary/graphics/CellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEvent.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.dart';

class GeographicMapCellPositionEventUtil {
    late GeographicMapCellPositionEvent geographicMapCellPositionEvent;
    late GeographicMapCellPositionEventHandler geographicMapCellPositionEventHandler;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellPositionEventUtil() {
    
    this.geographicMapCellPositionEventHandler = GeographicMapCellPositionEventHandler.getInstance();
    }
    

    GeographicMapCellPositionEventUtil(dynamic anyType) {
        this.initFieldsGeographicMapCellPositionEventUtil();
        this.geographicMapCellPositionEvent = GeographicMapCellPositionEvent(anyType, CellPositionFactory.getInstance().NONE);
    }
    

    void update(GeographicMapCellPositionTracking geographicMapCellPositionTracking) {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler.fireEvent(this.geographicMapCellPositionEvent);
    }
    

    void remove(GeographicMapCellPositionTracking geographicMapCellPositionTracking) {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler.fireRemoveEvent(this.geographicMapCellPositionEvent);
    }
}

