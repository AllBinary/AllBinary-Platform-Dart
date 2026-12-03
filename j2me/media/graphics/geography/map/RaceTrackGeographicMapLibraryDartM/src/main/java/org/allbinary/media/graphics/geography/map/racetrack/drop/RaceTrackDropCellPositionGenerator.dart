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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/NullRaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.dart';
import 'package:allbinary/org/allbinary/time/GameTickTimeDelayHelperFactory.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';

class RaceTrackDropCellPositionGenerator extends BaseDropCellPositionGenerator {
    late BasicArrayList list;
    late TimeDelayHelper timeDelayHelper;
    int STRAIGHTAWAY = 0;
    late RaceTrackGeographicMapInterface raceTrackGeographicMap;
    late GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
    late BasicArrayListUtil basicArrayListUtil;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackDropCellPositionGenerator() {
    this.list = BasicArrayListD();
    
    this.STRAIGHTAWAY = 4;
    this.raceTrackGeographicMap = NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP;
    this.raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    }
    

    RaceTrackDropCellPositionGenerator() {
        this.initFieldsRaceTrackDropCellPositionGenerator();
        this.timeDelayHelper = TimeDelayHelper(10000);
    }
    

    void init() {
        this.list.clear();
    }
    

    @override
    bool isDropAllowedAt(covariant GeographicMapCellPosition geographicMapCellPosition) {
        final RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = (this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition) as RaceTrackGeographicMapCellType);
        final RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = (this.raceTrackGeographicMapCellTypeFactory as RaceTrackGeographicMapCellTypeFactory);
        if (raceTrackGeographicMapCellType == raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE || raceTrackGeographicMapCellType == raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE) {
            return true;
        }
        return false;
    }
    

    @override
    void update(covariant AllBinaryGameLayerManager allBinaryGameLayerManager, covariant BasicGeographicMap geographicMapInterface) {
        this.init();
        final BaseRaceTrackGeographicMap baseRaceTrackGeographicMap = ((geographicMapInterface as dynamic) as BaseRaceTrackGeographicMap);
        this.raceTrackGeographicMap = baseRaceTrackGeographicMap;
        this.raceTrackGeographicMapCellTypeFactory = (baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory() as RaceTrackGeographicMapCellTypeFactory);
        final GeographicMapCellHistory roadGeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance();
        final BasicArrayList trackedList = roadGeographicMapCellHistory.getTracked();
        late GeographicMapCellPosition geographicMapCellPosition;
        final int lastIndex = trackedList.size() - 1;
        int total = 0;
        int ahead = 0;
        for (int index = lastIndex; index > 0; index--) {
            geographicMapCellPosition = (trackedList.get(index) as GeographicMapCellPosition);
            total = 0;
            ahead = index;
            while (this.isDropAllowedAt((trackedList.get(ahead) as GeographicMapCellPosition))) {
                total++;
                if (total > this.STRAIGHTAWAY) {
                    this.list.add(geographicMapCellPosition);
                    break;
                }
                ahead++;
                if (ahead > lastIndex) {
                    break;
                }
            }
        }
        int size = this.list.size();
        for (int index = size - 1; index >= 0; index--) {
            this.drop(allBinaryGameLayerManager, index);
        }
    }
    

    @override
    void processTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
        if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)) {
            int index = this.basicArrayListUtil.getRandomIndex(this.list);
            this.drop(allBinaryLayerManager, index);
        }
    }
    

    void drop(AllBinaryLayerManager allBinaryLayerManager, int index) {
        throw JException('Exception', CommonStrings.getInstance().NOT_IMPLEMENTED);
    }
}

