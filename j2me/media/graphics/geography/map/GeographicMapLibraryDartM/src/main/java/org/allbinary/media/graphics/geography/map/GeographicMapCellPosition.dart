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
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';

class GeographicMapCellPosition extends CellPosition {
    late GPoint point;
    late GPoint midPoint;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellPosition() {
    
    
    }
    

    GeographicMapCellPosition(int column, int row, int columns, int rows, int width, int height) : super(column, row, columns, rows) {
        this.initFieldsGeographicMapCellPosition();
        
        int x = (this.getColumn() * width).toInt();
        int y = (this.getRow() * height).toInt();
        final PointFactory pointFactory = PointFactory.getInstance();
        this.point = pointFactory.createXY(x, y);
        this.midPoint = pointFactory.createXY(x + (width >> 1), y + (height >> 1));
    }
    

    GPoint getPoint() {
        return this.point;
    }
    

    GPoint getMidPoint() {
        return this.midPoint;
    }
    

    void setMidPoint(GPoint midPoint) {
        this.midPoint = midPoint;
    }
}

