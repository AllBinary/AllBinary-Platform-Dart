/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/CircularIndexUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/CellPositionsUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/GeographicMapCellPositionAreaBase.dart';

class GeographicMapCellPositionArea extends GeographicMapCellPositionAreaBase {
    late CellPositionsUtil cellPositionsUtil;
    late LayerCoveringCellPositionsUtil layerCoveringCellPositionsUtil;
    late BasicArrayList reusableOccupyingGeographicMapCellPositionList;
    late BasicArrayList reusableSurroundingGeographicMapCellPositionList;
    late CircularIndexUtil surroundingCircularIndexUtil;
    late AllBinaryLayer layerInterface;
    late BasicArrayList LIST;
    late BasicArrayList occupyingGeographicMapCellPositionList;
    late BasicArrayList surroundingGeographicMapCellPositionList;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellPositionArea() {
    this.cellPositionsUtil = CellPositionsUtil.getInstance();
    this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance();
    this.reusableOccupyingGeographicMapCellPositionList = BasicArrayListS(4);
    this.reusableSurroundingGeographicMapCellPositionList = BasicArrayListS(12);
    this.surroundingCircularIndexUtil = CircularIndexUtil.createInstance(0);
    
    this.LIST = BasicArrayListUtil.getInstance().getImmutableInstance();
    this.occupyingGeographicMapCellPositionList = this.LIST;
    this.surroundingGeographicMapCellPositionList = this.LIST;
    }
    

    GeographicMapCellPositionArea(AllBinaryLayer layerInterface) {
        this.initFieldsGeographicMapCellPositionArea();
        this.layerInterface = layerInterface;
    }
    

    @override
    void update(covariant BasicGeographicMap geographicMapInterface) {
        this.occupyingGeographicMapCellPositionList = this.layerCoveringCellPositionsUtil.getAllXY(geographicMapInterface, this.layerInterface, this.layerInterface.getXP(), this.layerInterface.getYP(), this.reusableOccupyingGeographicMapCellPositionList);
        this.surroundingGeographicMapCellPositionList = this.cellPositionsUtil.getAllSurrounding(geographicMapInterface, this.occupyingGeographicMapCellPositionList, this.reusableSurroundingGeographicMapCellPositionList);
        this.surroundingCircularIndexUtil.setSize(this.surroundingGeographicMapCellPositionList.size());
    }
    

    @override
    BasicArrayList getOccupyingGeographicMapCellPositionList() {
        return this.occupyingGeographicMapCellPositionList;
    }
    

    @override
    BasicArrayList getSurroundingGeographicMapCellPositionList() {
        return this.surroundingGeographicMapCellPositionList;
    }
    

    @override
    GeographicMapCellPosition getNextSurroundingGeographicMapCellPosition() {
        final GeographicMapCellPosition geographicMapCellPosition = (this.surroundingGeographicMapCellPositionList.get(this.surroundingCircularIndexUtil.getIndex()) as GeographicMapCellPosition);
        this.surroundingCircularIndexUtil.next();
        return geographicMapCellPosition;
    }
}

