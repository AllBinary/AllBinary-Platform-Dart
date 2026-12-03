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
// package org.allbinary.media.graphics.geography.pathfinding

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBaseInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfo.dart';

abstract interface class PathFindingNodeCostInfoFactoryInterface implements PathFindingNodeCostInfoFactoryBaseInterface {
    

    PathFindingNodeCostInfo getInstance4(GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, int costFromStart, int costToEnd);
    

    PathFindingNodeCostInfo getInstance2(GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition);
    

    @override
    int getTotalCost([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p1, jnone) && identical(p2, jnone) && p0 is GeographicMapCellPosition && p1 is GeographicMapCellPosition) {
            return this.getTotalCost$2(p0, p1);
        }
        if (!identical(p2, jnone) && p1 is GeographicMapCellPosition && p2 is GeographicMapCellPosition) {
            return this.getTotalCost$3(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'getTotalCost');
    }

    dynamic getTotalCost$3(covariant dynamic p0, covariant dynamic p1, covariant dynamic p2);

    int getTotalCost$2(GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition);
}

