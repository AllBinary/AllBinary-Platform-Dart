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
// package org.allbinary.game.input.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/game/SimpleTiledLayer.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/BuildingEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/layer/event/ScrollMapEvent.dart';
import 'package:allbinary/org/allbinary/layer/event/ScrollMapEventHandler.dart';
import 'package:allbinary/org/allbinary/layer/event/ScrollMapEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';

class VisibleCellPositionsSingleton implements BuildingEventListenerInterface, ScrollMapEventListenerInterface {
    static final VisibleCellPositionsSingleton instance = VisibleCellPositionsSingleton();
    late List<List<int>?> stationaryVisibleCellPositions;
    late List<List<int>?> visibleCellPositions;
    late List<List<int>?> currentlyVisibleCellPositions;
    late SimpleTiledLayer ALL_VISIBLE_TILEDLAYER;
    late SimpleTiledLayer simpleTiledLayer;
    late SimpleTiledLayer paintSimpleTiledLayer;
    int currentIndex = 0;

    // Java field initializers run after the base constructor
    void initFieldsVisibleCellPositionsSingleton() {
    this.stationaryVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY;
    this.visibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY;
    this.currentlyVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY;
    this.ALL_VISIBLE_TILEDLAYER = SimpleTiledLayer(0, 0, 0, 0);
    this.simpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
    this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
    this.currentIndex = 0;
    }
    

    static VisibleCellPositionsSingleton getInstance() {
        return VisibleCellPositionsSingleton.instance;
    }
    

    VisibleCellPositionsSingleton() {
        this.initFieldsVisibleCellPositionsSingleton();
        LocalPlayerBuildingEventHandler.getInstance().addListenerInterface(this);
        ScrollMapEventHandler.getInstance().addListenerInterface(this);
    }
    

    void init(SimpleTiledLayer simpleTiledLayer) {
        this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
        this.currentIndex = 0;
        int rows = simpleTiledLayer.getRows();
        int columns = simpleTiledLayer.getColumns();
        this.stationaryVisibleCellPositions = List<List<int>>.generate(rows, (_) => List<int>.filled(columns, 0));
        this.visibleCellPositions = List<List<int>>.generate(rows, (_) => List<int>.filled(columns, 0));
        this.currentlyVisibleCellPositions = List<List<int>>.generate(rows, (_) => List<int>.filled(columns, 0));
        this.setSimpleTiledLayer(simpleTiledLayer);
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    @override
    void onBuildingEvent(covariant RTSLayerEvent event) {
        this.paintSimpleTiledLayer = this.simpleTiledLayer;
    }
    

    @override
    void onMoveEvent(covariant ScrollMapEvent scrollMapEvent) {
        this.move(scrollMapEvent.getDx(), scrollMapEvent.getDy());
    }
    

    void addStationaryCellPositions(BasicArrayList list) {
        for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
            CellPosition cellPosition = (list.get(index) as CellPosition);
            this.stationaryVisibleCellPositions[cellPosition.getRow()]![cellPosition.getColumn()]++;
        }
    }
    

    void removeStationaryCellPositions(BasicArrayList list) {
        for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
            CellPosition cellPosition = (list.get(index) as CellPosition);
            this.stationaryVisibleCellPositions[cellPosition.getRow()]![cellPosition.getColumn()]--;
        }
    }
    

    void update() {
        if (this.currentIndex == 0) {
            final List<List<int>?> temp = this.currentlyVisibleCellPositions;
            this.currentlyVisibleCellPositions = this.visibleCellPositions;
            this.visibleCellPositions = temp;
            for (int index = (this.visibleCellPositions.length - 1).toInt(); index >= 0; index--) {
                for (int index2 = (this.visibleCellPositions[0]!.length - 1).toInt(); index2 >= 0; index2--) {
                    this.visibleCellPositions[index]![index2] = this.stationaryVisibleCellPositions[index]![index2];
                }
            }
        }
        this.currentIndex++;
        if (this.currentIndex > 10) {
            this.currentIndex = 0;
        }
    }
    

    bool shouldProcess() {
        if (this.currentIndex == 0) {
            return true;
        } else {
            return false;
        }
    }
    

    void addCellPositions(BasicArrayList list) {
        for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
            CellPosition cellPosition = (list.get(index) as CellPosition);
            this.visibleCellPositions[cellPosition.getRow()]![cellPosition.getColumn()]++;
        }
    }
    

    bool isVisible(CellPosition cellPosition) {
        if (this.visibleCellPositions[cellPosition.getRow()]![cellPosition.getColumn()] > 0) {
            return true;
        } else {
            return false;
        }
    }
    

    void move(int dx, int dy) {
        this.getSimpleTiledLayer().moveDXY(dx, dy);
    }
    

    void paint(Graphics graphics) {
        this.paintSimpleTiledLayer.paint(graphics, this.currentlyVisibleCellPositions);
    }
    

    void setSimpleTiledLayer(SimpleTiledLayer simpleTiledLayer) {
        this.simpleTiledLayer = simpleTiledLayer;
    }
    

    SimpleTiledLayer getSimpleTiledLayer() {
        return this.simpleTiledLayer;
    }
}

