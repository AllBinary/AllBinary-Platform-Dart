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
// package org.allbinary.media.graphics.geography.pathfinding

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/math/MathUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/util/ABHashSet.dart';
import 'package:allbinary/org/allbinary/util/ABPriorityQueue.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/GeographicPathFinderBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCost.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/MultipassState.dart';

class PathFinder extends GeographicPathFinderBase {
    late LogUtil logUtil;
    late BasicArrayListUtil basicArrayListUtil;
    late MathUtil mathUtil;
    late ABPriorityQueue openPriorityQueue;
    late ABHashSet closedSet;
    late Object geographicMapInterface;
    late List<List<PathFindingNodeCost?>?> costArray;

    // Java field initializers run after the base constructor
    void initFieldsPathFinder() {
    this.logUtil = LogUtil.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    this.mathUtil = MathUtil.getInstance();
    this.openPriorityQueue = ABPriorityQueue();
    this.closedSet = ABHashSet();
    this.geographicMapInterface = NullUtil.getInstance().NULL_OBJECT;
    this.costArray = PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;
    }

    PathFinder() {
        this.initFieldsPathFinder();
    }
    

    void init(BasicGeographicMap geographicMapInterface) {
        this.geographicMapInterface = geographicMapInterface;
        final AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.costArray = List<List<PathFindingNodeCost?>>.generate(tiledLayer.getColumns(), (_) => List<PathFindingNodeCost?>.filled(tiledLayer.getRows(), null));
        final BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        late PathFindingNodeCost node;
        final int sizeX = this.costArray.length;
        final int sizeY = this.costArray[0]!.length;
        for (int column = 0; column < sizeX; column++) {
            for (int row = 0; row < sizeY; row++) {
                final GeographicMapCellType geographicMapCellType = geographicMapInterface.getCellTypeAt(basicGeographicMapCellPositionFactory.getAt(column, row));
                final RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = (geographicMapCellType as RaceTrackGeographicMapCellType);
                node = PathFindingNodeCost(NullUtil.getInstance().NULL_OBJECT, basicGeographicMapCellPositionFactory.getAt(column, row), PathFindingNodeCostInfo(raceTrackGeographicMapCellType.getTravelCost(), -1));
                this.costArray[column]![row] = node;
            }
        }
    }
    

