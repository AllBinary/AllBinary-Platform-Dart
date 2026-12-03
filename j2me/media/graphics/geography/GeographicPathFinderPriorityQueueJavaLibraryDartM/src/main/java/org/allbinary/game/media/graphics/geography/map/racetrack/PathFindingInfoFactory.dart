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
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFinder.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';

//1.4.2
class PathFindingInfoFactory extends BasePathFindingInfoFactory {
    static final PathFindingInfoFactory instance = PathFindingInfoFactory();
    static int MAX = 32768;
    late PathFindingInfo pathFindingInfo;
    late PathFinder pathFinder;

    // Java field initializers run after the base constructor
    void initFieldsPathFindingInfoFactory() {
    
    
    }
    

    static PathFindingInfoFactory getInstance() {
        return PathFindingInfoFactory.instance;
    }
    

    static void initMax(int max) {
        PathFindingInfoFactory.MAX = max;
    }
    

    PathFindingInfoFactory() {
        this.initFieldsPathFindingInfoFactory();
        this.pathFindingInfo = PathFindingInfo(PathFindingNodeCostInfoFactory(PathFindingInfoFactory.MAX), BasicArrayListS(1), BasicArrayListS(1));
        this.pathFinder = PathFinder();
    }
    

    @override
    PathFindingInfo getInstancePathFindingInfo(covariant BasicGeographicMap geographicMapInterface, covariant List<List<int>?> mapArray) {
        final PathFindingInfo pathFindingInfo = PathFindingInfo(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), BasicArrayListS(1), BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init();
        this.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.pathFinder.init(geographicMapInterface);
        pathFindingInfo.setPathFinder(this.pathFinder);
        return pathFindingInfo;
    }
    

    @override
    void init(dynamic geographicMapInterface, dynamic pathFindingInfo, dynamic mapArray) {
        super.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray);
    }
    

    void buildPathFindingNodesForCellPosition(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, List<List<int>?> mapArray, GeographicMapCellPosition cellPosition) {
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

