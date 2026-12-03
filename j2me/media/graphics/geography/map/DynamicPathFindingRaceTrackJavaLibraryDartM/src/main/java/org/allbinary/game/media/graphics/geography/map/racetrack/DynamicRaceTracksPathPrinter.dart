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
// package org.allbinary.game.media.graphics.geography.map.racetrack

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTracksPathPrinter.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathGenerator.dart';

class DynamicRaceTracksPathPrinter extends RaceTracksPathPrinter {
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsDynamicRaceTracksPathPrinter() {
    this.logUtil = LogUtil.getInstance();
    }

    DynamicRaceTracksPathPrinter() {
        this.initFieldsDynamicRaceTracksPathPrinter();
    }
    

    void printAllPaths(RaceTrackGeographicMapInterfaceFactoryInterface raceTrackGeographicMapInterfaceFactoryInterface, PathFindingInfo pathFindingInfo, int size) {
        try {
            for (int index = 0; index < size; index++) {
                BasicGeographicMap geographicMapInterface = raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance(SmallIntegerSingletonFactory.getInstance().getAt(index));
                BasicArrayList list = PathGenerator.getInstance().createList(geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance(), pathFindingInfo, 10);
                JSystem.println(jstr("Track " + jstr(index)));
                this.printPaths(list);
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
            }
        }
    }
}

