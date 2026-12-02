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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast
// package org.allbinary.game.media.graphics.geography.map.racetrack

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/jgrapht/GraphPath.dart';
import 'package:allbinary/org/jgrapht/graph/DefaultWeightedEdge.dart';
import 'package:allbinary/org/jgrapht/graph/SimpleWeightedGraph.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.dart';
import 'package:allbinary/org/allbinary/game/media/graphics/geography/map/racetrack/BasePathFinderGraphVisitor.dart';

class PathFinderGraphHackVisitor extends BasePathFinderGraphVisitor {
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsPathFinderGraphHackVisitor() {
    this.logUtil = LogUtil.getInstance();
    }
    

    PathFinderGraphHackVisitor(BasicGeographicMap geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight) : super(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) {
        this.initFieldsPathFinderGraphHackVisitor();
        
    }
    

    void visit(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList) {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
    }
    

    void fixStart(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList) {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode startPathFindingNode = (startPathFindingNodeList.get(index) as PathFindingNode);
            GeographicMapCellPosition geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
            int column = geographicMapCellPosition.getColumn();
            int row = geographicMapCellPosition.getRow();
            int nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow)) {
                GeographicMapCellPosition geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.removeEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
    }
    

    void fixEnd(SimpleWeightedGraph graph, BasicArrayList endPathFindingNodeList) {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        for (int index = endPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode endPathFindingNode = (endPathFindingNodeList.get(index) as PathFindingNode);
            GeographicMapCellPosition geographicMapCellPosition = endPathFindingNode.geographicMapCellPosition;
            graph.addVertex(geographicMapCellPosition);
            int column = geographicMapCellPosition.getColumn();
            int row = geographicMapCellPosition.getRow();
            int nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow)) {
                GeographicMapCellPosition geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.addEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
    }
    

    void fixOverPassEdges(SimpleWeightedGraph graph) {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        RaceTrackGeographicMap raceTrackGeographicMap = (this.geographicMapInterface as RaceTrackGeographicMap);
        List<CellPosition?> CellPositionArray = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray();
        for (int index = CellPositionArray.length - 1; index >= 0; index--) {
            CellPosition overPassGeographicMapCellPosition = CellPositionArray[index]!;
            this.logUtil.putF("Fixing Over Pass: " + jstr(overPassGeographicMapCellPosition.getColumn()) + ", " + jstr(overPassGeographicMapCellPosition.getRow()), this, "fixOverPassEdges");
            GeographicMapCellPosition underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            GeographicMapCellPosition rightUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() + 1, overPassGeographicMapCellPosition.getRow());
            GeographicMapCellPosition leftUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() - 1, overPassGeographicMapCellPosition.getRow());
            graph.removeEdge(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.removeEdge(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
            graph.addVertex(overPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
        }
    }
    

    void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList) {
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode endPathFindingNode = (endPathFindingNodeList.get(index) as PathFindingNode);
            PathFindingNode startPathFindingNode = (startPathFindingNodeList.get(index) as PathFindingNode);
            if (BasicGeographicMapUtil.getInstance().isSameCellPosition(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)) {
                if (pathList.remove(endPathFindingNode.geographicMapCellPosition)) {
                    pathList.remove(startPathFindingNode.geographicMapCellPosition);
                    pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
                }
            }
        }
        this.removeOverPassEdges(pathList);
    }
    

    void removeOverPassEdges(BasicArrayList pathList) {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        RaceTrackGeographicMap raceTrackGeographicMap = (this.geographicMapInterface as RaceTrackGeographicMap);
        List<CellPosition?> CellPositionArray = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray();
        for (int index = CellPositionArray.length - 1; index >= 0; index--) {
            CellPosition overPassGeographicMapCellPosition = CellPositionArray[index]!;
            GeographicMapCellPosition underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            int indexOf = pathList.indexOf(overPassGeographicMapCellPosition);
            if (indexOf != -1) {
                pathList.set(indexOf, underPassGeographicMapCellPosition);
            }
        }
    }
    

    bool isValid(GraphPath graphPath) {
        if (graphPath.getEdgeList().size() > this.edgeMinimum && graphPath.getWeight() < this.maxPathWeight && graphPath.getWeight() > this.minPathWeight) {
            return true;
        } else {
            return false;
        }
    }
}

