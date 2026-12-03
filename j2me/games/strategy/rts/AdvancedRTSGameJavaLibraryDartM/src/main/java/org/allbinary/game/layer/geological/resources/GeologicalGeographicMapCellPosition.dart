/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/game/layer/geological/resources/GeologicalResource.dart';

class GeologicalGeographicMapCellPosition extends GeographicMapCellPosition {
    late GeologicalResource geologicalResource;

    // Java field initializers run after the base constructor
    void initFieldsGeologicalGeographicMapCellPosition() {
    
    }
    

    GeologicalGeographicMapCellPosition(int column, int row, int columns, int rows, int width, int height, GeologicalResource geologicalResource) : super(column, row, columns, rows, width, height) {
        this.initFieldsGeologicalGeographicMapCellPosition();
        
        this.geologicalResource = geologicalResource;
    }
    

    GeologicalResource getGeologicalResource() {
        return this.geologicalResource;
    }
}

