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
// package org.allbinary.media.graphics.geography.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/AllBinaryGameCanvasInterface.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';

class GeographicMapCellPositionTracking {
    late GeographicMapCellPosition currentGeographicMapCellPosition;
    late GeographicMapCellPosition previousGeographicMapCellPosition;
    late GeographicMapCellPosition newGeographicMapCellPosition;
    late GeographicMapCellType currentCellType;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellPositionTracking() {
    this.currentGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.newGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.currentCellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE;
    }
    

    GeographicMapCellPositionTracking() {
        this.initFieldsGeographicMapCellPositionTracking();
    }
    

    GeographicMapCellType getCurrentOverCellType(BasicGeographicMap geographicMap) {
        final GeographicMapCellPosition geographicMapCellPosition = this.currentGeographicMapCellPosition;
        if (!identical(geographicMapCellPosition, this.previousGeographicMapCellPosition)) {
            this.currentCellType = geographicMap.getCellTypeAt(geographicMapCellPosition);
        }
        return this.currentCellType;
    }
    

    bool updateStart(AllBinaryGameCanvasInterface gameCanvasInterface, AllBinaryLayer layer) {
        if (gameCanvasInterface != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final GeographicMapCompositeInterface geographicMapCompositeInterface = (gameCanvasInterface.getLayerManager() as GeographicMapCompositeInterface);
            final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
            this.newGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY((layer.getXP() + layer.getHalfWidth()).toInt(), (layer.getYP() + layer.getHalfHeight()).toInt());
            if (!identical(this.newGeographicMapCellPosition, this.currentGeographicMapCellPosition)) {
                this.currentGeographicMapCellPosition = this.newGeographicMapCellPosition;
                return true;
            }
        }
        return false;
    }
    

    bool updateEnd() {
        if (!identical(this.currentGeographicMapCellPosition, this.previousGeographicMapCellPosition)) {
            this.previousGeographicMapCellPosition = this.currentGeographicMapCellPosition;
            return true;
        }
        return false;
    }
    

    GeographicMapCellPosition getPreviousGeographicMapCellPosition() {
        return this.previousGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getCurrentGeographicMapCellPosition() {
        return this.currentGeographicMapCellPosition;
    }
}

