/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import 'package:allbinary/org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHudCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/input/BuildMenuCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/Capital.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInputCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/tick/TickableInterface.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/PlayerOwnedRTSLayers.dart';

abstract interface class RTSPlayerLayerInterface implements GameNotificationHudCompositeInterface, BuildMenuCompositeInterface, PlayerGameInputCompositeInterface, DestroyedEventListenerInterface, TickableInterface, PathFindingLayerInterface {
    

    Capital getCapital();
    

    RTSFormInput getRTSFormInput();
    

    void add(dynamic sound);
    

    PlayerOwnedRTSLayers getPlayerOwnedRTSLayers();
    

    bool implmentsArtificialIntelligenceCompositeInterface();
}

