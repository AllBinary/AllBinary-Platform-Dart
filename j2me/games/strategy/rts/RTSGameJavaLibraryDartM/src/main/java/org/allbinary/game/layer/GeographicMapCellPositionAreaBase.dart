/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GeographicMapCellPositionAreaInterface.dart';

class GeographicMapCellPositionAreaBase implements GeographicMapCellPositionAreaInterface {
    static final GeographicMapCellPositionAreaBase NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = GeographicMapCellPositionAreaBase();
    

    @override
    GeographicMapCellPosition getNextSurroundingGeographicMapCellPosition() {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicArrayList getOccupyingGeographicMapCellPositionList() {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicArrayList getSurroundingGeographicMapCellPositionList() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void update(covariant BasicGeographicMap geographicMapInterface) {
        throw JException('RuntimeException', '');
    }
}

