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
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/CanvasStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/LinePathAnimation.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';

class PathAnimation extends Animation {
    late LogUtil logUtil;
    late LinePathAnimation linePathAnimation;
    late PathFindingLayerInterface pathFindingLayer;
    late AllBinaryGameLayerManager allBinaryGameLayerManagerP;
    late BasicColor startColor;
    late BasicColor middleColor;
    late BasicColor endColor;

    // Java field initializers run after the base constructor
    void initFieldsPathAnimation() {
    this.logUtil = LogUtil.getInstance();
    
    
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance();
    this.startColor = BasicColorFactory.getInstance().RED;
    this.middleColor = BasicColorFactory.getInstance().BLUE;
    this.endColor = BasicColorFactory.getInstance().GREEN;
    }
    

    PathAnimation(PathFindingLayerInterface pathFindingLayer, LinePathAnimation linePathAnimation) {
        this.initFieldsPathAnimation();
        this.pathFindingLayer = pathFindingLayer;
        this.linePathAnimation = linePathAnimation;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager) {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
    }
    

    @override
    void nextFrame() {
    }
    

    @override
    void paintXY(covariant Graphics graphics, int x, int y) {
        try {
            final WaypointBehaviorBase waypointBehaviorBase = this.pathFindingLayer.getWaypointBehavior();
            if (waypointBehaviorBase != null) {
                final GeographicMapCellHistory geographicMapCellHistory = waypointBehaviorBase.getCurrentGeographicMapCellHistory();
                final BasicArrayList list = geographicMapCellHistory.getTracked();
                final int size = list.size();
                if (size > 0) {
                    final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
                    final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
                    final AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    GeographicMapCellPosition geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    late GPoint nextPoint;
                    late GPoint point;
                    int start = size - 2;
                    for (int index = 0; index < size - 1; index++) {
                        if (index == start) {
                            this.setBasicColorP(this.startColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        } else if (geographicMapCellHistory.isVisited(geographicMapCellPosition)) {
                            this.setBasicColorP(this.endColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        } else {
                            this.setBasicColorP(this.middleColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        }
                        geographicMapCellPosition = (list.get(index) as GeographicMapCellPosition);
                        point = geographicMapCellPosition.getMidPoint();
                        geographicMapCellPosition = (list.get(index + 1) as GeographicMapCellPosition);
                        nextPoint = geographicMapCellPosition.getMidPoint();
                        this.linePathAnimation.paint(graphics, point, nextPoint, tiledLayer);
                    }
                }
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.putF("Cleared Target", this, CanvasStrings.getInstance().PAINT);
            }
        }
    }
}

