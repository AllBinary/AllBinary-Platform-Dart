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
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapGraph.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapPathFinder.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorFactoryBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';
import 'package:allbinary/org/allbinary/game/media/graphics/geography/map/racetrack/SimplePathFinderGraphVisitorFactory.dart';

class PathFindingInfoFactory extends BasePathFindingInfoFactory {
    static late PathFindingInfoFactory instance;
    int MAX_DIRECTIONS = 0;
    late PathFindingInfo pathFindingInfo;
    late BasicGeographicMapGraph basicGeographicMapGraph;
    late BasicGeographicMapPathFinder basicGeographicMapPathFinder;
    late PathFinderGraphVisitorFactoryBase pathFinderGraphVisitorFactoryInterface;

    // Java field initializers run after the base constructor
    void initFieldsPathFindingInfoFactory() {
    this.MAX_DIRECTIONS = 4;
    
    
    
    
    }
    

    static PathFindingInfoFactory getInstance() {
        return PathFindingInfoFactory.instance;
    }
    

    static void initMax(int max) {
        PathFindingInfoFactory.instance = PathFindingInfoFactory(SimplePathFinderGraphVisitorFactory(1, 1, Integer.MAX_VALUE), max);
    }
    

    PathFindingInfoFactory(PathFinderGraphVisitorFactoryBase pathFinderGraphVisitorFactoryInterface, int max) {
        this.initFieldsPathFindingInfoFactory();
        final CommonStrings commonStrings = CommonStrings.getInstance();
        PreLogUtil.put("Using Dynamic Path Finding", this, commonStrings.GET_INSTANCE);
        this.basicGeographicMapPathFinder = BasicGeographicMapPathFinder(max);
        this.pathFindingInfo = PathFindingInfo(PathFindingNodeCostInfoFactory(max), BasicArrayListS(1), BasicArrayListS(1));
        this.basicGeographicMapGraph = BasicGeographicMapGraph((this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface() as PathFindingNodeCostInfoFactory));
        this.pathFinderGraphVisitorFactoryInterface = pathFinderGraphVisitorFactoryInterface;
    }
    

    @override
    PathFindingInfo getInstancePathFindingInfo(covariant BasicGeographicMap geographicMapInterface, covariant List<List<int>?> mapArray) {
        final PathFindingInfo pathFindingInfo = PathFindingInfo(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), BasicArrayListS(1), BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init();
        this.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.basicGeographicMapPathFinder.init(geographicMapInterface, this.basicGeographicMapGraph, this.pathFinderGraphVisitorFactoryInterface.getInstance1(geographicMapInterface));
        pathFindingInfo.setPathFinder(this.basicGeographicMapPathFinder);
        return pathFindingInfo;
    }
    

    void init(dynamic geographicMapInterface, dynamic pathFindingInfo, dynamic mapArray) {
        super.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray);
    }
    

    void buildPathFindingNodesForCellPosition(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, List<List<int>?> mapArray, GeographicMapCellPosition cellPosition) {
        final BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        final int cellTypeId = mapArray[cellPosition.getRow()]![cellPosition.getColumn()];
        final GeographicMapCellType geographicMapCellType = GeographicMapCellTypeFactory.getInstance().get(geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId));
        final RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = (geographicMapCellType as RaceTrackGeographicMapCellType);
        final AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        final PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface = pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface();
        final BasicGeographicMapUtil basicGeographicMapUtil = BasicGeographicMapUtil.getInstance();
        int row = 0;
        int column = 0;
        late GeographicMapCellPosition goingToGeographicMapCellPosition;
        int costFromStart = 0;
        int costToEnd = 0;
        for (int index = 0; index < this.MAX_DIRECTIONS; index++) {
            row = basicGeographicMapUtil.getBorderingRow(index, cellPosition);
            column = basicGeographicMapUtil.getBorderingColumn(index, cellPosition);
            if (row < allBinaryTiledLayer.getRows() && column < allBinaryTiledLayer.getColumns() && row >= 0 && column >= 0) {
                goingToGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                costFromStart = raceTrackGeographicMapCellType.getTravelCost();
                costToEnd = costFromStart;
                pathFindingNodeCostInfoFactoryInterface.create(geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd);
            }
        }
    }
    

    void buildPathFindingNodes(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, List<List<int>?> mapArray) {
        final BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        final AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        final int totalColumns = allBinaryTiledLayer.getColumns();
        final int totalRows = allBinaryTiledLayer.getRows();
        for (int column = 0; column < totalColumns; column++) {
            for (int row = 0; row < totalRows; row++) {
                this.buildPathFindingNodesForCellPosition(geographicMapInterface, pathFindingInfo, mapArray, geographicMapCellPositionFactory.getAt(column, row));
            }
        }
    }
}

