/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/BuildingEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointBehavior.dart';
import 'package:allbinary/org/allbinary/game/media/graphics/geography/map/racetrack/PathFindingInfoFactory.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/CustomMapGenerator.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapExtractedPathsCacheFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathGenerator.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointBase.dart';

class Waypoint extends WaypointBase implements BuildingEventListenerInterface {
    late LogUtil logUtil;
    late BasicArrayListUtil basicArrayListUtil;
    late PathFindingLayerInterface ownerLayer;
    late BasicArrayList endList;
    late List<List<BasicArrayList?>?> paths;

    // Java field initializers run after the base constructor
    void initFieldsWaypoint() {
    this.logUtil = LogUtil.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    
    this.endList = this.basicArrayListUtil.getImmutableInstance();
    this.paths = this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY;
    }
    

    Waypoint(PathFindingLayerInterface ownerLayer, Sound sound) : super(sound) {
        this.initFieldsWaypoint();
        
        this.ownerLayer = ownerLayer;
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        final GeographicMapCompositeInterface geographicMapCompositeInterface = ((allBinaryGameLayerManager as dynamic) as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        final AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        if (this.paths != this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY) {
            throw JException('RuntimeException', '');
        }
        this.endList = this.ownerLayer.getEndGeographicMapCellPositionList();
        this.paths = List<List<BasicArrayList?>>.generate(tiledLayer.getColumns(), (_) => List<BasicArrayList?>.filled(tiledLayer.getRows(), null));
        this.clearPaths();
    }
    

    void releaseCachedPaths() {
        for (int columnIndex = this.paths.length; --columnIndex >= 0; ) {
            for (int rowIndex = this.paths.length; --rowIndex >= 0; ) {
                final BasicArrayList pathsList = this.paths[columnIndex]![rowIndex]!;
                if (pathsList != this.basicArrayListUtil.getImmutableInstance()) {
                    BasicGeographicMapExtractedPathsCacheFactory.getInstance().release(pathsList);
                }
            }
        }
    }
    

    @override
    BasicArrayList getPathsListFromCacheOnly(covariant GeographicMapCellPosition geographicMapCellPosition) {
        return this.paths[geographicMapCellPosition.getColumn()]![geographicMapCellPosition.getRow()]!;
    }
    

    @override
    BasicArrayList getPathsListRunnable(covariant GeographicMapCellPosition geographicMapCellPosition) {
        BasicArrayList pathsList = this.paths[geographicMapCellPosition.getColumn()]![geographicMapCellPosition.getRow()]!;
        if (pathsList == this.basicArrayListUtil.getImmutableInstance()) {
            pathsList = this.createPaths(geographicMapCellPosition);
            this.paths[geographicMapCellPosition.getColumn()]![geographicMapCellPosition.getRow()] = pathsList;
        }
        return pathsList;
    }
    

    GeographicMapCellPosition getEndGeographicMapCellPosition(GeographicMapCellPosition startGeographicMapCellPosition) {
        GeographicMapCellPosition endGeographicMapCellPosition = (this.basicArrayListUtil.getRandom(this.endList) as GeographicMapCellPosition);
        if (identical(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
            for (int index = (this.endList.size() - 1).toInt(); index >= 0; index--) {
                endGeographicMapCellPosition = (this.endList.get(index) as GeographicMapCellPosition);
                if (!identical(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
                    break;
                }
            }
        }
        return endGeographicMapCellPosition;
    }
    

    BasicArrayList createPaths(GeographicMapCellPosition startGeographicMapCellPosition) {
        if (this.endList.size() == 0) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        final GeographicMapCellPosition endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition == null) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        if (identical(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
            if (this.ownerLayer.shouldHandleStartSameAsEnd()) {
                return this.basicArrayListUtil.getImmutableInstance();
            } else {
                throw JException('Exception', "Start should not be End: " + jstr(this.endList.size()));
            }
        }
        final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        final RaceTrackGeographicMap raceTrackGeographicMap = (geographicMapInterface as RaceTrackGeographicMap);
        final GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        final CustomMapGenerator customMapGenerator = (raceTrackGeographicMap.getCustomMapGenerator() as CustomMapGenerator);
        customMapGenerator.copyMapIntoCustomMap();
        final List<List<int>?> customMapArray = customMapGenerator.getCustomMapArray();
        customMapArray[startGeographicMapCellPosition.getRow()]![startGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getStartType();
        customMapArray[endGeographicMapCellPosition.getRow()]![endGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getEndType();
        final PathFindingInfo pathFindingInfo = PathFindingInfoFactory.getInstance().getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray);
        final BasicArrayList list = PathGenerator.getInstance().getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2);
        if (list.size() < 1) {
            throw JException('Exception', "Path may have been cleared by clearing caching");
        }
        return list;
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    @override
    void onBuildingEvent(covariant RTSLayerEvent event) {
        this.clearPaths();
    }
    

    void clearPaths() {
        for (int columnIndex = this.paths.length; --columnIndex >= 0; ) {
            for (int rowIndex = this.paths.length; --rowIndex >= 0; ) {
                this.paths[columnIndex]![rowIndex] = this.basicArrayListUtil.getImmutableInstance();
            }
        }
    }
    

    @override
    void reset() {
        this.getConnectedWaypointList().clear();
        this.releaseCachedPaths();
    }
    

    @override
    void visit(covariant PathFindingLayerInterface unitLayer) {
        if (unitLayer.getGroupInterface()[0]! != this.ownerLayer.getGroupInterface()[0]!) {
            return;
        }
        final int size = this.getConnectedWaypointList().size();
        if (size > 0) {
            final UnitWaypointBehavior unitWaypointBehavior = (unitLayer.getWaypointBehavior() as UnitWaypointBehavior);
            while (this.getConnectedWaypointList().size() > 0) {
                final CollidableDestroyableDamageableLayer rtsLayer = (this.getConnectedWaypointList().get(0) as CollidableDestroyableDamageableLayer);
                if (rtsLayer.isDestroyed()) {
                    this.getConnectedWaypointList().remove(rtsLayer);
                } else {
                    unitLayer.handleCost(this.ownerLayer);
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                    break;
                }
            }
        }
    }
}

