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
// package org.allbinary.media.graphics.geography.pathfinding

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/MultipassState.dart';

class GeographicPathFinderBase {
    static final GeographicPathFinderBase NULL_GEOGRAPHIC_PATH_FINDER_BASE = GeographicPathFinderBase();
    late CommonStrings commonStrings;

    // Java field initializers run after the base constructor
    void initFieldsGeographicPathFinderBase() {
    this.commonStrings = CommonStrings.getInstance();
    }

    GeographicPathFinderBase() {
        this.initFieldsGeographicPathFinderBase();
    }
    

    BasicArrayList searchTotalPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths) {
        throw JException('RuntimeException', '');
    }
    

    BasicArrayList searchTotalPathN(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths, MultipassState multipassState) {
        throw JException('RuntimeException', '');
    }
}

