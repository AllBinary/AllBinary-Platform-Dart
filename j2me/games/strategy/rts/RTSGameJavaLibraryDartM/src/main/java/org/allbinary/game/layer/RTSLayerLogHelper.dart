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
import 'package:allbinary/org/allbinary/math/AngleInfo.dart';
import 'package:allbinary/org/allbinary/math/NamedAngle.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';

class RTSLayerLogHelper {
    static final RTSLayerLogHelper instance = RTSLayerLogHelper();
    

    static RTSLayerLogHelper getInstance() {
        return RTSLayerLogHelper.instance;
    }
    

    void setClosestGeographicMapCellHistory(PathFindingLayerInterface associatedAdvancedRTSGameLayer, BasicArrayList pathsList) {
    }
    

    void trackTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition, int dx, int dy, String reason) {
    }
    

    void turnTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy, AngleInfo angleInfo, int angle, NamedAngle movementAngle, bool evading, int targetAngle) {
    }
    

    void doneMoving(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void closeEnough(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void movingLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void movingRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void movingUp(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void movingDown(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void currentMoveEnded(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void evade(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void rotateLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void rotateRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void handle(PathFindingLayerInterface associatedAdvancedRTSGameLayer, NamedAngle movementAngle) {
    }
    

    void noRotation(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
    }
    

    void notOnPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPosition currentGeographicMapCellPosition, BasicArrayList pathList) {
    }
}

