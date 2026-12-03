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
// package org.allbinary.game.layer.hud

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';

class LapInfo {
    static LapInfo NULL_LAP_INFO = LapInfo(-1);
    int numberOfLaps = 0;
    int totalLaps = 0;

    // Java field initializers run after the base constructor
    void initFieldsLapInfo() {
    
    
    }
    

    LapInfo(int totalLaps) {
        this.initFieldsLapInfo();
        this.totalLaps = totalLaps;
        this.numberOfLaps = 1;
    }
    

    void add() {
        this.numberOfLaps++;
    }
    

    int getCurrentLap() {
        return this.numberOfLaps;
    }
    

    int getTotalLaps() {
        return this.totalLaps;
    }
    

    bool isDone() {
        if (this.numberOfLaps >= this.totalLaps) {
            return true;
        }
        return false;
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("isDone: ");
        stringBuffer.appendboolean(this.isDone());
        stringBuffer.append(" CurrentLap: ");
        stringBuffer.appendint(this.getCurrentLap());
        stringBuffer.append(" Total Laps: ");
        stringBuffer.appendint(this.getTotalLaps());
        return stringBuffer.toString();
    }
}

