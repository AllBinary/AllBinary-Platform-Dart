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
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityProperties.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/topview/BasicTopViewGeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/TopViewGameLayerBehavior.dart';

class GeographicMapTopViewLayerBehavior extends TopViewGameLayerBehavior {
    

    GeographicMapTopViewLayerBehavior(int maxGravityActionIndex) : super(maxGravityActionIndex) {
        
    }
    

    GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y) {
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMap(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer) {
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    GeographicMapCellPosition getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, BasicArrayList geographicMapCellPositionList, VelocityProperties velocityProperties, AllBinaryLayer layer) {
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    @override
    void gravity([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone]) {
        if (!identical(p3, jnone) && p0 is VelocityProperties && jIsList(p1) && jIsList(p2) && p3 is GeographicMapCellPosition) {
            this.gravity$4(p0, p1, p2, p3);
            return;
        }
        if (identical(p0, jnone)) {
            this.gravity$0();
            return;
        }
        throw JException('NoSuchMethodError', 'gravity');
    }

    dynamic gravity$0() {
        return super.gravity();
    }

    void gravity$4(VelocityProperties velocityProperties, List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition) {
    }
    

    void left(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer) {
    }
    

    bool move(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y) {
        return false;
    }
    

    void moveAndLand(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y) {
    }
    

    void right(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer) {
    }
    

    bool hasSolidBlock(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray) {
        final int size = geographicMapInterfaceArray.length;
        late BasicTopViewGeographicMapCellTypeFactory basicTopViewGeographicMapCellTypeFactory;
        for (int index = 0; index < size; index++) {
            basicTopViewGeographicMapCellTypeFactory = (geographicMapInterfaceArray[index]!.getGeographicMapCellTypeFactory() as BasicTopViewGeographicMapCellTypeFactory);
            if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[index]!)) {
                return true;
            }
        }
        return false;
    }
    

    bool isOffMap(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray) {
        final int size = geographicMapInterfaceArray.length;
        late BasicTopViewGeographicMapCellTypeFactory basicTopViewGeographicMapCellTypeFactory;
        for (int index = 0; index < size; index++) {
            basicTopViewGeographicMapCellTypeFactory = (geographicMapInterfaceArray[index]!.getGeographicMapCellTypeFactory() as BasicTopViewGeographicMapCellTypeFactory);
            if (basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType(geographicMapCellTypeArray[index]!)) {
                return true;
            }
        }
        return false;
    }
}

