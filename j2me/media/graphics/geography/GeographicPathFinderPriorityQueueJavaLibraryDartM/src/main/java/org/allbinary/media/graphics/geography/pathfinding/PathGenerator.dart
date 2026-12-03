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
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathGeneratorInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/GeographicPathFinderBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/MultipassState.dart';

class PathGenerator implements PathGeneratorInterface {
    static final PathGenerator SINGLETON = PathGenerator();
    

    static PathGenerator getInstance() {
        return PathGenerator.SINGLETON;
    }
    

    PathGenerator() {
    }
    

    void init(dynamic geographicMapInterface, int totalPaths) {
    }
    

    BasicArrayList getInstanceNoCache(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int totalPaths) {
        final BasicArrayList geographicMapCellPositionBasicArrayList = this.create(geographicMapInterface, pathFindingInfo, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }
    

    @override
    BasicArrayList createList(covariant BasicGeographicMap geographicMapInterface, covariant GeographicMapCellHistory geographicMapCellHistory, covariant PathFindingInfo pathFindingInfo, int totalPaths) {
        throw JException('RuntimeException', '');
    }
    

    BasicArrayList create(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int totalPaths) {
        final BasicArrayList startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        final BasicArrayList endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        final GeographicPathFinderBase geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        final BasicArrayList geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }
    

    BasicArrayList createN(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int totalPaths, MultipassState multipassState) {
        final BasicArrayList startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        final BasicArrayList endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        final GeographicPathFinderBase geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        final BasicArrayList geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState);
        return geographicMapCellPositionBasicArrayList;
    }
    

    bool isValid(BasicArrayList pathList, GeographicMapCellHistory geographicMapCellHistory) {
        throw JException('RuntimeException', '');
    }
}

