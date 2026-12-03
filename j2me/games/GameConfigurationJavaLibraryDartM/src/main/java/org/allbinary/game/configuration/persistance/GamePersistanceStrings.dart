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
// package org.allbinary.game.configuration.persistance

import 'package:allbinary/allbinary_java.dart';

class GamePersistanceStrings {
    static final GamePersistanceStrings instance = GamePersistanceStrings();
    late String SAVED_GAME_RECORD_ID;
    late String SAVED_GAME_CONFIGURATION_RECORD_ID;
    late String DEFAULT_INPUT_MAPPING_RECORD_ID;
    late String SAVED_INPUT_CONFIGURATION_RECORD_ID;

    // Java field initializers run after the base constructor
    void initFieldsGamePersistanceStrings() {
    this.SAVED_GAME_RECORD_ID = "_SG";
    this.SAVED_GAME_CONFIGURATION_RECORD_ID = "_SGC";
    this.DEFAULT_INPUT_MAPPING_RECORD_ID = "_DIM";
    this.SAVED_INPUT_CONFIGURATION_RECORD_ID = "_SIC";
    }

    GamePersistanceStrings() {
        this.initFieldsGamePersistanceStrings();
    }
    

    static GamePersistanceStrings getInstance() {
        return GamePersistanceStrings.instance;
    }
}

