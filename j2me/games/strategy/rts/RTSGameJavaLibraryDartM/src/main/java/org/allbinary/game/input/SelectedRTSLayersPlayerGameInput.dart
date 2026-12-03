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
import 'package:allbinary/org/allbinary/game/layer/RTSGameStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerInfoPaintable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/Capital.dart';
import 'package:allbinary/org/allbinary/media/audio/DowngradeSound.dart';
import 'package:allbinary/org/allbinary/media/audio/UpgradeSound.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/java/bool/BooleanFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/InputFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/util/visitor/Visitor.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/ErrorSound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/InputFactory.dart';
import 'package:allbinary/org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/input/RTSPlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/SelectedRTSLayersPlayerUpgradeGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/SelectedRTSLayersPlayerDowngradeGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessorUtil.dart';

class SelectedRTSLayersPlayerGameInput extends PlayerGameInput {
    late List<GameInputProcessor?> inputProcessorArray;
    dynamic list;
    bool isSingleKeyProcessing = false;
    dynamic selectedRTSLayersList;
    late BasicArrayList preSelectedRTSLayersList;
    late BasicArrayList paintSelectedRTSLayersList;
    late RTSPlayerLayerInterface rtsPlayerLayerInterface;
    late Visitor selectRTSLayerVisitorInterface;
    late GameNotificationEvent upgradeGameNotificationEvent;
    late GameNotificationEvent noMoneyGameNotificationEvent;
    late GameNotificationEvent downgradeGameNotificationEvent;

