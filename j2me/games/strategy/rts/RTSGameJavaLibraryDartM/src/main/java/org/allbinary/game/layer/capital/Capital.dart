/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.capital

import 'package:allbinary/allbinary_java.dart';

class Capital {
    int value = 0;

    // Java field initializers run after the base constructor
    void initFieldsCapital() {
    this.value = 0;
    }
    

    Capital() {
        this.initFieldsCapital();
    }
    

    int getTotalMoney() {
        return this.value;
    }
    

    void removeMoney(int points) {
        this.value -= (points) as int;
    }
    

    void addMoney(int points) {
        this.value += (points) as int;
    }
}

