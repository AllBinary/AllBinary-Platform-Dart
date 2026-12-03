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
// package org.allbinary.game

import 'package:allbinary/allbinary_java.dart';

class GameStrings {
    static final GameStrings instance = GameStrings();
    late String PROCESS_TICK;
    late String ON_GAME_INITIALIZED;
    late String UPDATESURFACE;
    late String ON_SET_DISPLAYABLE;
    late String UNPAUSE;
    late String TOGGLE_MENU;
    late String SET_GAME_OVER;
    late String GAME_STATE;
    late String SET_GAME_STATE;
    late String STOP_GAME_CANVAS_RUNNABLE_INTERFACE;

    // Java field initializers run after the base constructor
    void initFieldsGameStrings() {
    this.PROCESS_TICK = "processTick";
    this.ON_GAME_INITIALIZED = "onGameInitialized";
    this.UPDATESURFACE = "updateSurface";
    this.ON_SET_DISPLAYABLE = "onSetDisplayable";
    this.UNPAUSE = "unPause";
    this.TOGGLE_MENU = "toggleMenu";
    this.SET_GAME_OVER = "setGameOver";
    this.GAME_STATE = "Game State: ";
    this.SET_GAME_STATE = "setGameState";
    this.STOP_GAME_CANVAS_RUNNABLE_INTERFACE = "stopGameCanvasRunnableInterface";
    }

    GameStrings() {
        this.initFieldsGameStrings();
    }
    

    static GameStrings getInstance() {
        return GameStrings.instance;
    }
}

