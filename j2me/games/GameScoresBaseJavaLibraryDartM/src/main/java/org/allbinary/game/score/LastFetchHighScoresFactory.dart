/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.score

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/game/score/NoHighScoresFactory.dart';
import 'package:allbinary/org/allbinary/game/score/HighScores.dart';

class LastFetchHighScoresFactory {
    static Object instance = NullUtil.getInstance().NULL_OBJECT;
    late List<HighScores?> highScoresArray;

    // Java field initializers run after the base constructor
    void initFieldsLastFetchHighScoresFactory() {
    this.highScoresArray = NoHighScoresFactory.getInstance().NO_HIGH_SCORES;
    }

    LastFetchHighScoresFactory() {
        this.initFieldsLastFetchHighScoresFactory();
    }
    

    static LastFetchHighScoresFactory getInstance() {
        if (LastFetchHighScoresFactory.instance == NullUtil.getInstance().NULL_OBJECT) {
            LastFetchHighScoresFactory.instance = LastFetchHighScoresFactory();
        }
        return (LastFetchHighScoresFactory.instance as LastFetchHighScoresFactory);
    }
}

