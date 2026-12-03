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
// package org.allbinary.media.graphics.geography.map.topview

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/HashtableUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/topview/BasicTopViewGeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/topview/BasicTopViewGeographicMapStrings.dart';

class BasicTopViewGeographicMapCellTypeFactory extends GeographicMapCellTypeFactory {
    late BasicTopViewGeographicMapCellType BLOCK_CELL_TYPE;
    late BasicTopViewGeographicMapCellType OFF_MAP_CELL_TYPE;
    late BasicTopViewGeographicMapCellType FLOOR_CELL_TYPE;
    late BasicTopViewGeographicMapCellType DOOR_CELL_TYPE;
    late BasicTopViewGeographicMapCellType STAIRS_UP_CELL_TYPE;
    late BasicTopViewGeographicMapCellType STAIRS_DOWN_CELL_TYPE;
    late BasicTopViewGeographicMapCellType OTHER_CELL_TYPE;
    int maxTileId = 0;

    // Java field initializers run after the base constructor
    void initFieldsBasicTopViewGeographicMapCellTypeFactory() {
    
    
    
    
    
    
    
    
    }
    

    BasicTopViewGeographicMapCellTypeFactory(ABHashtable tileTypeToTileIdsMap, int maxTileId) {
        this.initFieldsBasicTopViewGeographicMapCellTypeFactory();
        final CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        this.maxTileId = maxTileId;
        final BasicTopViewGeographicMapStrings basicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings.getInstance();
        final GeographicMapCellTypeFactory geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
        final List<GeographicMapCellType?> geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray();
        int type = 0;
        if (geographicMapCellTypeArray[type] == null) {
            RaceTrackGeographicMapCellType(CommonStrings.getInstance().UNKNOWN, type, 999, 0);
        } else {
        }
        BasicTopViewGeographicMapCellType BLOCK_CELL_TYPE = BasicTopViewGeographicMapCellType.createType(basicTopViewGeographicMapStrings.DEFAULT, 1, 1);
        BasicTopViewGeographicMapCellType OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType FLOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType DOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType OTHER_CELL_TYPE = BLOCK_CELL_TYPE;
        final List<Object?> keyArray = HashtableUtil.getInstance().getKeysAsArray(tileTypeToTileIdsMap);
        final int size = keyArray.length;
        late BasicArrayList idsWithTypeList;
        late String key;
        late BasicTopViewGeographicMapCellType basicPlatormGeographicMapCellType;
        for (int index = 0; index < size; index++) {
            key = (keyArray[index]! as String);
            idsWithTypeList = (tileTypeToTileIdsMap.get(key) as BasicArrayList);
            if ((key == basicTopViewGeographicMapStrings.WALL)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000);
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.OFF_MAP)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001);
                OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.FLOOR)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1);
                FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.DOOR)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1);
                DOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.STAIRS_UP)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1);
                STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.STAIRS_DOWN)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1);
                STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.OTHER)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1);
                OTHER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE;
        this.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE;
        this.DOOR_CELL_TYPE = DOOR_CELL_TYPE;
        this.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE;
        this.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE;
        this.OTHER_CELL_TYPE = OTHER_CELL_TYPE;
        type = (this.maxTileId - 1) as int;
        if (geographicMapCellTypeArray[type] == null) {
            RaceTrackGeographicMapCellType(commonStrings.START, type, 1, 0);
        } else {
        }
        type = (this.maxTileId - 2) as int;
        if (geographicMapCellTypeArray[type] == null) {
            RaceTrackGeographicMapCellType(commonStrings.START, type, 1, 0);
        } else {
        }
    }
    

    @override
    int getStartType() {
        return (this.maxTileId - 1) as int;
    }
    

    @override
    int getEndType() {
        return (this.maxTileId - 2) as int;
    }
    

    @override
    int getEmptyType() {
        return this.FLOOR_CELL_TYPE.getTypes()[0];
    }
    

    @override
    bool isPath(covariant GeographicMapCellType cellType) {
        if (this.FLOOR_CELL_TYPE.isType(cellType)) {
            return true;
        }
        return false;
    }
    

    @override
    String toString() {
        return StringMaker().append("key: WALL/BLOCK_CELL_TYPE: ").append(this.BLOCK_CELL_TYPE.toString()).append("key: FLOOR_CELL_TYPE: ").append(this.FLOOR_CELL_TYPE.toString()).append("key: OTHER_CELL_TYPE: ").append(this.OTHER_CELL_TYPE.toString()).append("key: OFF_MAP_CELL_TYPE: ").append(this.OFF_MAP_CELL_TYPE.toString()).append("key: DOOR_CELL_TYPE: ").append(this.DOOR_CELL_TYPE.toString()).append("key: STAIRS_DOWN_CELL_TYPE: ").append(this.STAIRS_DOWN_CELL_TYPE.toString()).append("key: STAIRS_UP_CELL_TYPE: ").append(this.STAIRS_UP_CELL_TYPE.toString()).toString();
    }
}

