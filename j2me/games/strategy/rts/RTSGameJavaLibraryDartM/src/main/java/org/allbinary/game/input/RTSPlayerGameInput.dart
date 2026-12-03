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
// package org.allbinary.game.input

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Canvas.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerInfoPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/InputFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/game/input/form/NullRTSFormInputFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/NullRTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/event/DisplayChangeEvent.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/media/audio/SecondaryPlayerQueueFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/SelectSound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/InputFactory.dart';
import 'package:allbinary/org/allbinary/game/input/ScrollMapPlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/SelectedRTSLayersPlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/LayerPositionFinderInterface.dart';
import 'package:allbinary/org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/input/RTSPlayerLeftGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/RTSPlayerRightGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/RTSPlayerFireGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessorUtil.dart';

class RTSPlayerGameInput extends PlayerGameInput {
    late List<GameInputProcessor?> inputProcessorArray;
    late List<GameInputProcessor?> removeInputProcessorArray;
    late BasicArrayList inputList;
    bool isSingleKeyProcessing = false;
    late AllBinaryGameCanvas gameCanvas;
    late BasicArrayList motionGestureInputList;
    late ScrollMapPlayerGameInput scrollPlayerGameInput;
    late SelectedRTSLayersPlayerGameInput selectedRTSLayerPlayerGameInput;
    late RTSLayerInfoPaintable towerInfoPaintable;
    late RTSPlayerLayerInterface rtsPlayerLayerInterface;
    late LayerPositionFinderInterface layerPositionFinderInterface;
    late RTSFormInput selectedRtsFormInput;

    // Java field initializers run after the base constructor
    void initFieldsRTSPlayerGameInput() {
    this.inputProcessorArray = List<GameInputProcessor?>.filled(InputFactory.getInstance().MAX, null);
    this.removeInputProcessorArray = List<GameInputProcessor?>.filled(InputFactory.getInstance().MAX, null);
    
    this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS);
    
    this.motionGestureInputList = BasicArrayListD();
    
    
    
    
    
