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
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoData.dart';

class PathFindingNodeCostInfo implements Comparable {
    late PathFindingNodeCostInfoData pathFindingNodeCostInfoData;
    int costFromStartP = 0;
    int costToEndP = 0;
    int totalCostP = 0;

    // Java field initializers run after the base constructor
    void initFieldsPathFindingNodeCostInfo() {
    this.pathFindingNodeCostInfoData = PathFindingNodeCostInfoData.getInstance();
    
    
    this.totalCostP = 0;
    }
    

    PathFindingNodeCostInfo(int costFromStart, int costToGoal) {
        this.initFieldsPathFindingNodeCostInfo();
        this.costFromStartP = costFromStart;
        this.costToEndP = costToGoal;
        this.setCalculatedTotalCost();
    }
    

    void setCostToEnd(int costToEnd) {
        this.costToEndP = costToEnd;
    }
    

    void setTotalCost(int totalCost) {
        this.totalCostP = totalCost;
    }
    

    void setCalculatedTotalCost() {
        this.totalCostP = (this.costFromStartP + this.costToEndP) as int;
        if (this.totalCostP > this.pathFindingNodeCostInfoData.MAX_NODE_COST) {
            throw JException('Exception', "Max Cost Exceeded");
        }
    }
    

    void setCostFromStart(int cost) {
        this.costFromStartP = cost;
    }
    

    void addCostFromStart(int cost) {
        this.costFromStartP += (cost) as int;
    }
    

    @override
    int compareTo(covariant PathFindingNodeCostInfo pathFindingNodeCostInfo) {
        if (this.totalCostP < pathFindingNodeCostInfo.totalCostP) {
            return -1;
        } else if (this.totalCostP > pathFindingNodeCostInfo.totalCostP) {
            return 1;
        }
        return 0;
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(jClassName(this));
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP);
        stringBuffer.append("CostFromStart: ");
        stringBuffer.appendlong(this.costFromStartP);
        stringBuffer.append(" CostToEnd: ");
        stringBuffer.appendlong(this.costToEndP);
        stringBuffer.append(" TotalCost: ");
        stringBuffer.appendlong(this.totalCostP);
        return stringBuffer.toString();
    }
}

