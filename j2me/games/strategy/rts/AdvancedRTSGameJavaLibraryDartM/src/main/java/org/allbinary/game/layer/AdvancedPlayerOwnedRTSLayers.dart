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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/layer/PlayerOwnedRTSLayers.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayer.dart';

class AdvancedPlayerOwnedRTSLayers extends PlayerOwnedRTSLayers {
    late BasicArrayList unitsList;
    late BasicArrayList waypointsList;
    late BasicArrayList buildingList;
    late BasicArrayList baseList;
    late BasicArrayList garrisonList;
    late BasicArrayList houseList;
    late BasicArrayList labList;
    late BasicArrayList factoryList;

    // Java field initializers run after the base constructor
    void initFieldsAdvancedPlayerOwnedRTSLayers() {
    this.unitsList = BasicArrayListD();
    this.waypointsList = BasicArrayListD();
    this.buildingList = BasicArrayListD();
    this.baseList = BasicArrayListD();
    this.garrisonList = BasicArrayListD();
    this.houseList = BasicArrayListD();
    this.labList = BasicArrayListD();
    this.factoryList = BasicArrayListD();
    }

    AdvancedPlayerOwnedRTSLayers() {
        this.initFieldsAdvancedPlayerOwnedRTSLayers();
    }
    

    void addUnit(RTSLayer rtsLayer) {
        this.unitsList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addWaypoint(RTSLayer rtsLayer) {
        this.waypointsList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addBase(RTSLayer rtsLayer) {
        this.baseList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addGarrison(RTSLayer rtsLayer) {
        this.garrisonList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addHouse(RTSLayer rtsLayer) {
        this.houseList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addLab(RTSLayer rtsLayer) {
        this.labList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addFactory(RTSLayer rtsLayer) {
        this.factoryList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void removeUnit(AllBinaryGameLayer gameLayer) {
        this.unitsList.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
    }
    

    void removeWaypoint(AllBinaryGameLayer gameLayer) {
        this.waypointsList.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
    }
    

    BasicArrayList getUnitsList() {
        return this.unitsList;
    }
    

    BasicArrayList getWaypointsList() {
        return this.waypointsList;
    }
    

    BasicArrayList getBaseList() {
        return this.baseList;
    }
    

    BasicArrayList getGarrisonList() {
        return this.garrisonList;
    }
    

    BasicArrayList getHouseList() {
        return this.houseList;
    }
    

    BasicArrayList getLabList() {
        return this.labList;
    }
    

    BasicArrayList getFactoryList() {
        return this.factoryList;
    }
    

    int getTotalBuildings() {
        return (this.baseList.size() + this.garrisonList.size() + this.houseList.size() + this.labList.size() + this.factoryList.size()) as int;
    }
    

    void removeBuilding(AllBinaryGameLayer layerInterface) {
        this.buildingList.add(layerInterface);
        if (this.getBaseList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getFactoryList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getGarrisonList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getLabList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getHouseList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        }
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(super.toString());
        stringBuffer.append(" Bases: ");
        stringBuffer.appendint(this.getBaseList().size());
        stringBuffer.append(" Factory: ");
        stringBuffer.appendint(this.getFactoryList().size());
        stringBuffer.append(" Garrison: ");
        stringBuffer.appendint(this.getGarrisonList().size());
        stringBuffer.append(" Labs: ");
        stringBuffer.appendint(this.getLabList().size());
        stringBuffer.append(" Houses: ");
        stringBuffer.appendint(this.getHouseList().size());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.appendint(this.getWaypointsList().size());
        stringBuffer.append(" Units: ");
        stringBuffer.appendint(this.getUnitsList().size());
        return stringBuffer.toString();
    }
    

    BasicArrayList getBuildingList() {
        return this.buildingList;
    }
}

