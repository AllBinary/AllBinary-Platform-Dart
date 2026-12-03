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
import 'package:allbinary/org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.dart';
import 'package:allbinary/org/allbinary/direction/Direction.dart';
import 'package:allbinary/org/allbinary/direction/DirectionFactory.dart';
import 'package:allbinary/org/allbinary/game/terrain/BasicTerrainInfo.dart';
import 'package:allbinary/org/allbinary/game/terrain/TerrainEvent.dart';
import 'package:allbinary/org/allbinary/game/terrain/TerrainEventCircularStaticPool.dart';
import 'package:allbinary/org/allbinary/game/terrain/TerrainEventHandler.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/math/AngleFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/TopViewCharacterBehavior.dart';

class NonPlayerTopViewCharacterBehavior extends TopViewCharacterBehavior {
    late MultiGeographicMapBehavior geographicMapBehavior;
    late BasicTerrainInfo CLIFF;

    // Java field initializers run after the base constructor
    void initFieldsNonPlayerTopViewCharacterBehavior() {
    this.geographicMapBehavior = MultiGeographicMapBehavior();
    this.CLIFF = BasicTerrainInfo(AngleFactory.getInstance().DOWN);
    }

    NonPlayerTopViewCharacterBehavior() {
        this.initFieldsNonPlayerTopViewCharacterBehavior();
    }
    

    @override
    void terrainEvent([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone, dynamic p5 = jnone, dynamic p6 = jnone]) {
        if (!identical(p6, jnone) && p0 is AllBinaryLayer && p1 is Direction && p2 is int && p3 is int && jIsList(p4) && jIsList(p5) && p6 is GeographicMapCellPosition) {
            this.terrainEvent$7(p0, p1, p2, p3, p4, p5, p6);
            return;
        }
        if (!identical(p5, jnone) && identical(p6, jnone) && p0 is AllBinaryLayer && p1 is Direction && p2 is int && p3 is int && jIsList(p4) && p5 is GeographicMapCellPosition) {
            this.terrainEvent$6(p0, p1, p2, p3, p4, p5);
            return;
        }
        throw JException('NoSuchMethodError', 'terrainEvent');
    }

    dynamic terrainEvent$6(covariant dynamic p0, covariant dynamic p1, covariant dynamic p2, covariant dynamic p3, covariant dynamic p4, covariant dynamic p5) {
        return super.terrainEvent(p0, p1, p2, p3, p4, p5);
    }

    void terrainEvent$7(AllBinaryLayer layer, Direction direction, int x, int y, List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition) {
        final int maxColumns = geographicMapInterfaceArray[0]!.getAllBinaryTiledLayer().getColumns();
        if (geographicMapCellPosition.getColumn() > 0 && geographicMapCellPosition.getColumn() < maxColumns) {
            GeographicMapCellPosition nextTerrainGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            final BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterfaceArray[0]!.getGeographicMapCellPositionFactory();
            if (direction == DirectionFactory.getInstance().LEFT) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt((geographicMapCellPosition.getColumn() - 1).toInt(), geographicMapCellPosition.getRow());
            } else if (direction == DirectionFactory.getInstance().RIGHT) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt((geographicMapCellPosition.getColumn() + 1).toInt(), geographicMapCellPosition.getRow());
            }
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition);
            final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                final TerrainEvent terrainEvent = TerrainEventCircularStaticPool.getInstance().getNext(this.CLIFF);
                TerrainEventHandler.getInstance1(layer).fireEvent(terrainEvent);
            }
        }
    }
    

    @override
    void terrainMove(covariant AllBinaryLayer layer, covariant List<BasicGeographicMap?> geographicMapInterfaceArray, int x, int y) {
        layer.moveDXY(x, y);
    }
}

