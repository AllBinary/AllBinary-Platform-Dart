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
// package org.allbinary.media.graphics.geography.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgressBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';

class GeographicMapCellHistoryProgress extends GeographicMapCellHistoryProgressBase {
    late List<int> totalVisitedArray;
    late List<GeographicMapCellHistory?> geographicMapCellHistoryArray;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellHistoryProgress() {
    this.totalVisitedArray = NullUtil.getInstance().NULL_INT_ARRAY;
    this.geographicMapCellHistoryArray = GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY;
    }
    

    GeographicMapCellHistoryProgress(List<GeographicMapCellHistory?> geographicMapCellHistoryArray) {
        this.initFieldsGeographicMapCellHistoryProgress();
        this.geographicMapCellHistoryArray = geographicMapCellHistoryArray;
        this.init();
    }
    

    @override
    void init() {
        this.totalVisitedArray = List<int>.filled(this.geographicMapCellHistoryArray.length, 0);
    }
    

    @override
    bool isAnyProgress() {
        bool isProgressing = false;
        int size = this.geographicMapCellHistoryArray.length;
        int currentTotalVisited = 0;
        int totalVisited = 0;
        for (int index = 0; index < size; index++) {
            totalVisited = this.geographicMapCellHistoryArray[index]!.getTotalVisited();
            currentTotalVisited = this.totalVisitedArray[index];
            if (currentTotalVisited < totalVisited) {
                isProgressing = true;
                this.totalVisitedArray[index] = totalVisited;
            }
        }
        return isProgressing;
    }
}

