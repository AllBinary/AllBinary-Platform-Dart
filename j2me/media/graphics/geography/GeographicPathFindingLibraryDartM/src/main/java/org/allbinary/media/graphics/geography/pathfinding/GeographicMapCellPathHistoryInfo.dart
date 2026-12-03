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
// package org.allbinary.media.graphics.geography.pathfinding

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';

class GeographicMapCellPathHistoryInfo {
    late GeographicMapCellPosition previousGeographicMapCellPosition;
    late GeographicMapCellPosition previousOnPathGeographicMapCellPosition;
    late GeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition;
    late GeographicMapCellPosition nextOnPathGeographicMapCellPosition;
    late GeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellPathHistoryInfo() {
    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.previousOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.nextUnvisitedOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.nextOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.nextChosenOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }

    GeographicMapCellPathHistoryInfo() {
        this.initFieldsGeographicMapCellPathHistoryInfo();
    }
    

    GeographicMapCellPosition getPreviousGeographicMapCellPosition() {
        return this.previousGeographicMapCellPosition;
    }
    

    void setPreviousGeographicMapCellPosition(GeographicMapCellPosition previousGeographicMapCellPosition) {
        this.previousGeographicMapCellPosition = previousGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getPreviousOnPathGeographicMapCellPosition() {
        return this.previousOnPathGeographicMapCellPosition;
    }
    

    void setPreviousOnPathGeographicMapCellPosition(GeographicMapCellPosition previousOnPathGeographicMapCellPosition) {
        this.previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getNextUnvisitedOnPathGeographicMapCellPosition() {
        return this.nextUnvisitedOnPathGeographicMapCellPosition;
    }
    

    void setNextUnvisitedOnPathGeographicMapCellPosition(GeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition) {
        this.nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getNextOnPathGeographicMapCellPosition() {
        return this.nextOnPathGeographicMapCellPosition;
    }
    

    void setNextOnPathGeographicMapCellPosition(GeographicMapCellPosition nextOnPathGeographicMapCellPosition) {
        this.nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getNextChosenOnPathGeographicMapCellPosition() {
        return this.nextChosenOnPathGeographicMapCellPosition;
    }
    

    void setNextChosenOnPathGeographicMapCellPosition(GeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition) {
        this.nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition;
    }
}

