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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/drop/DropLayerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/pickup/PickupLayerCircularStaticPool.dart';
import 'package:allbinary/org/allbinary/game/layer/pickup/RaceTrackPickupLayer.dart';
import 'package:allbinary/org/allbinary/game/rand/MyRandomFactory.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/drop/RaceTrackDropCellPositionGenerator.dart';

class RaceTrackRandomDropCellPositionGenerator extends RaceTrackDropCellPositionGenerator {
    static RaceTrackRandomDropCellPositionGenerator SINGLETON = RaceTrackRandomDropCellPositionGenerator();
    late MyRandomFactory myRandomFactory;
    int cellsPerRowOrColumn = 0;
    int totalCells = 0;
    late List<int> rowArray;
    late List<int> columnArray;
    int cellWidth = 0;
    int cellHeight = 0;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackRandomDropCellPositionGenerator() {
    this.myRandomFactory = MyRandomFactory.getInstance();
    this.cellsPerRowOrColumn = 3;
    this.totalCells = this.cellsPerRowOrColumn * this.cellsPerRowOrColumn;
    this.rowArray = <int>[0, 1, 2, 0, 1, 2, 0, 1, 2];
    this.columnArray = <int>[0, 0, 0, 1, 1, 1, 2, 2, 2];
    this.cellWidth = 0;
    this.cellHeight = 0;
    }
    

    static RaceTrackRandomDropCellPositionGenerator getInstance() {
        return RaceTrackRandomDropCellPositionGenerator.SINGLETON;
    }
    

    RaceTrackRandomDropCellPositionGenerator() {
        this.initFieldsRaceTrackRandomDropCellPositionGenerator();
    }
    

    @override
    void update(covariant AllBinaryGameLayerManager allBinaryGameLayerManager, covariant BasicGeographicMap geographicMapInterface) {
        super.update(allBinaryGameLayerManager, geographicMapInterface);
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.cellWidth = tiledLayer.getCellWidth() ~/ this.cellsPerRowOrColumn;
        this.cellHeight = tiledLayer.getCellHeight() ~/ this.cellsPerRowOrColumn;
    }
    

    @override
    void drop(covariant AllBinaryLayerManager allBinaryLayerManager, int index) {
        GeographicMapCellPosition geographicMapCellPosition = (this.list.get(index) as GeographicMapCellPosition);
        GPoint point = geographicMapCellPosition.getPoint();
        int randomCell = this.myRandomFactory.getAbsoluteNextInt(this.totalCells);
        int row = this.rowArray[randomCell];
        int column = this.columnArray[randomCell];
        int x = (point.getX() + (row * this.cellWidth)).toInt();
        int y = (point.getY() + (column * this.cellHeight)).toInt();
        PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactory = DropLayerFactory.getInstance().getRandomInstance();
        AllBinaryTiledLayer tiledLayer = this.raceTrackGeographicMap.getAllBinaryTiledLayer();
        RaceTrackPickupLayer pickupLayer = (PickupLayerCircularStaticPool.getInstance().getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, (tiledLayer.getZP() + 3).toInt()) as RaceTrackPickupLayer);
        pickupLayer.setTiledLayer(tiledLayer);
        allBinaryLayerManager.append(pickupLayer);
    }
}

