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
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.dart';

class BaseRaceTrackGeographicMap extends BasicGeographicMap implements RaceTrackGeographicMapInterface {
    late LogUtil logUtil;
    late RaceTrackInfo raceTrackInfo;
    late RaceTrackData raceTrackData;
    late BasicGeographicMap miniGeographicMap;

    // Java field initializers run after the base constructor
    void initFieldsBaseRaceTrackGeographicMap() {
    this.logUtil = LogUtil.getInstance();
    
    
    
    }
    

    BaseRaceTrackGeographicMap(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData, AllBinaryTiledLayer tiledLayer, BasicGeographicMap miniGeographicMap, GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory) : super(raceTrackInfo.getId(), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo.getForegroundBasicColor(), raceTrackInfo.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) {
        this.initFieldsBaseRaceTrackGeographicMap();
        
        this.raceTrackInfo = raceTrackInfo;
        this.raceTrackData = raceTrackData;
        this.miniGeographicMap = miniGeographicMap;
        AllBinaryTiledLayer miniTiledLayer = this.miniGeographicMap.getAllBinaryTiledLayer();
        if (miniTiledLayer.getColumns() != this.getGeographicMapCellPositionFactory().getColumns()) {
            final String error = StringMaker().append("RaceTrackMap has incorrect Mini Map columns: ").appendint(miniTiledLayer.getColumns()).append(" != ").appendint(this.getGeographicMapCellPositionFactory().getColumns()).toString();
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            throw JException('Exception', error);
        }
        if (miniTiledLayer.getRows() != this.getGeographicMapCellPositionFactory().getRows()) {
            String error = "RaceTrackMap has incorrect Mini Map rows";
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            throw JException('Exception', error);
        }
    }
    

    @override
    RaceTrackInfo getRaceTrackInfo() {
        return this.raceTrackInfo;
    }
    

    @override
    void setRaceTrackInfo(covariant RaceTrackInfo aRaceTrackInfo) {
        this.raceTrackInfo = aRaceTrackInfo;
    }
    

    void setMiniBasicGeographicMap(BasicGeographicMap miniBasicGeographicMap) {
        this.miniGeographicMap = miniBasicGeographicMap;
    }
    

    BasicGeographicMap getMiniBasicGeographicMap() {
        return this.miniGeographicMap;
    }
    

    @override
    RaceTrackData getRaceTrackData() {
        return this.raceTrackData;
    }
    

    @override
    void setRaceTrackData(covariant RaceTrackData raceTrackData) {
        this.raceTrackData = raceTrackData;
    }
    

    @override
    int getId() {
        return super.getId();
    }
    

    @override
    String getName() {
        return super.getName();
    }
    

    @override
    void reset() {
        super.reset();
    }
    

    @override
    AllBinaryTiledLayer getAllBinaryTiledLayer() {
        return super.getAllBinaryTiledLayer();
    }
    

    @override
    int getCellTypeFromMapCellTypeInt(int cellTypeId) {
        return super.getCellTypeFromMapCellTypeInt(cellTypeId);
    }
    

    @override
    GeographicMapCellType getCellTypeAt(covariant GeographicMapCellPosition cellPosition) {
        return super.getCellTypeAt(cellPosition);
    }
    

    @override
    BasicColor getForegroundBasicColor() {
        return super.getForegroundBasicColor();
    }
    

    @override
    BasicColor getBackgroundBasicColor() {
        return super.getBackgroundBasicColor();
    }
}

