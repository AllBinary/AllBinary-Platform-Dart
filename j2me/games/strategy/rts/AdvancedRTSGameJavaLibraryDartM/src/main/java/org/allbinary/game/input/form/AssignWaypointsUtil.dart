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
// package org.allbinary.game.input.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointBehavior.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/input/form/PrimaryWaypointHelper.dart';

class AssignWaypointsUtil {
    static final AssignWaypointsUtil instance = AssignWaypointsUtil();
    late LogUtil logUtil;
    late RTSLayerEvent WAYPOINT_EVENT;

    // Java field initializers run after the base constructor
    void initFieldsAssignWaypointsUtil() {
    this.logUtil = LogUtil.getInstance();
    this.WAYPOINT_EVENT = RTSLayerEvent(NullPathFindingLayer.NULL_PATH_FINDING_LAYER);
    }

    AssignWaypointsUtil() {
        this.initFieldsAssignWaypointsUtil();
    }
    

    static AssignWaypointsUtil getInstance() {
        return AssignWaypointsUtil.instance;
    }
    

    void set(UnitLayer unitLayer, AdvancedRTSGameLayer ownerAdvancedRTSGameLayer) {
        try {
            BasicArrayList list = ownerAdvancedRTSGameLayer.getWaypointBehavior().getOwnedWaypointList();
            UnitWaypointBehavior unitWaypointBehavior = (unitLayer.getWaypointBehavior() as UnitWaypointBehavior);
            for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
                RTSLayer ownedWaypointLayer = (list.get(index) as RTSLayer);
                this.WAYPOINT_EVENT.setRtsLayer(ownedWaypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT);
            }
            final PathFindingLayerInterface waypointLayer = PrimaryWaypointHelper.getInstance().getWaypointLayer();
            if (waypointLayer != NullPathFindingLayer.NULL_PATH_FINDING_LAYER) {
                this.WAYPOINT_EVENT.setRtsLayer(waypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT);
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "set", e);
            }
        }
    }
}

