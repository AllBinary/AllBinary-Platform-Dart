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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/animation/RotationAnimation.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterface.dart';
import 'package:allbinary/org/allbinary/logic/math/BasicDecimal.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking.dart';
import 'package:allbinary/org/allbinary/game/layer/VehiclePropertiesCompositeInterface.dart';

abstract interface class VehicleLayerInterface implements LayerInterface, VehiclePropertiesCompositeInterface {
    

    BasicArrayList getGameKeyEventList();
    

    BasicDecimal getSpeedBasicDecimal();
    

    bool isReadyForExplosion();
    

    RotationAnimation getRotationAnimationInterface();
    

    void setRotationAnimationInterface(RotationAnimation animationInterface);
    

    bool isDestroyed();
    

    bool isFinish();
    

    int getFinalPosition();
    

    void handleFinish();
    

    GeographicMapCellPositionTracking getGeographicMapCellPositionTracking();
    

    List<GeographicMapCellHistory?> getGeographicMapCellHistoryArray();
    

    void setGeographicMapCellHistoryArray(List<GeographicMapCellHistory?> geographicMapCellHistory);
}

