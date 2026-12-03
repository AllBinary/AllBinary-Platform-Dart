/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import 'package:allbinary/org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHud.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/event/DestroyedEvent.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/form/NullRTSFormInputFactory.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/Capital.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollSelectionForm.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/PlayerOwnedRTSLayers.dart';

class NullRTSLayer extends NullPathFindingLayer implements RTSPlayerLayerInterface {
    static final NullRTSLayer NULL_RTS_LAYER = NullRTSLayer();
    

    @override
    String getName() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void processInput(covariant AllBinaryLayerManager layerManager) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void initInputProcessors() {
        throw JException('RuntimeException', '');
    }
    

    @override
    GameNotificationHud getGameNotificationHud() {
        throw JException('RuntimeException', '');
    }
    

    @override
    ScrollSelectionForm getCurrentScrollSelectionForm() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setCurrentScrollSelectionForm(covariant ScrollSelectionForm currentScrollSelectionForm) {
        throw JException('RuntimeException', '');
    }
    

    @override
    ScrollSelectionForm getBuildingScrollSelectionForm() {
        throw JException('RuntimeException', '');
    }
    

    @override
    PlayerGameInput getPlayerGameInput() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void onDestroyed(covariant DestroyedEvent destroyedEvent) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void processTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
        throw JException('RuntimeException', '');
    }
    

    @override
    Capital getCapital() {
        throw JException('RuntimeException', '');
    }
    

    @override
    RTSFormInput getRTSFormInput() {
        return NullRTSFormInputFactory.getInstance();
    }
    

    @override
    void add(dynamic sound) {
        throw JException('RuntimeException', '');
    }
    

    @override
    PlayerOwnedRTSLayers getPlayerOwnedRTSLayers() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool implmentsArtificialIntelligenceCompositeInterface() {
        throw JException('RuntimeException', '');
    }
}

