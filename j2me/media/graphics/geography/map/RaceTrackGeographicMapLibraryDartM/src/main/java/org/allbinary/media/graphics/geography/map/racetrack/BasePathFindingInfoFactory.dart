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
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.dart';

class BasePathFindingInfoFactory {
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsBasePathFindingInfoFactory() {
    this.logUtil = LogUtil.getInstance();
    }

    BasePathFindingInfoFactory() {
        this.initFieldsBasePathFindingInfoFactory();
    }
    

    void init(dynamic geographicMapInterface, dynamic pathFindingInfo, dynamic mapArray) {
        // Java local class RaceTrackGeographicMapCellPositionFactoryInitVisitor: at the top level of the file

        geographicMapInterface.getGeographicMapCellPositionFactory().visit(RaceTrackGeographicMapCellPositionFactoryInitVisitor(this, geographicMapInterface, pathFindingInfo, mapArray));
    }
    

    void addStartPathFindingNode(PathFindingInfo pathFindingInfo, GeographicMapCellPosition startGeographicMapCellPosition) {
        pathFindingInfo.addStartPathFindingNode(PathFindingNode(NullUtil.getInstance().NULL_OBJECT, startGeographicMapCellPosition));
    }
    

    void addEndPathFindingNode(PathFindingInfo pathFindingInfo, GeographicMapCellPosition endGeographicMapCellPosition) {
        pathFindingInfo.addEndPathFindingNode(PathFindingNode(NullUtil.getInstance().NULL_OBJECT, endGeographicMapCellPosition));
    }
    

    PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, List<List<int>?> graphArray) {
        throw JException('RuntimeException', '');
    }
}

class RaceTrackGeographicMapCellPositionFactoryInitVisitor implements GeographicMapCellPositionFactoryInitVisitorInterface {
    int startLineId = 0;
    int finishLineId = 0;
    late BasePathFindingInfoFactory pathFindingInfoFactory;
    late BasicGeographicMap geographicMapInterface;
    late PathFindingInfo pathFindingInfo;
    late List<List<int>?> mapArray;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor() {
            
            
            
            
            
            
    }
            

            RaceTrackGeographicMapCellPositionFactoryInitVisitor(BasePathFindingInfoFactory pathFindingInfoFactory, BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, List<List<int>?> mapArray) {
                this.initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor();
                this.pathFindingInfoFactory = pathFindingInfoFactory;
                this.geographicMapInterface = geographicMapInterface;
                this.pathFindingInfo = pathFindingInfo;
                this.mapArray = mapArray;
                final GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory();
                this.startLineId = raceTrackGeographicMapCellTypeFactory.getStartType();
                this.finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType();
            }
            

            @override
            void visit(covariant AllBinaryTiledLayer tiledLayer, covariant GeographicMapCellPosition cellPosition) {
                final int row = cellPosition.getRow();
                final int column = cellPosition.getColumn();
                try {
                    final int cellTypeId = this.mapArray[row]![column];
                    final int geographicCellType = this.geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId);
                    if (geographicCellType == this.startLineId) {
                        this.pathFindingInfoFactory.addStartPathFindingNode(this.pathFindingInfo, cellPosition);
                    }
                    if (geographicCellType == this.finishLineId) {
                        if (geographicCellType == this.startLineId) {
                            this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface().getInstance7(this.geographicMapInterface, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()));
                        } else {
                            this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, cellPosition);
                        }
                    }
                    final GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = this.geographicMapInterface.getGeographicMapCellTypeFactory();
                    final GeographicMapCellTypeFactory geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
                    if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory.get(geographicCellType))) {
                        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().track(cellPosition);
                    } else {
                    }
                } catch (jcaught) {
                    {
                        final dynamic e = jcaught;
                    final CommonSeps commonSeps = CommonSeps.getInstance();
                    this.pathFindingInfoFactory.logUtil.put(StringMaker().append(commonSeps.BRACKET_OPEN).appendint(row).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(column).append("] in [").appendint(this.mapArray.length).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(this.mapArray[0]!.length).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e);
                    throw e;
                    }
                }
            }
}

