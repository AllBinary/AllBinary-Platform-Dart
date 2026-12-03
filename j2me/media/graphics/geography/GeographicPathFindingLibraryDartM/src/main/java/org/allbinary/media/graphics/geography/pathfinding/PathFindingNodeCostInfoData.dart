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

class PathFindingNodeCostInfoData {
    static final PathFindingNodeCostInfoData instance = PathFindingNodeCostInfoData();
    int MAX_TOTAL_COST = 0;
    int MAX_NODE_COST = 0;

    // Java field initializers run after the base constructor
    void initFieldsPathFindingNodeCostInfoData() {
    this.MAX_TOTAL_COST = Integer.MAX_VALUE;
    this.MAX_NODE_COST = Integer.MAX_VALUE ~/ 10000;
    }
    

    static PathFindingNodeCostInfoData getInstance() {
        return PathFindingNodeCostInfoData.instance;
    }
    

    PathFindingNodeCostInfoData() {
        this.initFieldsPathFindingNodeCostInfoData();
    }
}

