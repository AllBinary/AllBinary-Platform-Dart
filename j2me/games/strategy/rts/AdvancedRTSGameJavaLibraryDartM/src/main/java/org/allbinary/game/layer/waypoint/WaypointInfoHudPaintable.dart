/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/graphics/draw/KeyValueDrawString.dart';

class WaypointInfoHudPaintable extends SelectionHudPaintable {
    late KeyValueDrawString keyvalueDrawString;
    late PathFindingLayerInterface rtsLayerP;
    int textLine2Y = 0;

    // Java field initializers run after the base constructor
    void initFieldsWaypointInfoHudPaintable() {
    
    this.rtsLayerP = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    this.textLine2Y = 0;
    }
    

    WaypointInfoHudPaintable() {
        this.initFieldsWaypointInfoHudPaintable();
        this.keyvalueDrawString = KeyValueDrawString("Owner: ", this.textX);
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        super.updateMeasurement(graphics);
        final Font font = graphics.getFont();
        this.textLine2Y = ((this.y + font.getHeight()).toInt());
    }
    

    @override
    void updateSelectionInfo() {
        final RTSLayer rtsLayer = (this.rtsLayerP as RTSLayer);
        this.setName(rtsLayer.getName());
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.keyvalueDrawString.update(rtsLayer.getParentLayer().getName());
    }
    

    void setRtsLayer(RTSLayer rtsLayer) {
        this.rtsLayerP = rtsLayer;
    }
    

    PathFindingLayerInterface getRtsLayer() {
        return this.rtsLayerP;
    }
    

    @override
    void paint(covariant Graphics graphics) {
        super.paint(graphics);
        this.keyvalueDrawString.paint(graphics, this.textLine2Y);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }
}

