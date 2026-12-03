/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/math/LayerDistanceUtil.dart';
import 'package:allbinary/org/allbinary/thread/PriorityRunnable.dart';
import 'package:allbinary/org/allbinary/thread/RunnableInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';

class WaypointPathRunnableBase implements RunnableInterface, PriorityRunnable {
    late LayerDistanceUtil layerDistanceUtil;
    late PathFindingLayerInterface pathFindingLayer;
    late PathFindingLayerInterface targetPathFindingLayer;
    int priorityP = 0;
    bool runningP = false;

    // Java field initializers run after the base constructor
    void initFieldsWaypointPathRunnableBase() {
    this.layerDistanceUtil = LayerDistanceUtil.getInstance();
    this.pathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    this.targetPathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    this.priorityP = Integer.MAX_VALUE;
    this.runningP = false;
    }

    WaypointPathRunnableBase() {
        this.initFieldsWaypointPathRunnableBase();
    }
    

    @override
    bool isRunning() {
        return this.runningP;
    }
    

    @override
    void setRunning(bool isRunning) {
        this.runningP = isRunning;
    }
    

    @override
    void setThread(covariant Thread thread) {
    }
    

    void setTargetLayer(PathFindingLayerInterface waypointLayer) {
        this.targetPathFindingLayer = waypointLayer;
        this.setPriority();
    }
    

    void setPriority() {
        final AllBinaryLayer pathFindingLayer = (this.pathFindingLayer as AllBinaryLayer);
        final AllBinaryLayer targetLayer = (this.targetPathFindingLayer as AllBinaryLayer);
        if (targetLayer != null) {
            final int distance = this.layerDistanceUtil.getDistance(targetLayer, pathFindingLayer);
            final int distanceCategory = distance ~/ 70;
            this.priorityP = distanceCategory;
        }
    }
    

    PathFindingLayerInterface getTargetLayer() {
        return this.targetPathFindingLayer;
    }
    

    void setUnitLayer(PathFindingLayerInterface unitLayer) {
        this.pathFindingLayer = unitLayer;
    }
    

    @override
    int getPriority() {
        return this.priorityP;
    }
    

    @override
    bool isDone() {
        return true;
    }
    

    @override
    void run() {
    }
    

    @override
    void reset() {
    }
}

