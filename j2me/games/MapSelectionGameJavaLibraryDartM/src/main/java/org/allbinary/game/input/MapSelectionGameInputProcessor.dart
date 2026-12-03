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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/LockedUtil.dart';
import 'package:allbinary/org/allbinary/canvas/Processor.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/PreGameSelectorPaintable.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEventHandler.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEventUtil.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/media/audio/SecondaryPlayerQueueFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/SelectSound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/thread/ABRunnable.dart';
import 'package:allbinary/org/allbinary/thread/ThreadObjectUtil.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessorInterface.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInputCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessorComposite.dart';

class MapSelectionGameInputProcessor extends Processor implements GameInputProcessorInterface, PlayerGameInputCompositeInterface {
    late LogUtil logUtil;
    late AllBinaryGameCanvas gameCanvas;
    late MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface raceTrackGeographicMapInterfaceFactoryInterface;
    late PreGameSelectorPaintable preGameSelectorPaintable;
    late TimeDelayHelper inputTimeHelper;
    late PlayerGameInput playerGameInput;
    int lockedIndex = 0;
    late ABRunnable abRunnable;

    // Java field initializers run after the base constructor
    void initFieldsMapSelectionGameInputProcessor() {
    this.logUtil = LogUtil.getInstance();
    
    
    
    this.inputTimeHelper = TimeDelayHelper(650);
    
    
    this.abRunnable = MapSelectionRunnable(this, this);
    }
    

    MapSelectionGameInputProcessor(AllBinaryGameCanvas gameCanvas, MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface raceTrackGeographicMapInterfaceFactoryInterface, PreGameSelectorPaintable mapSelectorPaintable, int lockedIndex) {
        this.initFieldsMapSelectionGameInputProcessor();
        this.gameCanvas = gameCanvas;
        this.raceTrackGeographicMapInterfaceFactoryInterface = raceTrackGeographicMapInterfaceFactoryInterface;
        this.preGameSelectorPaintable = mapSelectorPaintable;
        this.playerGameInput = GameInputProcessorComposite("Map Selection", this);
        this.lockedIndex = lockedIndex;
    }
    

    @override
    void process() {
        this.getPlayerGameInput().update();
    }
    

    @override
    void onInput(covariant BasicArrayList list) {
        int size = list.size();
        for (int index = 0; index < size; index++) {
            dynamic anyType = list.get(index);
            int key = GameKeyEventUtil.getKey(anyType);
            if (key == Canvas.LEFT || key == Canvas.RIGHT || key == Canvas.UP || key == Canvas.DOWN) {
                if (this.inputTimeHelper.isTimeTNT()) {
                    SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
                    this.preGameSelectorPaintable.getPreGameSelectionForm().processInputKey(key);
                    break;
                }
            } else if (key == Canvas.KEY_NUM0) {
                int selectedIndex = this.preGameSelectorPaintable.getPreGameSelectionForm().getSelectedIndex();
                if (selectedIndex < this.lockedIndex || !LockedUtil.getInstance().isLocked()) {
                    if (!this.abRunnable.isRunning()) {
                        this.abRunnable.setRunning(true);
                        ThreadObjectUtil.getInstance().processThread(this.abRunnable);
                    }
                    break;
                } else {
                    LockedFeatureNotificationUtil.getInstance().fire();
                }
            }
            list.clear();
        }
    }
    

    @override
    void processInput(covariant AllBinaryLayerManager layerManager) {
    }
    

    @override
    void initInputProcessors() {
    }
    

    @override
    String getName() {
        return this.toString();
    }
    

    @override
    PlayerGameInput getPlayerGameInput() {
        return this.playerGameInput;
    }
}

class MapSelectionRunnable extends ABRunnable {
    covariant late MapSelectionGameInputProcessor jouter;

    late MapSelectionGameInputProcessor inputProcessor;

    // Java field initializers run after the base constructor
    void initFieldsMapSelectionRunnable() {
        
    }
        

        MapSelectionRunnable(this.jouter, MapSelectionGameInputProcessor inputProcessor) {
            this.initFieldsMapSelectionRunnable();
            this.inputProcessor = inputProcessor;
        }
        

        @override
        void run() {
            try {
                this.setRunning(true);
                SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
                final int track = (this.inputProcessor.preGameSelectorPaintable.getPreGameSelectionForm().getSelectedIndex() + 1).toInt();
                final int wave = this.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack(track);
                this.inputProcessor.gameCanvas.getLayerManager().getGameInfo().setCurrentLevel(wave);
                this.inputProcessor.gameCanvas.buildGameInit(false);
                GameKeyEventHandler.getInstance().removeListener(this.inputProcessor.getPlayerGameInput());
                this.setRunning(false);
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                this.setRunning(false);
                final LogUtil logUtil = LogUtil.getInstance();
                final CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
            }
        }
}

