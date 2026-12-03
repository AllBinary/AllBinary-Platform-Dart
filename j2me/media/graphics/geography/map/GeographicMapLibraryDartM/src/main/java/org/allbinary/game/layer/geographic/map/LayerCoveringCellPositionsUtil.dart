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
// package org.allbinary.game.layer.geographic.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/CellPositionsUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';

class LayerCoveringCellPositionsUtil {
    static final LayerCoveringCellPositionsUtil instance = LayerCoveringCellPositionsUtil();
    late CellPositionsUtil cellPositionsUtil;

    // Java field initializers run after the base constructor
    void initFieldsLayerCoveringCellPositionsUtil() {
    this.cellPositionsUtil = CellPositionsUtil.getInstance();
    }

    LayerCoveringCellPositionsUtil() {
        this.initFieldsLayerCoveringCellPositionsUtil();
    }
    

    static LayerCoveringCellPositionsUtil getInstance() {
        return LayerCoveringCellPositionsUtil.instance;
    }
    

    BasicArrayList getAllXY(BasicGeographicMap geographicMapInterface, AllBinaryLayer layerInterface, int x, int y, BasicArrayList reusableList) {
        final GeographicMapCellPosition topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
        return this.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList);
    }
    

    BasicArrayList getAll(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition topLeftGeographicMapCellPosition, AllBinaryLayer layerInterface, BasicArrayList reusableList) {
        reusableList.clear();
        int columns = layerInterface.getWidth() ~/ geographicMapInterface.getAllBinaryTiledLayer().getCellWidth();
        int rows = layerInterface.getHeight() ~/ geographicMapInterface.getAllBinaryTiledLayer().getCellHeight();
        if (columns == 0) {
            columns = 1;
        }
        if (rows == 0) {
            rows = 1;
        }
        return this.cellPositionsUtil.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList);
    }
}

