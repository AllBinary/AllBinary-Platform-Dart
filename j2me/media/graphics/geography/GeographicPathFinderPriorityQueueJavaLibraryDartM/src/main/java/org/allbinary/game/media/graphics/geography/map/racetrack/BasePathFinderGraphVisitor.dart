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
// package org.allbinary.game.media.graphics.geography.map.racetrack

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';

//1.4.2
class BasePathFinderGraphVisitor extends PathFinderGraphVisitorBase {
    late BasicGeographicMap geographicMapInterface;
    int edgeMinimum = 0;
    int minPathWeight = 0;
    int maxPathWeight = 0;

    // Java field initializers run after the base constructor
    void initFieldsBasePathFinderGraphVisitor() {
    
    
    
    
    }
    

    BasePathFinderGraphVisitor(BasicGeographicMap geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight) {
        this.initFieldsBasePathFinderGraphVisitor();
        this.geographicMapInterface = geographicMapInterface;
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
    }
    

    @override
    void visit(dynamic graph, covariant BasicArrayList startPathFindingNodeList, covariant BasicArrayList endPathFindingNodeList) {
    }
    

    @override
    void fixPath(covariant BasicArrayList startPathFindingNodeList, covariant BasicArrayList endPathFindingNodeList, covariant BasicArrayList pathList) {
        late PathFindingNode startPathFindingNode;
        for (int index = (startPathFindingNodeList.size() - 1).toInt(); index >= 0; index--) {
            startPathFindingNode = (startPathFindingNodeList.get(index) as PathFindingNode);
            pathList.remove(startPathFindingNode.geographicMapCellPosition);
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
        }
    }
    

    @override
    bool isValid(dynamic graphPath) {
        return false;
    }
    

    @override
    String getInvalidReason(dynamic graphPath) {
        return StringUtil.getInstance().EMPTY_STRING;
    }
}

