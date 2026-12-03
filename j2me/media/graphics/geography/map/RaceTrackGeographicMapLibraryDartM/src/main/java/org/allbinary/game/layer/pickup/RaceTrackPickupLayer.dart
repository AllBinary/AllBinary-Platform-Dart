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
// package org.allbinary.game.layer.pickup

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/NullAnimationFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/game/view/TileLayerPositionIntoViewPosition.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/view/event/ViewPositionEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/pickup/PickupLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/pickup/CountedPickedUpLayerInterfaceFactory.dart';

class RaceTrackPickupLayer extends PickupLayer {
    static const String NAME = "RaceTrackPickupLayer";
    late ViewPositionEventHandler viewPositionEventHandler;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackPickupLayer() {
    this.viewPositionEventHandler = ViewPositionEventHandler.getInstance();
    }
    

    RaceTrackPickupLayer() : super(RaceTrackPickupLayer.NAME, RemoteInfo.REMOTE_INFO, 0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance().getInstance1(0), Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), TileLayerPositionIntoViewPosition()) {
        this.initFieldsRaceTrackPickupLayer();
        
    }
    

    void setTiledLayer(AllBinaryTiledLayer tiledLayer) {
        final TileLayerPositionIntoViewPosition viewPosition = (this.getViewPosition() as TileLayerPositionIntoViewPosition);
        viewPosition.setTiledLayer(tiledLayer);
        this.viewPositionEventHandler.addListener((this as AllBinaryLayer));
    }
    

    @override
    void setDestroyed(bool destroyed) {
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            this.viewPositionEventHandler.removeListener(this);
        }
    }
}

