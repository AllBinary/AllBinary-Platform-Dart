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
import 'package:allbinary/org/allbinary/game/identification/GroupCommonFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/direction/Direction.dart';
import 'package:allbinary/org/allbinary/direction/DirectionFactory.dart';
import 'package:allbinary/org/allbinary/game/identification/BasicGroupFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionGeneratorInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/drop/RaceTrackDropCellPositionGenerator.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/drop/RaceTrackAdjacentDropLayerFactory.dart';

class RaceTrackAdjacentDropCellPositionGenerator extends RaceTrackDropCellPositionGenerator {
    static RaceTrackAdjacentDropCellPositionGenerator SINGLETON = RaceTrackAdjacentDropCellPositionGenerator();
    late LayerCoveringCellPositionsUtil layerCoveringCellPositionsUtil;
    late GroupCommonFactory groupCommonFactory;
    late List<GeographicMapCellPosition?> surroundingCellPositions;
    late ABHashtable hashtable;
    late GeographicMapDirectionUtil geographicMapDirectionUtil;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackAdjacentDropCellPositionGenerator() {
    this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance();
    this.groupCommonFactory = GroupCommonFactory.getInstance();
    this.surroundingCellPositions = List<GeographicMapCellPosition?>.filled(4, null);
    this.hashtable = StdUtil.getInstance().createHashtable();
    this.geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance();
    }
    

    static DropCellPositionGeneratorInterface getInstance() {
        return RaceTrackAdjacentDropCellPositionGenerator.SINGLETON;
    }
    

    RaceTrackAdjacentDropCellPositionGenerator() {
        this.initFieldsRaceTrackAdjacentDropCellPositionGenerator();
    }
    

    GeographicMapCellPosition getFirstNonRoadAdjacentCellPosition(int column, int row) {
        GeographicMapCellPosition nonRoadGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        final BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory();
        this.surroundingCellPositions[0] = geographicMapCellPositionFactory.getAt(column, row - 1);
        this.surroundingCellPositions[1] = geographicMapCellPositionFactory.getAt(column, row + 1);
        this.surroundingCellPositions[2] = geographicMapCellPositionFactory.getAt(column - 1, row);
        this.surroundingCellPositions[3] = geographicMapCellPositionFactory.getAt(column + 1, row);
        final BaseRaceTrackGeographicMap baseRaceTrackGeographicMap = (this.raceTrackGeographicMap as BaseRaceTrackGeographicMap);
        final RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = (baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory() as RaceTrackGeographicMapCellTypeFactory);
        late GeographicMapCellPosition geographicMapCellPosition;
        late RaceTrackGeographicMapCellType raceTrackGeographicMapCellType;
        for (int index = this.surroundingCellPositions.length; --index >= 0; ) {
            geographicMapCellPosition = this.surroundingCellPositions[index]!;
            raceTrackGeographicMapCellType = (this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition) as RaceTrackGeographicMapCellType);
            if (!raceTrackGeographicMapCellTypeFactory.isPath(raceTrackGeographicMapCellType)) {
                nonRoadGeographicMapCellPosition = geographicMapCellPosition;
                break;
            }
        }
        return nonRoadGeographicMapCellPosition;
    }
    

    @override
    void update(covariant AllBinaryGameLayerManager allBinaryGameLayerManager, covariant BasicGeographicMap geographicMapInterface) {
        this.hashtable.put(AllBinaryGameLayerManager.ID, allBinaryGameLayerManager);
        super.update(allBinaryGameLayerManager, geographicMapInterface);
    }
    

    @override
    void drop(covariant AllBinaryLayerManager allBinaryLayerManager, int index) {
        final GeographicMapCellPosition geographicMapCellPosition = (this.list.get(index) as GeographicMapCellPosition);
        final GeographicMapCellPosition randomGeographicMapCellPosition = this.getFirstNonRoadAdjacentCellPosition(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow());
        if (randomGeographicMapCellPosition == null) {
            return;
        }
        final DropCellPositionHistory dropCellPositionHistory = DropCellPositionHistory.getInstance();
        if (!dropCellPositionHistory.isCellPositionWithDrop(geographicMapCellPosition)) {
            final Direction direction = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition(randomGeographicMapCellPosition, geographicMapCellPosition);
            final dynamic objectCanBeNull = this.hashtable.get(this.groupCommonFactory.ID);
            if (objectCanBeNull != null) {
            } else {
                this.hashtable.put(this.groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY);
            }
            this.hashtable.put(DirectionFactory.getInstance().NAME, direction);
            final GPoint point = randomGeographicMapCellPosition.getPoint();
            final int x = point.getX();
            final int y = point.getY();
            final int z = point.getZ();
            final AllBinaryLayer layerInterface = RaceTrackAdjacentDropLayerFactory.getInstance().getRandomInstance().getNextInstance(this.hashtable, x, y, z);
            final BaseRaceTrackGeographicMap baseRaceTrackGeographicMap = (this.raceTrackGeographicMap as BaseRaceTrackGeographicMap);
            final BasicArrayList list = this.layerCoveringCellPositionsUtil.getAll(baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, BasicArrayListD());
            if (dropCellPositionHistory.anyCellPositionWithDrop(list)) {
                return;
            }
            late GeographicMapCellType geographicMapCellType;
            for (int index2 = list.size(); --index2 >= 0; ) {
                geographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt((list.get(index2) as GeographicMapCellPosition));
                if (this.raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                    return;
                }
            }
            dropCellPositionHistory.addAll(list, layerInterface);
            allBinaryLayerManager.append(layerInterface);
        }
    }
}