    @override
    BasicArrayList searchTotalPath(covariant BasicArrayList startPathFindingNodeList, covariant BasicArrayList endPathFindingNodeList, int totalPaths) {
        try {
            return this.search((startPathFindingNodeList.get(0) as PathFindingNode), (endPathFindingNodeList.get(0) as PathFindingNode));
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "search", e);
            return this.basicArrayListUtil.getImmutableInstance();
            }
        }
    }
    

    @override
    BasicArrayList searchTotalPathN(covariant BasicArrayList startPathFindingNodeList, covariant BasicArrayList endPathFindingNodeList, int totalPaths, covariant MultipassState multipassState) {
        if (multipassState.step == 0) {
            multipassState.step++;
        } else if (multipassState.step == 1) {
            this.searchStart((startPathFindingNodeList.get(0) as PathFindingNode), (endPathFindingNodeList.get(0) as PathFindingNode), multipassState);
        } else if (multipassState.step == 2) {
            return this.searchN((startPathFindingNodeList.get(0) as PathFindingNode), (endPathFindingNodeList.get(0) as PathFindingNode), multipassState);
        }
        return this.basicArrayListUtil.getImmutableInstance();
    }
    

    BasicArrayList search(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode) {
        final BasicArrayList list = this.findPath(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition);
        final BasicArrayList pathList = BasicArrayListD();
        pathList.add(list);
        return pathList;
    }
    

    void searchStart(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode, MultipassState multipassState) {
        this.findPathStart(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
    }
    

    BasicArrayList searchN(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode, MultipassState multipassState) {
        final BasicArrayList list = this.findPathEnd(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
        if (list == null) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        final BasicArrayList pathList = BasicArrayListD();
        pathList.add(list);
        multipassState.iteration = 0;
        multipassState.step = 0;
        return pathList;
    }
    

    BasicArrayList findPath(GeographicMapCellPosition start, GeographicMapCellPosition target) {
        this.openPriorityQueue.clear();
        this.closedSet.clear();
        int discoveryCalculation = 0;
        late PathFindingNodeCost node;
        final int targetColumn = target.getColumn();
        final int targetRow = target.getRow();
        final int sizeX = this.costArray.length;
        final int sizeY = this.costArray[0]!.length;
        for (int column = 0; column < sizeX; column++) {
            for (int row = 0; row < sizeY; row++) {
                discoveryCalculation = ((this.mathUtil.abs(column - targetColumn) + this.mathUtil.abs(row - targetRow)).toInt()) as int;
                node = this.costArray[column]![row]!;
                node.pathFindingNodeCostInfoP.totalCostP = 0;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        final PathFindingNodeCost startNode = this.costArray[start.getColumn()]![start.getRow()]!;
        this.openPriorityQueue.add(startNode);
        final BasicGeographicMap geographicMapInterface = (this.geographicMapInterface as BasicGeographicMap);
        final BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        final AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        final PathFindingNodeCost targetNode = this.costArray[target.getColumn()]![target.getRow()]!;
        late PathFindingNodeCost current;
        do {
            current = this.openPriorityQueue.poll();
            this.closedSet.add(current);
            if (current.equals(targetNode)) {
                return this.extractPath(start, current);
            }
            late PathFindingNodeCost neighbor;
            late PathFindingNodeCostInfo neighborInfo;
            int calculatedCost = 0;
            for (int column = (current.geographicMapCellPosition.getColumn() - 1).toInt(); column < current.geographicMapCellPosition.getColumn() + 2; column++) {
                for (int row = (current.geographicMapCellPosition.getRow() - 1).toInt(); row < current.geographicMapCellPosition.getRow() + 2; row++) {
                    if (column > 0 && row > 0 && column < allBinaryTiledLayer.getColumns() && row < allBinaryTiledLayer.getRows() && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row))) {
                        neighbor = this.costArray[column]![row]!;
                        if (this.closedSet.contains(neighbor)) {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = ((neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP).toInt()) as int;
                        if (calculatedCost < neighborInfo.totalCostP || !this.openPriorityQueue.contains(neighbor)) {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!this.openPriorityQueue.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue.add(neighbor);
                                }
                            }
                        }
                    }
                }
            }
        } while (!this.openPriorityQueue.isEmpty());
        throw JException('RuntimeException', '');
    }
    

    void findPathStart(GeographicMapCellPosition start, GeographicMapCellPosition target, MultipassState multipassState) {
        this.openPriorityQueue.clear();
        this.closedSet.clear();
        int discoveryCalculation = 0;
        late PathFindingNodeCost node;
        final int targetColumn = target.getColumn();
        final int targetRow = target.getRow();
        final int sizeX = this.costArray.length;
        final int sizeY = this.costArray[0]!.length;
        for (int column = 0; column < sizeX; column++) {
            for (int row = 0; row < sizeY; row++) {
                discoveryCalculation = ((this.mathUtil.abs(column - targetColumn) + this.mathUtil.abs(row - targetRow)).toInt()) as int;
                node = this.costArray[column]![row]!;
                node.pathFindingNodeCostInfoP.totalCostP = 0;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        final PathFindingNodeCost startNode = this.costArray[start.getColumn()]![start.getRow()]!;
        this.openPriorityQueue.add(startNode);
        multipassState.step++;
    }
    

    BasicArrayList findPathEnd(GeographicMapCellPosition start, GeographicMapCellPosition target, MultipassState multipassState) {
        final BasicGeographicMap geographicMapInterface = (this.geographicMapInterface as BasicGeographicMap);
        final BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        final AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        final PathFindingNodeCost targetNode = this.costArray[target.getColumn()]![target.getRow()]!;
        late PathFindingNodeCost current;
        int total = 0;
        do {
            current = this.openPriorityQueue.poll();
            this.closedSet.add(current);
            if (current.equals(targetNode)) {
                return this.extractPath(start, current);
            }
            late PathFindingNodeCost neighbor;
            late PathFindingNodeCostInfo neighborInfo;
            int calculatedCost = 0;
            for (int column = (current.geographicMapCellPosition.getColumn() - 1).toInt(); column < current.geographicMapCellPosition.getColumn() + 2; column++) {
                for (int row = (current.geographicMapCellPosition.getRow() - 1).toInt(); row < current.geographicMapCellPosition.getRow() + 2; row++) {
                    if (column > 0 && row > 0 && column < allBinaryTiledLayer.getColumns() && row < allBinaryTiledLayer.getRows() && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row))) {
                        neighbor = this.costArray[column]![row]!;
                        if (this.closedSet.contains(neighbor)) {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = ((neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP).toInt()) as int;
                        if (calculatedCost < neighborInfo.totalCostP || !this.openPriorityQueue.contains(neighbor)) {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!this.openPriorityQueue.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue.add(neighbor);
                                }
                            }
                        }
                    }
                }
            }
            total++;
            if (total > 10) {
                return this.basicArrayListUtil.getImmutableInstance();
            }
        } while (!this.openPriorityQueue.isEmpty());
        throw JException('RuntimeException', '');
    }
    

    BasicArrayList extractPath(GeographicMapCellPosition start, PathFindingNodeCost current) {
        final BasicArrayList path = BasicArrayListD();
        while (current.parent != NullUtil.getInstance().NULL_OBJECT) {
            path.add(current.geographicMapCellPosition);
            current = (current.parent as PathFindingNodeCost);
        }
        path.add(start);
        this.basicArrayListUtil.reverse(path);
        return path;
    }
}

