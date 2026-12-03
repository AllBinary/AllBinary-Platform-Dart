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
// package org.allbinary.media.graphics.geography.map.platform

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Enumeration.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/EnumerationUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/platform/BasicPlatormGeographicMapCellType.dart';

class BasicPlatormGeographicMapCellTypeFactory extends GeographicMapCellTypeFactory {
    late EnumerationUtil enumerationUtil;
    late BasicPlatormGeographicMapCellType BLOCK_CELL_TYPE;
    late BasicPlatormGeographicMapCellType JUMP_THRU_CELL_TYPE;
    late BasicPlatormGeographicMapCellType LADDER_CELL_TYPE;
    int maxTileId = 0;

    // Java field initializers run after the base constructor
    void initFieldsBasicPlatormGeographicMapCellTypeFactory() {
    this.enumerationUtil = EnumerationUtil.getInstance();
    
    
    
    
    }
    

    BasicPlatormGeographicMapCellTypeFactory(ABHashtable tileTypeToTileIdsMap, int maxTileId) {
        this.initFieldsBasicPlatormGeographicMapCellTypeFactory();
        final CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT);
        this.maxTileId = maxTileId;
        GeographicMapCellType(0, 0);
        BasicPlatormGeographicMapCellType BLOCK_CELL_TYPE = BasicPlatormGeographicMapCellType.createType(1);
        BasicPlatormGeographicMapCellType JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicPlatormGeographicMapCellType LADDER_CELL_TYPE = BLOCK_CELL_TYPE;
        final String PLATFORM = "Platform";
        final String JUMP_TRHU = "JumpThru";
        final String LADDER = "Ladder";
        final Enumeration enumeration = tileTypeToTileIdsMap.keys();
        late BasicArrayList idsWithTypeList;
        late String key;
        late BasicPlatormGeographicMapCellType basicPlatormGeographicMapCellType;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            key = (this.enumerationUtil.nextElement(enumeration) as String);
            this.logUtil.putF(key, this, commonStrings.INIT);
            idsWithTypeList = (tileTypeToTileIdsMap.get(key) as BasicArrayList);
            basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType(idsWithTypeList);
            if ((key == PLATFORM)) {
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if ((key == JUMP_TRHU)) {
                JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if ((key == LADDER)) {
                LADDER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE;
        this.LADDER_CELL_TYPE = LADDER_CELL_TYPE;
        GeographicMapCellType(this.maxTileId - 1, 0);
        GeographicMapCellType(this.maxTileId - 2, 0);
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
        return 0;
    }
    

    @override
    bool isPath(covariant GeographicMapCellType cellType) {
        if (cellType.getType() == 0) {
            return true;
        }
        return false;
    }
}

