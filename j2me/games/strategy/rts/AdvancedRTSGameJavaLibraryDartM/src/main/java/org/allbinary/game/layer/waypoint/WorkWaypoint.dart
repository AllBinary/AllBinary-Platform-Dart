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
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/geological/resources/GeologicalGeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/game/layer/geological/resources/GeologicalResource.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointBehavior.dart';
import 'package:allbinary/org/allbinary/media/audio/WorkSound.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/Waypoint.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable.dart';

class WorkWaypoint extends Waypoint {
    static final int ID = SmallIntegerSingletonFactory.getInstance().getAt(25);
    

    WorkWaypoint(PathFindingLayerInterface ownerLayer) : super(ownerLayer, WorkSound.getInstance()) {
        
    }
    

    @override
    void visit([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is UnitLayer) {
            this.visit$1$UnitLayer(p0);
            return;
        }
        if (!identical(p0, jnone) && p0 is PathFindingLayerInterface) {
            this.visit$1$PathFindingLayerInterface(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'visit');
    }

    dynamic visit$1$PathFindingLayerInterface(covariant dynamic p0) {
        return super.visit(p0);
    }

    void visit$1$UnitLayer(UnitLayer unitLayer) {
        if (unitLayer.getGroupInterface()[0]! != this.ownerLayer.getGroupInterface()[0]!) {
            return;
        }
        final int size = this.getConnectedWaypointList().size();
        if (size > 0) {
            final BasicArrayList occupyList = this.ownerLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList();
            bool outOfResources = true;
            late GeologicalGeographicMapCellPosition geologicalGeographicMapCellPosition;
            late GeologicalResource geologicalResource;
            for (int index = occupyList.size(); --index >= 0; ) {
                geologicalGeographicMapCellPosition = (occupyList.get(index) as GeologicalGeographicMapCellPosition);
                geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource();
                if (geologicalResource.getTotal() >= 1) {
                    outOfResources = false;
                    final int maxResourceLoad = unitLayer.getMaxResourceLoad();
                    geologicalResource.remove(maxResourceLoad);
                    unitLayer.setLoad(maxResourceLoad);
                }
            }
            final WaypointInfoHudPaintable waypointInfoHudPaintable = (this.ownerLayer.getHudPaintable() as WaypointInfoHudPaintable);
            if (this.ownerLayer == waypointInfoHudPaintable.getRtsLayer()) {
                waypointInfoHudPaintable.updateSelectionInfo();
            }
            if (!outOfResources) {
                final UnitWaypointBehavior unitWaypointBehavior = (unitLayer.getWaypointBehavior() as UnitWaypointBehavior);
                late RTSLayer rtsLayer;
                while (this.getConnectedWaypointList().size() > 0) {
                    rtsLayer = (this.getConnectedWaypointList().get(0) as RTSLayer);
                    if (rtsLayer.isDestroyed()) {
                        this.getConnectedWaypointList().remove(rtsLayer);
                    } else {
                        unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                        break;
                    }
                }
            }
        }
    }
    

    @override
    int getType() {
        return 2;
    }
}

