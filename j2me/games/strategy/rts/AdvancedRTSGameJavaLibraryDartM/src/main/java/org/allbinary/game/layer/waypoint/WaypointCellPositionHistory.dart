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
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';

class WaypointCellPositionHistory {
    static final WaypointCellPositionHistory SINGLETON = WaypointCellPositionHistory();
    late BasicArrayList positionList;
    late BasicArrayList layerList;

    // Java field initializers run after the base constructor
    void initFieldsWaypointCellPositionHistory() {
    this.positionList = BasicArrayListD();
    this.layerList = BasicArrayListD();
    }

    WaypointCellPositionHistory() {
        this.initFieldsWaypointCellPositionHistory();
    }
    

    static WaypointCellPositionHistory getInstance() {
        return WaypointCellPositionHistory.SINGLETON;
    }
    

    void add(CellPosition cellPosition, AllBinaryLayer layerInterface) {
        this.positionList.add(cellPosition);
        this.layerList.add(layerInterface);
    }
    

    void addList(BasicArrayList list, AllBinaryLayer layerInterface) {
        for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
            this.add((list.get(index) as CellPosition), layerInterface);
        }
    }
    

    void remove(CellPosition cellPosition) {
        int index = this.positionList.indexOf(cellPosition);
        if (index >= 0) {
            this.positionList.removeAt(index);
            this.layerList.removeAt(index);
        }
    }
    

    void removeLayer(AllBinaryLayer layerInterface) {
        int index = 0;
        while (index != -1) {
            index = this.layerList.indexOf(layerInterface);
            if (index >= 0) {
                this.positionList.removeAt(index);
                this.layerList.removeAt(index);
            }
        }
    }
    

    void clear() {
        this.positionList.clear();
        this.layerList.clear();
    }
    

    bool isCellPositionWithDrop(CellPosition cellPosition) {
        return this.positionList.contains(cellPosition);
    }
    

    bool anyCellPositionWithDrop(BasicArrayList list) {
        for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
            if (this.isCellPositionWithDrop((list.get(index) as CellPosition))) {
                return true;
            }
        }
        return false;
    }
    

    AllBinaryLayer getLayerInterface(CellPosition cellPosition) {
        int index = this.positionList.indexOf(cellPosition);
        if (index >= 0) {
            return (this.layerList.get(index) as AllBinaryLayer);
        } else {
            return AllBinaryLayer.NULL_ALLBINARY_LAYER;
        }
    }
}

