/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2006 AllBinary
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
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfo.dart';

class PathFindingNodeCost extends PathFindingNode implements Comparable {
    static final List<List<PathFindingNodeCost?>?> NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = List<List<PathFindingNodeCost?>>.generate(0, (_) => List<PathFindingNodeCost?>.filled(0, null));
    late CommonSeps commonSeps;
    late PathFindingNodeCostInfo pathFindingNodeCostInfoP;

    // Java field initializers run after the base constructor
    void initFieldsPathFindingNodeCost() {
    this.commonSeps = CommonSeps.getInstance();
    
    }
    

    PathFindingNodeCost(dynamic parent, dynamic geographicMapCellPosition, PathFindingNodeCostInfo pathFindingNodeCostInfo) : super(parent, geographicMapCellPosition) {
        this.initFieldsPathFindingNodeCost();
        
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
        if (this.geographicMapCellPosition == null) {
            throw JException('Exception', "No GeographicMapCellPosition");
        }
        if (this.getPathFindingNodeCostInfo() == null) {
            throw JException('Exception', "No PathFindingNodeCostInfo");
        }
    }
    

    PathFindingNodeCostInfo getPathFindingNodeCostInfo() {
        return this.pathFindingNodeCostInfoP;
    }
    

    void setPathFindingNodeCostInfo(PathFindingNodeCostInfo pathFindingNodeCostInfo) {
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
    }
    

    @override
    int compareTo(covariant PathFindingNodeCost pathFindingNodeCost) {
        return this.pathFindingNodeCostInfoP.compareTo(pathFindingNodeCost.pathFindingNodeCostInfoP);
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(jClassName(this));
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP);
        stringBuffer.append(this.getPathFindingNodeCostInfo().toString());
        stringBuffer.append(" Path: ");
        stringBuffer.append(this.geographicMapCellPosition.toString());
        PathFindingNode pathFindingNode = (this.parent as PathFindingNode);
        while (pathFindingNode != null) {
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString());
            stringBuffer.append(this.commonSeps.SPACE);
            pathFindingNode = (pathFindingNode.parent as PathFindingNode);
        }
        return stringBuffer.toString();
    }
}

