/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBaseInterface.dart';

class PathFindingNodeCostInfoFactoryBase implements PathFindingNodeCostInfoFactoryBaseInterface {
    static final PathFindingNodeCostInfoFactoryBase NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = PathFindingNodeCostInfoFactoryBase();
    

    @override
    void create(covariant BasicGeographicMap geographicMapInterface, covariant GeographicMapCellPosition comingFromGeographicMapCellPosition, covariant GeographicMapCellPosition geographicMapCellPosition, int costFromStart, int costToEnd) {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getTotalCost(covariant BasicGeographicMap geographicMapInterface, covariant GeographicMapCellPosition comingFromGeographicMapCellPosition, covariant GeographicMapCellPosition geographicMapCellPosition) {
        throw JException('RuntimeException', '');
    }
}