    this.selectedRtsFormInput = NullRTSFormInputFactory.getInstance();
    }
    

    RTSPlayerGameInput(AllBinaryGameCanvas gameCanvas, BasicArrayList inputList, int playerInputId, RTSLayerInfoPaintable towerInfoPaintable, RTSPlayerLayerInterface rtsPlayerLayerInterface, LayerPositionFinderInterface layerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface) : super(inputList, BasicArrayListD(), playerInputId) {
        this.initFieldsRTSPlayerGameInput();
        
        this.initInputProcessors();
        this.gameCanvas = gameCanvas;
        this.inputList = inputList;
        this.towerInfoPaintable = towerInfoPaintable;
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.selectedRTSLayerPlayerGameInput = SelectedRTSLayersPlayerGameInput(this.getRTSLayerInfoPaintable(), this.getRtsPlayerLayerInterface(), this.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface);
        if (this.rtsPlayerLayerInterface != NullRTSLayer.NULL_RTS_LAYER) {
            this.setSelectedRtsFormInput(this.rtsPlayerLayerInterface.getRTSFormInput());
        }
        final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.gameCanvas.getLayerManager() as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        this.scrollPlayerGameInput = ScrollMapPlayerGameInput(geographicMapInterface, this.inputList, playerInputId);
        this.layerPositionFinderInterface = layerPositionFinderInterface;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager) {
        this.selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        if (this.selectedRtsFormInput != NullRTSFormInputFactory.getInstance()) {
            this.selectedRtsFormInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent) {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onDisplayChangeEvent");
            this.getRTSLayerInfoPaintable().update();
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDisplayChangeEvent", e);
            }
        }
    }
    

    void left() {
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.LEFT);
    }
    

    void right() {
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.RIGHT);
    }
    

    void initInputProcessors() {
        this.inputProcessorArray[Canvas.LEFT] = RTSPlayerLeftGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM0] = this.inputProcessorArray[Canvas.LEFT]!;
        this.inputProcessorArray[Canvas.RIGHT] = RTSPlayerRightGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_POUND] = this.inputProcessorArray[Canvas.RIGHT]!;
        this.removeInputProcessorArray[Canvas.KEY_NUM1] = RTSPlayerFireGameInputProcessor(this);
        this.removeInputProcessorArray[Canvas.KEY_NUM3] = this.removeInputProcessorArray[Canvas.KEY_NUM1]!;
        this.removeInputProcessorArray[Canvas.KEY_NUM3] = this.removeInputProcessorArray[Canvas.KEY_NUM1]!;
        this.removeInputProcessorArray[Canvas.LEFT] = this.removeInputProcessorArray[Canvas.KEY_NUM1]!;
        this.removeInputProcessorArray[Canvas.RIGHT] = this.removeInputProcessorArray[Canvas.KEY_NUM1]!;
        this.removeInputProcessorArray[Canvas.KEY_NUM0] = this.removeInputProcessorArray[Canvas.KEY_NUM1]!;
        this.removeInputProcessorArray[Canvas.KEY_POUND] = this.removeInputProcessorArray[Canvas.KEY_NUM1]!;
        GameInputProcessorUtil.init(this.inputProcessorArray);
        GameInputProcessorUtil.init(this.removeInputProcessorArray);
    }
    

    void processInput(AllBinaryLayerManager layerManager) {
        try {
            this.processMotionInput(layerManager);
            int size = this.inputList.size();
            int key = 0;
            for (int index = 0; index < size; index++) {
                GameKeyEvent gameKeyEvent = (this.inputList.get(index) as GameKeyEvent);
                key = gameKeyEvent.getKey();
                this.getScrollPlayerGameInput().processInputKey(key);
                this.getSelectedBuildingPlayerGameInput().processInputKey(key);
                this.inputProcessorArray[key]!.processEvent(layerManager, gameKeyEvent);
                this.removeInputProcessorArray[key]!.processEvent(layerManager, gameKeyEvent);
            }
            if (this.isIsSingleKeyProcessing()) {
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
    

    void processMotionInput(AllBinaryLayerManager layerManager) {
    }
    

    void select(MotionGestureEvent motionGestureEvent) {
        final GPoint point = motionGestureEvent.getCurrentPoint();
        final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.gameCanvas.getLayerManager() as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        final AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        final int x = (point.getX() + allBinaryTiledLayer.getXP()).toInt();
        final int y = (point.getY() + allBinaryTiledLayer.getYP()).toInt();
        GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(x, y);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
            AllBinaryLayer layer = this.layerPositionFinderInterface.getLayerInterface(geographicMapCellPosition);
            if (layer == AllBinaryLayer.NULL_ALLBINARY_LAYER) {
                layer = CollidableDestroyableDamageableLayer.getNullInstance();
            } else {
                geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP(), layer.getYP());
            }
            final CollidableDestroyableDamageableLayer foundRTSLayer = (layer as CollidableDestroyableDamageableLayer);
            this.setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition);
        } else {
            final CommonLabels commonLabels = CommonLabels.getInstance();
            this.logUtil.putF(StringMaker().append("Off Of Map -").append(commonLabels.WIDTH_LABEL).appendint(allBinaryTiledLayer.getWidth()).append(commonLabels.HEIGHT_LABEL).appendint(allBinaryTiledLayer.getHeight()).toString(), this, "select");
        }
    }
    

    void setSelectedRTSLayer(CollidableDestroyableDamageableLayer rtsLayer, GeographicMapCellPosition geographicMapCellPosition) {
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtsLayer);
    }
    

    void paint(Graphics graphics) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getSelectedRtsFormInput().getSelectedGeographicCellPosition();
        final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.gameCanvas.getLayerManager() as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        final AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        graphics.setColor(BasicColorFactory.getInstance().GREEN.intValue());
        BasicArrayList list = this.getSelectedBuildingPlayerGameInput().getPaintSelectedRTSLayersList();
        int width = 0;
        int height = 0;
        if (list.size() > 0) {
            for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
                RTSLayer rtsLayer = (list.get(index) as RTSLayer);
                width = rtsLayer.getWidth();
                height = rtsLayer.getHeight();
                graphics.drawRect((rtsLayer.getXP() - allBinaryTiledLayer.getXP()).toInt(), (rtsLayer.getYP() - allBinaryTiledLayer.getYP()).toInt(), width, height);
            }
        } else if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GPoint point = geographicMapCellPosition.getPoint();
            width = allBinaryTiledLayer.getCellWidth();
            height = allBinaryTiledLayer.getCellHeight();
            graphics.drawRect((point.getX() - allBinaryTiledLayer.getXP()).toInt(), (point.getY() - allBinaryTiledLayer.getYP()).toInt(), width, height);
        }
    }
    

    void updatePaintable() {
    }
    

    SelectedRTSLayersPlayerGameInput getSelectedBuildingPlayerGameInput() {
        return this.selectedRTSLayerPlayerGameInput;
    }
    

    RTSFormInput getSelectedRtsFormInput() {
        return this.selectedRtsFormInput;
    }
    

    void setSelectedRtsFormInput(RTSFormInput selectedRtsFormInput) {
        this.logUtil.putF(StringMaker().append("RTSFormInput: ").append(StringUtil.getInstance().toString1(selectedRtsFormInput)).toString(), this, "setSelectedRtsFormInput");
        this.selectedRtsFormInput = selectedRtsFormInput;
    }
    

    RTSPlayerLayerInterface getRtsPlayerLayerInterface() {
        return this.rtsPlayerLayerInterface;
    }
    

    RTSLayerInfoPaintable getRTSLayerInfoPaintable() {
        return this.towerInfoPaintable;
    }
    

    BasicArrayList getMotionGestureInputList() {
        return this.motionGestureInputList;
    }
    

    AllBinaryGameCanvas getGameCanvas() {
        return this.gameCanvas;
    }
    

    bool isIsSingleKeyProcessing() {
        return this.isSingleKeyProcessing;
    }
    

    ScrollMapPlayerGameInput getScrollPlayerGameInput() {
        return this.scrollPlayerGameInput;
    }
}

