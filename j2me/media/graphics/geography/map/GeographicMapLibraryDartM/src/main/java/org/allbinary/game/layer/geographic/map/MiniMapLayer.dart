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
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/animation/vector/CircleFilledAnimation.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/ColorCompositeInterface.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEvent.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/view/ViewPositionBase.dart';

class MiniMapLayer extends AllBinaryLayer implements GeographicMapCellPositionEventListenerInterface {
    late AllBinaryTiledLayer allBinaryTiledLayer;
    late BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
    late BasicArrayList list;
    late BasicArrayList basicColorList;
    late BasicArrayList positionList;
    late CircleFilledAnimation animationInterface;

    // Java field initializers run after the base constructor
    void initFieldsMiniMapLayer() {
    
    
    
    
    
    
    }
    

    MiniMapLayer(BasicGeographicMap geographicMapInterface, ViewPositionBase viewPosition) : super(StringUtil.getInstance().EMPTY_STRING, Rectangle(PointFactory.getInstance().createXY(0, viewPosition.getY()), geographicMapInterface.getAllBinaryTiledLayer().getWidth(), geographicMapInterface.getAllBinaryTiledLayer().getHeight()), viewPosition) {
        this.initFieldsMiniMapLayer();
        
        this.allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        this.animationInterface = CircleFilledAnimation(this.allBinaryTiledLayer.getCellWidth(), this.allBinaryTiledLayer.getCellHeight(), BasicColorFactory.getInstance().WHITE);
        this.list = BasicArrayListD();
        this.basicColorList = BasicArrayListD();
        this.positionList = BasicArrayListD();
        GeographicMapCellPositionEventHandler.getInstance().addListener(this);
        this.init();
    }
    

    void init() {
        this.allBinaryTiledLayer.setPosition(this.x, this.y, this.z);
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    @override
    void onRemoveGeographicMapCellPositionEvent(covariant GeographicMapCellPositionEvent geographicMapCellPositionEvent) {
        final ColorCompositeInterface colorCompositeInterface = (geographicMapCellPositionEvent.getSource() as ColorCompositeInterface);
        final int index = this.list.indexOf(colorCompositeInterface);
        if (index >= 0) {
            this.list.removeAt(index);
            this.basicColorList.removeAt(index);
            this.positionList.removeAt(index);
        }
    }
    

    @override
    void onGeographicMapCellPositionEvent(covariant GeographicMapCellPositionEvent geographicMapCellPositionEvent) {
        final ColorCompositeInterface colorCompositeInterface = (geographicMapCellPositionEvent.getSource() as ColorCompositeInterface);
        int layerIndex = -1;
        int size = this.list.size();
        late ColorCompositeInterface nextColorCompositeInterface;
        for (int index = 0; index < size; index++) {
            nextColorCompositeInterface = (this.list.get(index) as ColorCompositeInterface);
            if (identical(nextColorCompositeInterface, colorCompositeInterface)) {
                layerIndex = index;
                break;
            }
        }
        final GeographicMapCellPosition geographicMapCellPosition = this.geographicMapCellPositionFactory.getInstance1(geographicMapCellPositionEvent.getGeographicMapCellPosition());
        GPoint point = geographicMapCellPosition.getPoint();
        if (layerIndex == -1) {
            this.list.add(colorCompositeInterface);
            BasicColor basicColor = colorCompositeInterface.getBasicColorP();
            this.basicColorList.add(basicColor);
            this.positionList.add(point);
            layerIndex = (this.basicColorList.size() - 1) as int;
        } else {
            this.positionList.set(layerIndex, point);
        }
    }
    

    void paintDots(Graphics graphics) {
        final BasicArrayList localPositionList = this.positionList;
        final BasicArrayList localBasicColorList = this.basicColorList;
        final int length = localPositionList.size();
        late GPoint point;
        late BasicColor basicColor;
        for (int index = length; --index >= 0; ) {
            point = (localPositionList.get(index) as GPoint);
            basicColor = (localBasicColorList.get(index) as BasicColor);
            graphics.setColor(basicColor.intValue());
            this.animationInterface.setBasicColorP(basicColor);
            this.animationInterface.paintXY(graphics, point.getX() + this.x, point.getY() + this.y);
        }
    }
    

    @override
    void paint(covariant Graphics graphics) {
        this.allBinaryTiledLayer.paint(graphics);
        this.paintDots(graphics);
    }
}

