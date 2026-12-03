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
// package org.allbinary.game.input

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Canvas.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/InputFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/layer/event/ScrollMapEvent.dart';
import 'package:allbinary/org/allbinary/layer/event/ScrollMapEventHandler.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/InputFactory.dart';
import 'package:allbinary/org/allbinary/game/input/ScrollMapUpGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/ScrollMapDownGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/ScrollMapRightGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/ScrollMapLeftGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessorUtil.dart';

class ScrollMapPlayerGameInput extends PlayerGameInput {
    late List<GameInputProcessor?> inputProcessorArray;
    int border = 0;
    late BasicArrayList inputList;
    bool isSingleKeyProcessing = false;
    late BasicGeographicMap geographicMapInterface;
    int maxBottom = 0;
    int maxRight = 0;
    late ScrollMapEvent scrollMapEvent;

    // Java field initializers run after the base constructor
    void initFieldsScrollMapPlayerGameInput() {
    this.inputProcessorArray = List<GameInputProcessor?>.filled(InputFactory.getInstance().MAX, null);
    this.border = 150;
    
    this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS);
    
    this.maxBottom = 0;
    this.maxRight = 0;
    this.scrollMapEvent = ScrollMapEvent(this);
    }
    

    ScrollMapPlayerGameInput(BasicGeographicMap geographicMapInterface, BasicArrayList list, int playerInputId) : super(list, BasicArrayListD(), playerInputId) {
        this.initFieldsScrollMapPlayerGameInput();
        
        this.initInputProcessors();
        this.geographicMapInterface = geographicMapInterface;
        this.inputList = list;
        this.init();
    }
    

    void move(int dx, int dy) {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        terrainTiledLayer.moveDXY(-dx, -dy);
        this.scrollMapEvent.setDxDy(-dx, -dy);
        ScrollMapEventHandler.getInstance().fireEvent(this.scrollMapEvent);
    }
    

    void init() {
        this.maxBottom = this.getSpecialHeight();
        this.maxRight = this.getSpecialWidth();
    }
    

    void scrollMiddleX() {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.move(-terrainTiledLayer.getXP(), 0);
        if (terrainTiledLayer.getWidth() < displayInfo.getLastWidth()) {
            int diffX = ((displayInfo.getLastWidth() - terrainTiledLayer.getWidth()) >> 1);
            this.move(-diffX, 0);
        } else {
            int diffX = ((terrainTiledLayer.getWidth() - displayInfo.getLastWidth()) >> 1);
            this.move(diffX, 0);
        }
    }
    

    void scrollY(int anchor) {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (anchor == Graphics.TOP) {
            this.logUtil.putF("Top", this, "scrollY");
        } else if (anchor == Graphics.BOTTOM) {
            this.logUtil.putF("Bottom", this, "scrollY");
            int diffY = ((terrainTiledLayer.getHeight() - displayInfo.getLastHeight()).toInt());
            this.move(0, diffY);
        } else if (anchor == Graphics.VCENTER) {
            this.logUtil.putF("Center", this, "scrollY");
            int diffY = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight()) ~/ 2;
            this.move(0, diffY);
        } else {
            throw JException('Exception', "No Such Anchor Supported");
        }
    }
    

    void up() {
        int y = (this.geographicMapInterface.getAllBinaryTiledLayer().getYP() - 10).toInt();
        if (this.keepOnMapMinY(y)) {
            this.move(0, -10);
        }
    }
    

    void down() {
        int y = (-this.geographicMapInterface.getAllBinaryTiledLayer().getYP() + 10).toInt();
        if (this.keepOnMapMaxY(y)) {
            this.move(0, 10);
        }
    }
    

    void right() {
        int x = (this.geographicMapInterface.getAllBinaryTiledLayer().getYP() + 10).toInt();
        if (this.keepOnMapMinX(x)) {
            this.move(10, 0);
        }
    }
    

    void left() {
        int x = (-this.geographicMapInterface.getAllBinaryTiledLayer().getYP() - 10).toInt();
        if (this.keepOnMapMaxX(x)) {
            this.move(-10, 0);
        }
    }
    

    void initInputProcessors() {
        this.inputProcessorArray[Canvas.UP] = ScrollMapUpGameInputProcessor(this);
        this.inputProcessorArray[Canvas.DOWN] = ScrollMapDownGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM9] = ScrollMapRightGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM7] = ScrollMapLeftGameInputProcessor(this);
        GameInputProcessorUtil.init(this.inputProcessorArray);
    }
    

    void processInputKey(int key) {
        this.inputProcessorArray[key]!.processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE);
    }
    

    void processInput(AllBinaryLayerManager layerManager) {
        try {
            int size = this.inputList.size();
            int key = 0;
            for (int index = 0; index < size; index++) {
                GameKeyEvent gameKeyEvent = (this.inputList.get(index) as GameKeyEvent);
                key = gameKeyEvent.getKey();
                this.processInputKey(key);
            }
            if (this.isSingleKeyProcessing) {
                this.clear();
            } else {
                this.update();
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
            }
        }
    }
    

    int getSpecialHeight() {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (terrainTiledLayer.getHeight() > displayInfo.getLastHeight()) {
            return (terrainTiledLayer.getHeight() - displayInfo.getLastHeight()) as int;
        } else {
            return (displayInfo.getLastHeight() - terrainTiledLayer.getHeight() + terrainTiledLayer.getCellHeight()) as int;
        }
    }
    

    int getSpecialWidth() {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (terrainTiledLayer.getWidth() > displayInfo.getLastWidth()) {
            return (terrainTiledLayer.getWidth() - displayInfo.getLastWidth()) as int;
        } else {
            return (displayInfo.getLastWidth() - terrainTiledLayer.getWidth() + terrainTiledLayer.getCellWidth()) as int;
        }
    }
    

    bool keepOnMapMaxY(int newY) {
        int y = this.geographicMapInterface.getAllBinaryTiledLayer().getYP();
        if (y > this.maxBottom + this.border) {
            return false;
        } else {
            return true;
        }
    }
    

    bool keepOnMapMinY(int newY) {
        int y = this.geographicMapInterface.getAllBinaryTiledLayer().getYP();
        if (y < -this.border) {
            return false;
        } else {
            return true;
        }
    }
    

    bool keepOnMapMaxX(int newX) {
        int x = this.geographicMapInterface.getAllBinaryTiledLayer().getXP();
        if (x < -this.maxRight - this.border) {
            return false;
        } else {
            return true;
        }
    }
    

    bool keepOnMapMinX(int newX) {
        int x = this.geographicMapInterface.getAllBinaryTiledLayer().getXP();
        if (x > this.border) {
            return false;
        } else {
            return true;
        }
    }
}

