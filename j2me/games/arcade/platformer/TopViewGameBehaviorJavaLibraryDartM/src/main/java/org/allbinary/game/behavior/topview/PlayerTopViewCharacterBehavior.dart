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
// package org.allbinary.game.behavior.topview

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/direction/Direction.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEventCircularStaticPool.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEventHandler.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/TopViewCharacterBehavior.dart';

class PlayerTopViewCharacterBehavior extends TopViewCharacterBehavior {
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsPlayerTopViewCharacterBehavior() {
    this.logUtil = LogUtil.getInstance();
    }

    PlayerTopViewCharacterBehavior() {
        this.initFieldsPlayerTopViewCharacterBehavior();
    }
    

    @override
    void terrainEvent(covariant AllBinaryLayer layer, covariant Direction direction, int x, int y, covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant GeographicMapCellPosition geographicMapCellPosition) {
        TrackingEventHandler.getInstance().fireEvent(TrackingEventCircularStaticPool.getInstance().getNextInstance(layer));
    }
    

    @override
    void terrainMove(covariant AllBinaryLayer layer, covariant List<BasicGeographicMap?> geographicMapInterfaceArray, int x, int y) {
        final BasicGeographicMapUtil basicGeographicMapUtil = BasicGeographicMapUtil.getInstance();
        basicGeographicMapUtil.setPosition(geographicMapInterfaceArray, x, y);
    }
    

    void moveIfOnScreen(AllBinaryLayer layer, int ax, int ay) {
    }
    

    bool isTiledLayerMoveable(AllBinaryTiledLayer terrainTiledLayer, int x, int y) {
        return (terrainTiledLayer.getXP() + DisplayInfoSingleton.getInstance().getLastWidth() < terrainTiledLayer.getWidth() || x < 0) && (terrainTiledLayer.getXP() > 0 || x > 0);
    }
}

