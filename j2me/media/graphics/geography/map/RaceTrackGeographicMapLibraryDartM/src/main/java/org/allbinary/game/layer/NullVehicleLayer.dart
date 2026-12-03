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
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/animation/RotationAnimation.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/logic/math/BasicDecimal.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/VehicleLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/VehicleProperties.dart';

class NullVehicleLayer implements VehicleLayerInterface {
    static final NullVehicleLayer NULL_VEHICLE_LAYER = NullVehicleLayer();
    

    @override
    String getName() {
        throw JException('RuntimeException', '');
    }
    

    @override
    List<Group?> getGroupInterface() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setPosition(int x, int y, int z) {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getHeight() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getWidth() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getHalfHeight() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getHalfWidth() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getXP() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getYP() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getZP() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getX2() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getY2() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getZ2() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool isVisible() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void moveDXYZ(int dx, int dy, int dz) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setVisible(bool visible) {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool implmentsTickableInterface() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool implmentsCollidableInterface() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool implmentsGameInputInterface() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool implmentsArtificialIntelligenceCompositeInterface() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getType() {
        throw JException('RuntimeException', '');
    }
    

    @override
    VehicleProperties getVehicleProperties() {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicArrayList getGameKeyEventList() {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicDecimal getSpeedBasicDecimal() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool isReadyForExplosion() {
        throw JException('RuntimeException', '');
    }
    

    @override
    RotationAnimation getRotationAnimationInterface() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setRotationAnimationInterface(covariant RotationAnimation animationInterface) {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool isDestroyed() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool isFinish() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getFinalPosition() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void handleFinish() {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellPositionTracking getGeographicMapCellPositionTracking() {
        throw JException('RuntimeException', '');
    }
    

    @override
    List<GeographicMapCellHistory?> getGeographicMapCellHistoryArray() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setGeographicMapCellHistoryArray(covariant List<GeographicMapCellHistory?> geographicMapCellHistory) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void paint(covariant Graphics graphics) {
    }
    

    @override
    void paintThreed(covariant Graphics graphics) {
    }
}

