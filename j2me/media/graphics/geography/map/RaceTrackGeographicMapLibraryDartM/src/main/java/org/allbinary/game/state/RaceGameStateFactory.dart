/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.state

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/game/state/GameStateFactory.dart';
import 'package:allbinary/org/allbinary/game/state/GameState.dart';

class RaceGameStateFactory {
    static Object instance = NullUtil.getInstance().NULL_OBJECT;
    late GameState START_GAME_STATE;
    late GameState YELLOW_LIGHT_GAME_STATE;
    late GameState RED_LIGHT_GAME_STATE;

    // Java field initializers run after the base constructor
    void initFieldsRaceGameStateFactory() {
    this.START_GAME_STATE = GameStateFactory.getInstance().createGameState("START_GAME_STATE");
    this.YELLOW_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("YELLOW_LIGHT_GAME_STATE");
    this.RED_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("RED_LIGHT_GAME_STATE");
    }

    RaceGameStateFactory() {
        this.initFieldsRaceGameStateFactory();
    }
    

    static RaceGameStateFactory getInstance() {
        if (RaceGameStateFactory.instance == NullUtil.getInstance().NULL_OBJECT) {
            RaceGameStateFactory.instance = RaceGameStateFactory();
        }
        return (RaceGameStateFactory.instance as RaceGameStateFactory);
    }
}

