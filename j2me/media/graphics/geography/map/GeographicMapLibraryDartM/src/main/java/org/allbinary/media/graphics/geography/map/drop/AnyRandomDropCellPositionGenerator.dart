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
// package org.allbinary.media.graphics.geography.map.drop

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/rand/MyRandomFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator.dart';

class AnyRandomDropCellPositionGenerator extends BaseDropCellPositionGenerator {
    late BasicArrayList list;
    late Object geographicMapInterface;

    // Java field initializers run after the base constructor
    void initFieldsAnyRandomDropCellPositionGenerator() {
    this.list = BasicArrayListD();
    this.geographicMapInterface = NullUtil.getInstance().NULL_OBJECT;
    }

    AnyRandomDropCellPositionGenerator() {
        this.initFieldsAnyRandomDropCellPositionGenerator();
    }
    

    @override
    void update(covariant AllBinaryGameLayerManager allBinaryGameLayerManager, covariant BasicGeographicMap geographicMapInterface) {
        this.geographicMapInterface = geographicMapInterface;
        final BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        final MyRandomFactory randomFactory = MyRandomFactory.getInstance();
        final AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        final int total = tiledLayer.getColumns() * tiledLayer.getRows();
        int randomColumn = 0;
        int randomRow = 0;
        late GeographicMapCellPosition geographicMapCellPosition;
        for (int index = total; --index >= 0; ) {
            randomColumn = randomFactory.getAbsoluteNextInt(tiledLayer.getColumns());
            randomRow = randomFactory.getAbsoluteNextInt(tiledLayer.getRows());
            geographicMapCellPosition = basicGeographicMapCellPositionFactory.getAt(randomColumn, randomRow);
            if (this.isDropAllowedAt(geographicMapCellPosition)) {
                this.list.add(geographicMapCellPosition);
            }
        }
    }
    

    @override
    void processTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
    }
}

