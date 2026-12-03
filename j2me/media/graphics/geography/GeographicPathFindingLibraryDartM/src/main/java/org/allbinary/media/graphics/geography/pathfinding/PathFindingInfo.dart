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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfoInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/GeographicPathFinderBase.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.dart';

class PathFindingInfo implements PathFindingInfoInterface {
    static final PathFindingInfo NULL_PATH_FINDING_INFO = PathFindingInfo(PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance());
    late GeographicPathFinderBase pathFinder;
    late BasicArrayList startPathFindingNodeList;
    late BasicArrayList endPathFindingNodeList;
    late PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface;

    // Java field initializers run after the base constructor
    void initFieldsPathFindingInfo() {
    this.pathFinder = GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE;
    
    
    
    }
    

    PathFindingInfo(PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList) {
        this.initFieldsPathFindingInfo();
        this.pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface;
        this.startPathFindingNodeList = startPathFindingNodeList;
        this.endPathFindingNodeList = endPathFindingNodeList;
    }
    

    @override
    BasicArrayList getStartPathFindingNodeList() {
        return this.startPathFindingNodeList;
    }
    

    @override
    BasicArrayList getEndPathFindingNodeList() {
        return this.endPathFindingNodeList;
    }
    

    @override
    GeographicPathFinderBase getPathFinder() {
        return this.pathFinder;
    }
    

    void addStartPathFindingNode(PathFindingNode startPathFindingNode) {
        this.startPathFindingNodeList.add(startPathFindingNode);
    }
    

    void addEndPathFindingNode(PathFindingNode endPathFindingNode) {
        this.endPathFindingNodeList.add(endPathFindingNode);
    }
    

    void setPathFinder(GeographicPathFinderBase pathFinder) {
        this.pathFinder = pathFinder;
    }
    

    PathFindingNodeCostInfoFactoryBase getPathFindingNodeCostInfoFactoryInterface() {
        return this.pathFindingNodeCostInfoFactoryInterface;
    }
}

