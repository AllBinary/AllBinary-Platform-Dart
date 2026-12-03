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
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/layer/MultiSelectPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSGameStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerInfoPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/state/GameStateFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/button/EndLevelNoBuildingSelectedTouchButtonsBuilder.dart';
import 'package:allbinary/org/allbinary/input/motion/button/EndLevelTouchButtonsBuilder.dart';
import 'package:allbinary/org/allbinary/input/motion/button/NoBuildingSelectedTouchButtonsBuilder.dart';
import 'package:allbinary/org/allbinary/input/motion/button/RTSTouchButtonsBuilder.dart';
import 'package:allbinary/org/allbinary/media/audio/SelectBuildingSound.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/java/bool/BooleanFactory.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollSelectionForm.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/graphics/paint/NullInitUpdatePaintable.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonsBuilderFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/MotionGestureInput.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/TouchMotionGestureFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/math/RectangleCollisionUtil.dart';
import 'package:allbinary/org/allbinary/media/audio/ErrorSound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/view/ViewPositionBase.dart';
import 'package:allbinary/org/allbinary/game/input/RTSPlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/LayerPositionFinderInterface.dart';
import 'package:allbinary/org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface.dart';

class HumanRTSPlayerGameInput extends RTSPlayerGameInput implements BaseMotionGestureEventListener {
    bool isDragging = false;
    late GameStateFactory gameStateFactory;
    late RectangleCollisionUtil rectangleCollisionUtil;
    late TouchMotionGestureFactory touchMotionGestureFactory;
    dynamic PRESSED;
    dynamic RELEASED;
    dynamic touchButtonsBuilderFactory;
    late GameNotificationEvent notYoursGameNotificationEvent;
    late CollidableDestroyableDamageableLayer selectedRtsLayer;
    late GPoint startPoint;
    late GPoint endPoint;
    late String POSSIBLE;
    late String AT;
    late String METHOD;
    late String ADDING;
    late String SPACE;
    late MultiSelectPaintable multiSelectPaintable;

    // Java field initializers run after the base constructor
    void initFieldsHumanRTSPlayerGameInput() {
    this.isDragging = false;
    this.gameStateFactory = GameStateFactory.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.PRESSED = this.touchMotionGestureFactory.PRESSED;
    this.RELEASED = this.touchMotionGestureFactory.RELEASED;
    
    
    this.selectedRtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
    this.startPoint = PointFactory.getInstance().ZERO_ZERO;
    this.endPoint = PointFactory.getInstance().ZERO_ZERO;
    this.POSSIBLE = "Possible: ";
    this.AT = "At: ";
    this.METHOD = "makeSelection";
    this.ADDING = "Adding: ";
    this.SPACE = CommonSeps.getInstance().SPACE;
    this.multiSelectPaintable = MultiSelectPaintable();
    }
    

