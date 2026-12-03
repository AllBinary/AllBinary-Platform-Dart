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
import 'package:allbinary/javax/microedition/lcdui/game/TiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/TiledLayerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryJ2METiledLayer.dart';

class AllBinaryTiledLayerFactory implements AllBinaryTiledLayerFactoryInterface {
    

    @override
    AllBinaryTiledLayer getInstance2(covariant RaceTrackInfo raceTrackInfo, covariant RaceTrackData raceTrackData) {
        late AllBinaryTiledLayer allbinaryTiledLayer;
        final TiledLayer tiledLayer = TiledLayerFactory().getInstance1(raceTrackData);
        allbinaryTiledLayer = AllBinaryJ2METiledLayer(raceTrackData.getId(), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue());
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray());
        return allbinaryTiledLayer;
    }
    

    @override
    AllBinaryTiledLayer getMiniInstance(covariant RaceTrackData raceTrackData) {
        final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        final TiledLayer tiledLayer = TiledLayerFactory().getMiniInstance(raceTrackData);
        final AllBinaryTiledLayer allbinaryTiledLayer = AllBinaryJ2METiledLayer(smallIntegerSingletonFactory.getAt(((raceTrackData.getId()).toInt() + 100 + 1).toInt()), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue());
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray());
        return allbinaryTiledLayer;
    }
}

