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
// package org.allbinary.media.graphics.geography.map.racetrack

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.dart';

class RaceTrackStartPointUtil {
    

    static GPoint get(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int index) {
        final BasicArrayList list = pathFindingInfo.getStartPathFindingNodeList();
        final PathFindingNode startPathFindingNode = (list.get(index) as PathFindingNode);
        final GeographicMapCellPosition geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
        final GPoint point = geographicMapCellPosition.getPoint();
        return PointFactory.getInstance().createXY(point.getX(), (point.getY() + geographicMapInterface.getAllBinaryTiledLayer().getHalfCellHeight()).toInt());
    }
}

