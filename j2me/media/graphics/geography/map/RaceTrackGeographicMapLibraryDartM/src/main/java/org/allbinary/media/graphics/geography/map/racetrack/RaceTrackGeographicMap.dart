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
// package org.allbinary.media.graphics.geography.map.racetrack

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/BasicGeographicMapFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory.dart';

class RaceTrackGeographicMap extends BaseRaceTrackGeographicMap {
    late CustomMapGeneratorBase customMapGenerator;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackGeographicMap() {
    
    }
    

    RaceTrackGeographicMap(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData, AllBinaryTiledLayerFactoryInterface tiledLayerFactoryInterface, GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory, CustomMapGeneratorBaseFactory customMapGeneratorBaseFactory) : super(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface.getInstance2(raceTrackInfo, raceTrackData), BasicGeographicMapFactory().getInstance5(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) {
        this.initFieldsRaceTrackGeographicMap();
        
        this.customMapGenerator = customMapGeneratorBaseFactory.create(this);
    }
    

    CustomMapGeneratorBase getCustomMapGenerator() {
        return this.customMapGenerator;
    }
    

    bool isValid(GeographicMapCellPosition geographicMapCellPosition) {
        final List<List<int>?> customMapArray = this.customMapGenerator.getCustomMapArray();
        if (geographicMapCellPosition.getColumn() >= customMapArray[0]!.length) {
            final StringMaker stringBuffer = StringMaker();
            stringBuffer.append("Column: ");
            stringBuffer.appendint(geographicMapCellPosition.getColumn());
            stringBuffer.append(" not in: ");
            stringBuffer.appendint(customMapArray[0]!.length);
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getColumn() == customMapArray[0]!.length) {
                return true;
            } else {
                return false;
            }
        } else if (geographicMapCellPosition.getRow() > customMapArray.length) {
            final StringMaker stringBuffer = StringMaker();
            stringBuffer.append("Row: ");
            stringBuffer.appendint(geographicMapCellPosition.getRow());
            stringBuffer.append(" not in: ");
            stringBuffer.appendint(customMapArray.length);
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getRow() == customMapArray.length) {
                return true;
            } else {
                return false;
            }
        }
        return true;
    }
}

