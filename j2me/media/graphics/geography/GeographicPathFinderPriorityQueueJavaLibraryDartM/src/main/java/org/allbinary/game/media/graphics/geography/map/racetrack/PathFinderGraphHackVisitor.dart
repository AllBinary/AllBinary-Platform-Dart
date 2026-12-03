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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/game/media/graphics/geography/map/racetrack/BasePathFinderGraphVisitor.dart';

//1.4.2
class PathFinderGraphHackVisitor extends BasePathFinderGraphVisitor {
    

    PathFinderGraphHackVisitor(BasicGeographicMap geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight) : super(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) {
        
    }
    

    @override
    void visit(dynamic graph, covariant BasicArrayList startPathFindingNodeList, covariant BasicArrayList endPathFindingNodeList) {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
    }
    

    void fixStart(dynamic graph, BasicArrayList startPathFindingNodeList) {
    }
    

    void fixEnd(dynamic graph, BasicArrayList endPathFindingNodeList) {
    }
    

    void fixOverPassEdges(dynamic graph) {
    }
    

    @override
    void fixPath(covariant BasicArrayList startPathFindingNodeList, covariant BasicArrayList endPathFindingNodeList, covariant BasicArrayList pathList) {
    }
    

    void removeOverPassEdges(BasicArrayList pathList) {
    }
    

    @override
    bool isValid(dynamic graphPath) {
        return false;
    }
}

