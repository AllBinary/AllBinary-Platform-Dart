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
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties.dart';

class RaceTrackInfo {
    late int id;
    late String name;
    late RaceTrackFrictionProperties raceTrackFrictionProperties;
    late BasicColor foregroundBasicColor;
    late BasicColor backgroundBasicColor;
    int qualifyTime = 0;
    int worstContinuePosition = 0;
    int totalLaps = 0;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackInfo() {
    
    
    
    
    
    
    
    
    }
    

    RaceTrackInfo(int id, String name, RaceTrackFrictionProperties raceTrackFrictionProperties, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor, int qualifyTime, int worstContinuePosition, int totalLaps) {
        this.initFieldsRaceTrackInfo();
        this.id = id;
        this.name = name;
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundBasicColor = foregroundBasicColor;
        this.qualifyTime = qualifyTime;
        this.worstContinuePosition = worstContinuePosition;
        this.totalLaps = totalLaps;
    }
    

    int getId() {
        return this.id;
    }
    

    void setId(int id) {
        this.id = id;
    }
    

    String getName() {
        return this.name;
    }
    

    void setName(String name) {
        this.name = name;
    }
    

    int getQualifyTime() {
        return this.qualifyTime;
    }
    

    void setQualifyTime(int qualifyTime) {
        this.qualifyTime = qualifyTime;
    }
    

    int getWorstContinuePosition() {
        return this.worstContinuePosition;
    }
    

    void setWorstContinuePosition(int worstContinuePosition) {
        this.worstContinuePosition = worstContinuePosition;
    }
    

    int getTotalLaps() {
        return this.totalLaps;
    }
    

    void setTotalLaps(int totalLaps) {
        this.totalLaps = totalLaps;
    }
    

    BasicColor getForegroundBasicColor() {
        return this.foregroundBasicColor;
    }
    

    void setForegroundBasicColor(BasicColor foregroundBasicColor) {
        this.foregroundBasicColor = foregroundBasicColor;
    }
    

    BasicColor getBackgroundBasicColor() {
        return this.backgroundBasicColor;
    }
    

    void setBackgroundBasicColor(BasicColor backgroundBasicColor) {
        this.backgroundBasicColor = backgroundBasicColor;
    }
    

    RaceTrackFrictionProperties getRaceTrackFrictionProperties() {
        return this.raceTrackFrictionProperties;
    }
    

    void setRaceTrackFrictionProperties(RaceTrackFrictionProperties raceTrackFrictionProperties) {
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
    }
}