    // Java field initializers run after the base constructor
    void initFieldsSelectedRTSLayersPlayerGameInput() {
    this.inputProcessorArray = List<GameInputProcessor?>.filled(InputFactory.getInstance().MAX, null);
    
    this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS);
    this.selectedRTSLayersList = BasicArrayListD();
    this.preSelectedRTSLayersList = BasicArrayListD();
    this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance();
    
    
    
    
    
    }
    

    SelectedRTSLayersPlayerGameInput(RTSLayerInfoPaintable towerInfoPaintable, RTSPlayerLayerInterface rtsPlayerLayerInterface, BasicArrayList list, int playerInputId, SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface) : super(list, BasicArrayListD(), playerInputId) {
        this.initFieldsSelectedRTSLayersPlayerGameInput();
        
        this.initInputProcessors();
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.list = list;
        this.selectRTSLayerVisitorInterface = selectRTSLayerVisitorFactoryInterface.create(this);
        final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.upgradeGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().UPGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.noMoneyGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.downgradeGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().DOWNGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager) {
        final GeographicMapCompositeInterface geographicMapCompositeInterface = ((allBinaryGameLayerManager as dynamic) as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        this.upgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.downgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    bool isSelected(RTSLayer rtsLayer) {
        if (this.selectedRTSLayersList.contains(rtsLayer)) {
            return true;
        } else {
            return false;
        }
    }
    

    void upgrade() {
        bool anyChanged = false;
        for (int index = (this.selectedRTSLayersList.size() - 1).toInt(); index >= 0; index--) {
            RTSLayer rtsLayer = (this.selectedRTSLayersList.get(index) as RTSLayer);
            if (rtsLayer.isUpgradeable()) {
                Capital capital = this.rtsPlayerLayerInterface.getCapital();
                int upgradeCost = rtsLayer.getUpgradeCost();
                if (upgradeCost <= capital.getTotalMoney()) {
                    anyChanged = true;
                    this.rtsPlayerLayerInterface.add(UpgradeSound.getInstance());
                    rtsLayer.upgrade();
                    capital.removeMoney(upgradeCost);
                    if (!this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler.getInstance().fireEvent(this.upgradeGameNotificationEvent);
                    }
                } else {
                    this.rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                    if (!this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
                    }
                }
            }
        }
        if (anyChanged) {
            final RTSPlayerGameInput rtsPlayerGameInput = ((this.rtsPlayerLayerInterface.getPlayerGameInput() as RTSPlayerGameInput));
            rtsPlayerGameInput.updatePaintable();
        }
    }
    

    void downgrade() {
        bool anyChanged = false;
        for (int index = this.selectedRTSLayersList.size(); --index >= 0; ) {
            RTSLayer rtsLayer = (this.selectedRTSLayersList.get(index) as RTSLayer);
            if (rtsLayer.isDowngradeable()) {
                anyChanged = true;
                this.rtsPlayerLayerInterface.add(DowngradeSound.getInstance());
                int downgradeCost = rtsLayer.getDowngradeCost();
                rtsLayer.downgrade();
                Capital capital = this.rtsPlayerLayerInterface.getCapital();
                capital.addMoney(downgradeCost);
                if (!this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(this.downgradeGameNotificationEvent);
                }
            }
        }
        if (anyChanged) {
            final RTSPlayerGameInput rtsPlayerGameInput = ((this.rtsPlayerLayerInterface.getPlayerGameInput() as RTSPlayerGameInput));
            rtsPlayerGameInput.updatePaintable();
        }
    }
    

    void initInputProcessors() {
        this.inputProcessorArray[Canvas.KEY_NUM1] = SelectedRTSLayersPlayerUpgradeGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM3] = SelectedRTSLayersPlayerDowngradeGameInputProcessor(this);
        GameInputProcessorUtil.init(this.inputProcessorArray);
    }
    

    void processInputKey(int key) {
        if (this.selectedRTSLayersList != null) {
            this.inputProcessorArray[key]!.processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE);
        }
    }
    

    void processInput(AllBinaryLayerManager layerManager) {
        try {
            int size = this.list.size();
            int key = 0;
            for (int index = 0; index < size; index++) {
                GameKeyEvent gameKeyEvent = (this.list.get(index) as GameKeyEvent);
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
    

    BasicArrayList getSelectedBasicArrayList() {
        return this.selectedRTSLayersList;
    }
    

    void addSelectedRTSLayer(RTSLayer selectedLayer) {
        this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance();
        if (selectedLayer == CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.deselectAll();
            this.selectedRTSLayersList.clear();
        } else {
            if (!this.selectedRTSLayersList.contains(selectedLayer)) {
                this.selectedRTSLayersList.add(selectedLayer);
            }
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
    }
    

    void setSelectedRTSLayer(dynamic selectedLayer) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("Selected Layer: ");
        if (selectedLayer != null) {
            stringBuffer.append(selectedLayer.getName());
        }
        this.logUtil.putF(stringBuffer.toString(), this, "setSelectedRTSLayer");
        this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance();
        this.selectRTSLayerVisitorInterface.visit(selectedLayer);
        this.deselectAll();
        if (this.selectedRTSLayersList.size() > 0) {
            this.getPreSelectedRTSLayersList().clear();
            final BasicArrayList tempList = this.getPreSelectedRTSLayersList();
            this.preSelectedRTSLayersList = this.selectedRTSLayersList;
            this.selectedRTSLayersList = tempList;
            this.logUtil.putF(StringMaker().append("Preselected: ").append(this.preSelectedRTSLayersList.toString()).toString(), this, "setSelectedRTSLayer");
        }
        if (selectedLayer != CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.selectedRTSLayersList.add(selectedLayer);
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
    }
    

    CollidableDestroyableDamageableLayer getLastSelectedRtsLayer() {
        if (this.isAnyRTSLayerSelected()) {
            return (this.selectedRTSLayersList.get((this.selectedRTSLayersList.size() - 1).toInt()) as CollidableDestroyableDamageableLayer);
        } else {
            return CollidableDestroyableDamageableLayer.getNullInstance();
        }
    }
    

    void selectAllPreselected() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("Select all Preselected: ");
        stringBuffer.append(this.preSelectedRTSLayersList.toString());
        this.logUtil.putF(stringBuffer.toString(), this, "selectAllPreselected");
        for (int index = (this.preSelectedRTSLayersList.size() - 1).toInt(); index >= 0; index--) {
            RTSLayer rtsLayer = (this.preSelectedRTSLayersList.get(index) as RTSLayer);
            rtsLayer.select();
        }
    }
    

    void deselectAllPreselected() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("Deselect all Preselected: ");
        stringBuffer.append(this.preSelectedRTSLayersList.toString());
        this.logUtil.putF(stringBuffer.toString(), this, "deselectAllPreselected");
        for (int index = (this.preSelectedRTSLayersList.size() - 1).toInt(); index >= 0; index--) {
            RTSLayer rtsLayer = (this.preSelectedRTSLayersList.get(index) as RTSLayer);
            rtsLayer.deselect();
        }
        this.preSelectedRTSLayersList.clear();
    }
    

    void deselectAll() {
        for (int index = (this.selectedRTSLayersList.size() - 1).toInt(); index >= 0; index--) {
            RTSLayer rtsLayer = (this.selectedRTSLayersList.get(index) as RTSLayer);
            rtsLayer.deselect();
        }
    }
    

    bool isAnyRTSLayerSelected() {
        if (this.selectedRTSLayersList.size() == 0) {
            return false;
        }
        return true;
    }
    

    BasicArrayList getPaintSelectedRTSLayersList() {
        return this.paintSelectedRTSLayersList;
    }
    

    BasicArrayList getPreSelectedRTSLayersList() {
        return this.preSelectedRTSLayersList;
    }
}

