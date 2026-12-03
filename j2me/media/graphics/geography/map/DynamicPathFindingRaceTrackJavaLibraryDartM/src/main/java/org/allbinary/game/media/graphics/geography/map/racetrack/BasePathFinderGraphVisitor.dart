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
import 'package:allbinary/org/jgrapht/GraphPath.dart';
import 'package:allbinary/org/jgrapht/graph/SimpleWeightedGraph.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';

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
    void visit([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p2, jnone) && p0 is SimpleWeightedGraph && p1 is BasicArrayList && p2 is BasicArrayList) {
            this.visit$3$SimpleWeightedGraph_BasicArrayList_BasicArrayList(p0, p1, p2);
            return;
        }
        if (!identical(p2, jnone) && p1 is BasicArrayList && p2 is BasicArrayList) {
            this.visit$3$O_BasicArrayList_BasicArrayList(p0, p1, p2);
            return;
        }
        throw JException('NoSuchMethodError', 'visit');
    }

    dynamic visit$3$O_BasicArrayList_BasicArrayList(covariant dynamic p0, covariant dynamic p1, covariant dynamic p2) {
        return super.visit(p0, p1, p2);
    }

    void visit$3$SimpleWeightedGraph_BasicArrayList_BasicArrayList(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList) {
    }
    

    void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList) {
        for (int index = (startPathFindingNodeList.size() - 1).toInt(); index >= 0; index--) {
            PathFindingNode startPathFindingNode = (startPathFindingNodeList.get(index) as PathFindingNode);
            pathList.remove(startPathFindingNode.geographicMapCellPosition);
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
        }
    }
    

    @override
    bool isValid([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is GraphPath) {
            return this.isValid$1$GraphPath(p0);
        }
        if (!identical(p0, jnone)) {
            return this.isValid$1$O(p0);
        }
        throw JException('NoSuchMethodError', 'isValid');
    }

    dynamic isValid$1$O(covariant dynamic p0) {
        return super.isValid(p0);
    }

    bool isValid$1$GraphPath(GraphPath graphPath) {
        if (graphPath.getEdgeList().size() > this.edgeMinimum && graphPath.getWeight() < this.maxPathWeight && graphPath.getWeight() > this.minPathWeight) {
            return true;
        } else {
            return false;
        }
    }
    

    @override
    String getInvalidReason([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is GraphPath) {
            return this.getInvalidReason$1$GraphPath(p0);
        }
        if (!identical(p0, jnone)) {
            return this.getInvalidReason$1$O(p0);
        }
        throw JException('NoSuchMethodError', 'getInvalidReason');
    }

    dynamic getInvalidReason$1$O(covariant dynamic p0) {
        return super.getInvalidReason(p0);
    }

    String getInvalidReason$1$GraphPath(GraphPath graphPath) {
        final StringMaker stringBuffer = StringMaker();
        if (graphPath.getEdgeList().size() < this.edgeMinimum) {
            stringBuffer.append("Ignoring Small: " + jstr(graphPath.getEdgeList().size()));
        }
        if (graphPath.getWeight() <= this.minPathWeight) {
            stringBuffer.append(" Low Weighted Path: " + jstr(graphPath.getWeight()));
        }
        if (graphPath.getWeight() >= this.maxPathWeight) {
            stringBuffer.append(" To High Weighted Path: " + jstr(graphPath.getWeight()));
        }
        return stringBuffer.toString();
    }
}

