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
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypes.dart';

class RaceTrackGeographicMapCellTypeFactory extends GeographicMapCellTypeFactory {
    static final RaceTrackGeographicMapCellTypeFactory instanceC = RaceTrackGeographicMapCellTypeFactory();
    late GeographicMapCellType EMPTY_CELL_TYPE;
    late GeographicMapCellType EASY_CELL_TYPE;
    late RaceTrackGeographicMapCellType BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
    late RaceTrackGeographicMapCellType BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
    late RaceTrackGeographicMapCellType TOP_LEFT_TURN_ROAD_CELL_TYPE;
    late RaceTrackGeographicMapCellType TOP_RIGHT_TURN_ROAD_CELL_TYPE;
    late RaceTrackGeographicMapCellType HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
    late RaceTrackGeographicMapCellType VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
    late RaceTrackGeographicMapCellType START_LINE_ROAD_CELL_TYPE;
    late RaceTrackGeographicMapCellType DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
    late GeographicMapCellType FINISH_LINE_ROAD_CELL_TYPE;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackGeographicMapCellTypeFactory() {
    this.EMPTY_CELL_TYPE = GeographicMapCellType(0, -1);
    this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
    
    
    
    
    
    
    
    
    this.FINISH_LINE_ROAD_CELL_TYPE = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE;
    }
    

    static RaceTrackGeographicMapCellTypeFactory getInstance() {
        return RaceTrackGeographicMapCellTypeFactory.instanceC;
    }
    

    RaceTrackGeographicMapCellTypeFactory() {
        this.initFieldsRaceTrackGeographicMapCellTypeFactory();
        final RaceTrackGeographicMapCellTypes raceTrackGeographicMapCellTypes = RaceTrackGeographicMapCellTypes.getInstance();
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE;
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE;
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
        this.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE;
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
    }
    

    @override
    int getStartType() {
        return this.START_LINE_ROAD_CELL_TYPE.getType();
    }
    

    @override
    int getEndType() {
        return this.FINISH_LINE_ROAD_CELL_TYPE.getType();
    }
    

    @override
    int getEmptyType() {
        return this.EMPTY_CELL_TYPE.getType();
    }
    

    @override
    bool isPath(covariant GeographicMapCellType cellType) {
        if (!identical(cellType, this.EMPTY_CELL_TYPE) && !identical(cellType, this.EASY_CELL_TYPE)) {
            return true;
        }
        return false;
    }
}

