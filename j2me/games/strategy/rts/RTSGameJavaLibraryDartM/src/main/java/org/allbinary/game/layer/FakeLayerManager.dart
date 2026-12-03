/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/GameInfo.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';

class FakeLayerManager extends AllBinaryGameLayerManager implements GeographicMapCompositeInterface {
    late List<BasicGeographicMap?> geographicMapInterfaceArray;
    late List<GeographicMapCellType?> cachedGeographicMapCellTypes;

    // Java field initializers run after the base constructor
    void initFieldsFakeLayerManager() {
    this.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    this.cachedGeographicMapCellTypes = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
    }
    

    FakeLayerManager(GameInfo gameInfo) : super(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE, gameInfo) {
        this.initFieldsFakeLayerManager();
        
    }
    

    @override
    List<BasicGeographicMap?> getGeographicMapInterface() {
        return this.geographicMapInterfaceArray;
    }
    

    @override
    void setGeographicMapInterface(covariant List<BasicGeographicMap?> geographicMapInterfaceArray) {
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.cachedGeographicMapCellTypes = List<GeographicMapCellType?>.filled(this.geographicMapInterfaceArray.length, null);
    }
    

    @override
    List<GeographicMapCellType?> geographicMapCellTypeArray() {
        return this.cachedGeographicMapCellTypes;
    }
}

