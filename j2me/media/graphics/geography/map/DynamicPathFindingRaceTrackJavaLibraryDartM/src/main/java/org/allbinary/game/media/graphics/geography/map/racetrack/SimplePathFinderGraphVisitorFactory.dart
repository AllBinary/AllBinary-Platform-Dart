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
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorFactoryBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase.dart';
import 'package:allbinary/org/allbinary/game/media/graphics/geography/map/racetrack/BasePathFinderGraphVisitor.dart';

class SimplePathFinderGraphVisitorFactory extends PathFinderGraphVisitorFactoryBase {
    int edgeMinimum = 0;
    int minPathWeight = 0;
    int maxPathWeight = 0;

    // Java field initializers run after the base constructor
    void initFieldsSimplePathFinderGraphVisitorFactory() {
    
    
    
    }
    

    SimplePathFinderGraphVisitorFactory(int edgeMinimum, int minPathWeight, int maxPathWeight) {
        this.initFieldsSimplePathFinderGraphVisitorFactory();
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
    }
    

    PathFinderGraphVisitorBase getInstance1(BasicGeographicMap geographicMapInterface) {
        return BasePathFinderGraphVisitor(geographicMapInterface, this.edgeMinimum, this.minPathWeight, this.maxPathWeight);
    }
}

