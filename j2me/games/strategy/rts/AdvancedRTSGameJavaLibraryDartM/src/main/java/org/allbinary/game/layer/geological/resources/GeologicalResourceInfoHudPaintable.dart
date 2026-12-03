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
// package org.allbinary.game.layer.geological.resources

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/graphics/draw/KeyValueDrawCharArray.dart';
import 'package:allbinary/org/allbinary/game/layer/geological/resources/GeologicalGeographicMapCellPosition.dart';

class GeologicalResourceInfoHudPaintable extends WaypointInfoHudPaintable {
    static const String RESOURCES = "Resources: ";
    late KeyValueDrawCharArray keyvalueDrawString_jfield;
    int fontHeight = 0;

    // Java field initializers run after the base constructor
    void initFieldsGeologicalResourceInfoHudPaintable() {
    
    this.fontHeight = 0;
    }
    

    GeologicalResourceInfoHudPaintable() {
        this.initFieldsGeologicalResourceInfoHudPaintable();
        this.keyvalueDrawString_jfield = KeyValueDrawCharArray(GeologicalResourceInfoHudPaintable.RESOURCES, this.textX);
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        super.updateMeasurement(graphics);
        final Font font = graphics.getFont();
        this.fontHeight = ((2 * font.getHeight()).toInt());
    }
    

    @override
    void updateSelectionInfo() {
        super.updateSelectionInfo();
        final RTSLayer rtsLayer = (this.rtsLayerP as RTSLayer);
        final BasicArrayList list = rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        int total = 0;
        for (int index = list.size(); --index >= 0; ) {
            GeologicalGeographicMapCellPosition geographicMapCellPosition = (list.get(index) as GeologicalGeographicMapCellPosition);
            total += (geographicMapCellPosition.getGeologicalResource().getTotal()) as int;
        }
        this.keyvalueDrawString_jfield.update(this.getPrimitiveLongUtil().getCharArray(total), this.getPrimitiveLongUtil().getCurrentTotalDigits());
    }
    

    @override
    void paint(covariant Graphics graphics) {
        super.paint(graphics);
        this.keyvalueDrawString_jfield.paint(graphics, (this.y + this.fontHeight));
    }
}

