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
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfo.dart';

class PathFindingNodeCostInfoFactory extends PathFindingNodeCostInfoFactoryBase {
    late List<List<PathFindingNodeCostInfo?>?> pathFindingNodeCostInfoAdjacencyList;

    // Java field initializers run after the base constructor
    void initFieldsPathFindingNodeCostInfoFactory() {
    
    }
    

    PathFindingNodeCostInfoFactory(int max) {
        this.initFieldsPathFindingNodeCostInfoFactory();
        this.pathFindingNodeCostInfoAdjacencyList = List<List<PathFindingNodeCostInfo?>>.generate(max, (_) => List<PathFindingNodeCostInfo?>.filled(max, null));
    }
    

    @override
    void create(covariant BasicGeographicMap geographicMapInterface, covariant GeographicMapCellPosition goingToGeographicMapCellPosition, covariant GeographicMapCellPosition geographicMapCellPosition, int costFromStart, int costToEnd) {
        this.getInstance4(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd);
    }
    

    PathFindingNodeCostInfo getInstance4(GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, int costFromStart, int costToEnd) {
        PathFindingNodeCostInfo pathFindingNodeCostInfo = this.getInstance2(goingToGeographicMapCellPosition, geographicMapCellPosition);
        if (pathFindingNodeCostInfo == null) {
            pathFindingNodeCostInfo = PathFindingNodeCostInfo(costFromStart, costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
            this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()]![goingToGeographicMapCellPosition.getId()] = pathFindingNodeCostInfo;
        } else {
            pathFindingNodeCostInfo.setCostFromStart(costFromStart);
            pathFindingNodeCostInfo.setCostToEnd(costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
        }
        return pathFindingNodeCostInfo;
    }
    

    PathFindingNodeCostInfo getInstance2(GeographicMapCellPosition goingToFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition) {
        return this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()]![goingToFromGeographicMapCellPosition.getId()]!;
    }
    

    @override
    int getTotalCost(covariant BasicGeographicMap geographicMapInterface, covariant GeographicMapCellPosition comingFromGeographicMapCellPosition, covariant GeographicMapCellPosition geographicMapCellPosition) {
        return this.getInstance2(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP;
    }
}

