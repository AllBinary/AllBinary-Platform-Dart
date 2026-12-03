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
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/BuildingEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointBehavior.dart';
import 'package:allbinary/org/allbinary/game/media/graphics/geography/map/racetrack/PathFindingInfoFactory.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/CustomMapGenerator.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/MultipassState.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathGenerator.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointBase.dart';

class MultipassNoCacheWaypoint extends WaypointBase implements BuildingEventListenerInterface {
    late LogUtil logUtil;
    late PathFindingLayerInterface ownerLayer;

    // Java field initializers run after the base constructor
    void initFieldsMultipassNoCacheWaypoint() {
    this.logUtil = LogUtil.getInstance();
    
    }
    

    MultipassNoCacheWaypoint(PathFindingLayerInterface ownerLayer, Sound sound) : super(sound) {
        this.initFieldsMultipassNoCacheWaypoint();
        
        this.ownerLayer = ownerLayer;
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    }
    

    void releaseCachedPaths() {
    }
    

    @override
    PathFindingInfo getPathFindingInfo(covariant GeographicMapCellPosition geographicMapCellPosition) {
        final GeographicMapCellPosition startGeographicMapCellPosition = geographicMapCellPosition;
        final GeographicMapCellPosition endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition == null) {
            return PathFindingInfo.NULL_PATH_FINDING_INFO;
        }
        if (identical(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
            if (this.ownerLayer.shouldHandleStartSameAsEnd()) {
                return PathFindingInfo.NULL_PATH_FINDING_INFO;
            } else {
                throw JException('Exception', "Start should not be End: " + jstr(endGeographicMapCellPosition));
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
        return pathFindingInfo;
    }
    

    @override
    BasicArrayList getPathsList(covariant GeographicMapCellPosition geographicMapCellPosition, dynamic pathFindingInfo, covariant MultipassState multipassState) {
        try {
            if (pathFindingInfo == null) {
                this.logUtil.putF("pathFindingInfo: " + jstr(pathFindingInfo), this, "getPathsList");
                return BasicArrayListUtil.getInstance().getImmutableInstance();
            }
            final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
            final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
            final BasicArrayList list = PathGenerator.getInstance().createN(geographicMapInterface, pathFindingInfo, 2, multipassState);
            if (list != null && list != BasicArrayListUtil.getInstance().getImmutableInstance()) {
                if (list.size() < 1) {
                    throw JException('Exception', "Path may have been cleared by clearing caching");
                }
                return list;
            }
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "getPathsList", e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
            }
        }
    }
    

    GeographicMapCellPosition getEndGeographicMapCellPosition(GeographicMapCellPosition startGeographicMapCellPosition) {
        final BasicArrayList endList = this.ownerLayer.getEndGeographicMapCellPositionList();
        GeographicMapCellPosition endGeographicMapCellPosition = (BasicArrayListUtil.getInstance().getRandom(endList) as GeographicMapCellPosition);
        if (identical(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
            for (int index = (endList.size() - 1).toInt(); index >= 0; index--) {
                endGeographicMapCellPosition = (endList.get(index) as GeographicMapCellPosition);
                if (!identical(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
                    break;
                }
            }
        }
        return endGeographicMapCellPosition;
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    @override
    void onBuildingEvent(covariant RTSLayerEvent event) {
    }
    

    @override
    void reset() {
        this.getConnectedWaypointList().clear();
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

