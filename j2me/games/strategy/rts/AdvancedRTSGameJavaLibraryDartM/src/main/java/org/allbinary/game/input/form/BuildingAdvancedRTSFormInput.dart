/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.input.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedPlayerOwnedRTSLayers.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/BuildingEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/logic/java/bool/BooleanFactory.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEventHandler.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/ErrorSound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/game/input/form/BuildingRTSFormInput.dart';

class BuildingAdvancedRTSFormInput extends BuildingRTSFormInput {
    late GameNotificationEvent atLeastOneHouseGameNotificationEvent;
    late RTSLayerEvent BUILD_BUILDING_RTS_LAYER_EVENT;

    // Java field initializers run after the base constructor
    void initFieldsBuildingAdvancedRTSFormInput() {
    
    this.BUILD_BUILDING_RTS_LAYER_EVENT = RTSLayerEvent(NullPathFindingLayer.NULL_PATH_FINDING_LAYER);
    }
    

    BuildingAdvancedRTSFormInput(List<Group?> groupInterface, bool isUnitProducer) : super(groupInterface, isUnitProducer) {
        this.initFieldsBuildingAdvancedRTSFormInput();
        
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.atLeastOneHouseGameNotificationEvent = GameNotificationEvent(this, "Build At Least One House First", SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        final GeographicMapCompositeInterface geographicMapCompositeInterface = ((allBinaryGameLayerManager as dynamic) as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        this.atLeastOneHouseGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    @override
    bool isPositionBlocked() {
        if (DropCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition()) || WaypointCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition())) {
            return true;
        } else {
            return false;
        }
    }
    

    @override
    bool isBuildAttemptValid(covariant RTSPlayerLayerInterface rtsPlayerLayerInterface, covariant RTSLayer layerInterface) {
        AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = ((rtsPlayerLayerInterface as dynamic) as AdvancedRTSPlayerLayerInterface);
        AdvancedPlayerOwnedRTSLayers advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers();
        int totalHouses = advancedPlayerOwnedRTSLayers.getHouseList().size();
        if (totalHouses < 1 && layerInterface.getName().indexOf(" House") < 0) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.atLeastOneHouseGameNotificationEvent);
            }
            return false;
        }
        return super.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface);
    }
    

    @override
    void add(covariant RTSPlayerLayerInterface rtsPlayerLayerInterface, covariant AllBinaryLayerManager layerManager, covariant RTSLayer layerInterface) {
        this.BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer(layerInterface);
        BuildingEventHandler.getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        if ((((rtsPlayerLayerInterface as dynamic) as AdvancedRTSPlayerLayerInterface)).isLocalPlayer()) {
            LocalPlayerBuildingEventHandler.getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        }
        super.add(rtsPlayerLayerInterface, layerManager, layerInterface);
    }
}