    HumanRTSPlayerGameInput(AllBinaryGameCanvas gameCanvas, BasicArrayList inputList, int playerInputId, RTSLayerInfoPaintable towerInfoPaintable, RTSPlayerLayerInterface rtsPlayerLayerInterface, LayerPositionFinderInterface layerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface, TouchButtonsBuilderFactory touchButtonsBuilderFactory) : super(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface) {
        this.initFieldsHumanRTSPlayerGameInput();
        
        this.touchButtonsBuilderFactory = touchButtonsBuilderFactory;
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.notYoursGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().NOT_YOURS, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this);
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        final GeographicMapCompositeInterface geographicMapCompositeInterface = ((allBinaryGameLayerManager as dynamic) as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        this.notYoursGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    bool processDraggingMotionInput(AllBinaryLayerManager layerManager) {
        final MotionGestureEvent motionGestureEvent = (this.getMotionGestureInputList().get((this.getMotionGestureInputList().size() - 1).toInt()) as MotionGestureEvent);
        final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
        final RTSFormInput rtsFormInput = this.getSelectedRtsFormInput();
        if (identical(motionGestureInput, this.PRESSED)) {
            final GPoint point = motionGestureEvent.getCurrentPoint();
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point)) {
                this.isDragging = rtsFormInput.processSticky(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            }
        } else if (identical(motionGestureInput, this.RELEASED)) {
            final GPoint point = motionGestureEvent.getCurrentPoint();
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point)) {
                rtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            } else if (rtsFormInput.isStickyItemSelected()) {
                final RTSFormInput previousRtsFormInput = rtsFormInput;
                this.select(motionGestureEvent);
                this.getSelectedBuildingPlayerGameInput().selectAllPreselected();
                previousRtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
                this.getSelectedBuildingPlayerGameInput().deselectAllPreselected();
            } else {
                this.select(motionGestureEvent);
            }
            rtsFormInput.setStickyItemSelected(false);
            rtsFormInput.setSelectedStickyItem(ABCustomItem.getNullInstance());
            rtsFormInput.setSelectedStickyItemIndex(-1);
            return true;
        }
        return false;
    }
    

    void makeSelection() {
        final BasicArrayList rtsLayerList = this.getRtsPlayerLayerInterface().getPlayerOwnedRTSLayers().rtsLayerList;
        int rectX1 = this.startPoint.getX();
        int rectY1 = this.startPoint.getY();
        int rectX2 = this.endPoint.getX();
        int rectY2 = this.endPoint.getY();
        if (rectX1 > rectX2) {
            rectX2 = rectX1;
            rectX1 = this.endPoint.getX();
        }
        if (rectY1 > rectY2) {
            rectY2 = rectY1;
            rectY1 = this.endPoint.getY();
        }
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(this.AT);
        stringBuffer.appendint(rectX1);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectY1);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectX2);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectY2);
        this.logUtil.putF(stringBuffer.toString(), this, this.METHOD);
        late RTSLayer rtsLayer;
        for (int index = (rtsLayerList.size() - 1).toInt(); index >= 0; index--) {
            rtsLayer = (rtsLayerList.get(index) as RTSLayer);
            stringBuffer.delete(0, stringBuffer.length());
            final ViewPositionBase viewPosition = rtsLayer.getViewPosition();
            stringBuffer.append(this.POSSIBLE);
            stringBuffer.append(rtsLayer.getName());
            stringBuffer.append(this.SPACE);
            stringBuffer.append(this.AT);
            stringBuffer.appendint(((viewPosition.getX() + rtsLayer.getHalfWidth()).toInt()));
            stringBuffer.append(this.SPACE);
            stringBuffer.appendint(((viewPosition.getY() + rtsLayer.getHalfHeight()).toInt()));
            this.logUtil.putF(stringBuffer.toString(), this, this.METHOD);
            if (this.rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, (viewPosition.getX() + rtsLayer.getHalfWidth()).toInt(), (viewPosition.getY() + rtsLayer.getHalfHeight()).toInt())) {
                this.logUtil.putF(StringMaker().append(this.ADDING).append(rtsLayer.getName()).toString(), this, this.METHOD);
                rtsLayer.select();
                this.getSelectedBuildingPlayerGameInput().addSelectedRTSLayer(rtsLayer);
            }
        }
        final CollidableDestroyableDamageableLayer gameLayer = this.getSelectedBuildingPlayerGameInput().getLastSelectedRtsLayer();
        if (gameLayer != CollidableDestroyableDamageableLayer.getNullInstance()) {
            final RTSLayer lastRTSLayer = (gameLayer as RTSLayer);
            if (lastRTSLayer.getScrollSelectionForm() != ScrollSelectionForm.getNullScrollSelectionForm()) {
                this.updateForm(lastRTSLayer.getScrollSelectionForm(), lastRTSLayer.getRTSFormInput());
                this.setSelectedRtsLayer(lastRTSLayer);
            }
        }
        this.updatePaintable();
    }
    

    void processSelectionBoxMotionInput(AllBinaryLayerManager layerManager) {
        for (int index = (this.getMotionGestureInputList().size() - 1).toInt(); index >= 0; index--) {
            final MotionGestureEvent motionGestureEvent = (this.getMotionGestureInputList().get(index) as MotionGestureEvent);
            final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
            final GPoint point = motionGestureEvent.getCurrentPoint();
            if (motionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                this.startPoint = point;
                this.endPoint = point;
            } else if (motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                this.endPoint = point;
                this.makeSelection();
                this.startPoint = PointFactory.getInstance().ZERO_ZERO;
                this.endPoint = PointFactory.getInstance().ZERO_ZERO;
            } else {
                this.endPoint = point;
            }
        }
    }
    

    @override
    void processMotionInput(covariant AllBinaryLayerManager layerManager) {
        if (this.getMotionGestureInputList().size() > 0) {
            bool endDrag = this.processDraggingMotionInput(layerManager);
            if (!this.isDragging) {
                this.processSelectionBoxMotionInput(layerManager);
            }
            if (endDrag) {
                this.isDragging = false;
            }
        }
        this.getMotionGestureInputList().clear();
    }
    

    @override
    void setSelectedRtsFormInput(covariant RTSFormInput selectedRtsFormInput) {
        final LogUtil logUtil = LogUtil.getInstance();
        this.logUtil.putF(StringMaker().append(CommonLabels.getInstance().START).append(StringUtil.getInstance().toString1(selectedRtsFormInput)).toString(), this, "setSelectedRtsFormInput");
        super.setSelectedRtsFormInput(selectedRtsFormInput);
        this.setSelectedRtsLayer(CollidableDestroyableDamageableLayer.getNullInstance());
    }
    

    void updateFormForLayer(RTSLayer rtsLayer) {
        final ScrollSelectionForm scrollSelectionForm = rtsLayer.getScrollSelectionForm();
        if (scrollSelectionForm != ScrollSelectionForm.getNullScrollSelectionForm() && this.getRtsPlayerLayerInterface().getGroupInterface()[0]! == rtsLayer.getGroupInterface()[0]!) {
            this.updateForm(scrollSelectionForm, rtsLayer.getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance());
            this.setSelectedRtsLayer(rtsLayer);
        } else {
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm());
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance());
        }
    }
    

    void updateForm(ScrollSelectionForm scrollSelectionForm, RTSFormInput rtfFormInput) {
        this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(scrollSelectionForm);
        this.setSelectedRtsFormInput(rtfFormInput);
    }
    

    @override
    void setSelectedRTSLayer(covariant CollidableDestroyableDamageableLayer rtSLayer, covariant GeographicMapCellPosition geographicMapCellPosition) {
        if (rtSLayer != CollidableDestroyableDamageableLayer.getNullInstance() && this.getRtsPlayerLayerInterface().getGroupInterface()[0]! != rtSLayer.getGroupInterface()[0]!) {
            this.getRtsPlayerLayerInterface().add(ErrorSound.getInstance());
            GameNotificationEventHandler.getInstance().fireEvent(this.notYoursGameNotificationEvent);
            return;
        }
        final AllBinaryGameCanvas gameCanvas = this.getGameCanvas();
        if (rtSLayer != CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.getRtsPlayerLayerInterface().add(SelectBuildingSound.getInstance());
            final RTSLayer rtsLayer = ((rtSLayer as dynamic) as RTSLayer);
            rtsLayer.select();
            this.updateFormForLayer(rtsLayer);
            if (gameCanvas.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
                if (rtsLayer.isSelfUpgradeable()) {
                    gameCanvas.updateCurrentTouchInputFactory(RTSTouchButtonsBuilder());
                } else {
                    gameCanvas.updateCurrentTouchInputFactory(NoBuildingSelectedTouchButtonsBuilder());
                }
            } else {
                final EndLevelTouchButtonsBuilder endLevelTouchButtonsBuilder = EndLevelTouchButtonsBuilder();
                if (this.touchButtonsBuilderFactory != null) {
                    endLevelTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelTouchButtonsBuilder);
            }
        } else {
            this.logUtil.putF("Set Player Default Form", this, "setSelectedRTSLayer");
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm());
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance());
            if (gameCanvas.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
                gameCanvas.updateCurrentTouchInputFactory(NoBuildingSelectedTouchButtonsBuilder());
            } else {
                final EndLevelNoBuildingSelectedTouchButtonsBuilder endLevelNoBuildingSelectedTouchButtonsBuilder = EndLevelNoBuildingSelectedTouchButtonsBuilder();
                if (this.touchButtonsBuilderFactory != null) {
                    endLevelNoBuildingSelectedTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelNoBuildingSelectedTouchButtonsBuilder);
            }
        }
        this.getSelectedRtsFormInput().setSelectedGeographicCellPosition(geographicMapCellPosition);
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtSLayer);
        this.updatePaintable();
    }
    

    @override
    void updatePaintable() {
        final BasicArrayList list = this.getSelectedBuildingPlayerGameInput().getSelectedBasicArrayList();
        if (list.size() > 1) {
            final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.getGameCanvas() as GeographicMapCompositeInterface);
            final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
            this.multiSelectPaintable.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
            this.multiSelectPaintable.update(list);
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(this.multiSelectPaintable);
        } else if (list.size() == 1) {
            RTSLayer rtsLayer = (list.get(0) as RTSLayer);
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(rtsLayer.createHudPaintable());
        } else {
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoInit(NullInitUpdatePaintable.getInstance());
        }
    }
    

    @override
    void paint(covariant Graphics graphics) {
        super.paint(graphics);
        if (this.startPoint != PointFactory.getInstance().ZERO_ZERO && this.endPoint != PointFactory.getInstance().ZERO_ZERO) {
            graphics.setColor(BasicColorFactory.getInstance().RED.intValue());
            int rectX1 = this.startPoint.getX();
            int rectY1 = this.startPoint.getY();
            int rectX2 = this.endPoint.getX();
            int rectY2 = this.endPoint.getY();
            if (rectX1 > rectX2) {
                rectX2 = rectX1;
                rectX1 = this.endPoint.getX();
            }
            if (rectY1 > rectY2) {
                rectY2 = rectY1;
                rectY1 = this.endPoint.getY();
            }
            graphics.drawRect(rectX1, rectY1, rectX2 - rectX1, rectY2 - rectY1);
        }
    }
    

    @override
    void onMotionGestureEvent(covariant MotionGestureEvent motionGestureEvent) {
        this.getMotionGestureInputList().add(motionGestureEvent);
    }
    

    @override
    void onScrolledMotionGestureEvent(covariant MotionGestureEvent motionGestureEvent) {
    }
    

    CollidableDestroyableDamageableLayer getSelectedRtsLayer() {
        return this.selectedRtsLayer;
    }
    

    void setSelectedRtsLayer(CollidableDestroyableDamageableLayer selectedRtsLayer) {
        this.selectedRtsLayer = selectedRtsLayer;
    }
}

