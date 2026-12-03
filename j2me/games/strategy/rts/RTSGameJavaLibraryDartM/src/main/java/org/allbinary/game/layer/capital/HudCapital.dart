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
import 'package:allbinary/org/allbinary/game/ag/layer/hud/basic/NumberStringHud.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/Capital.dart';

class HudCapital extends Capital {
    late NumberStringHud capitalGraphic;

    // Java field initializers run after the base constructor
    void initFieldsHudCapital() {
    
    }
    

    HudCapital(NumberStringHud moneyGraphic) {
        this.initFieldsHudCapital();
        this.capitalGraphic = moneyGraphic;
    }
    

    @override
    void removeMoney(int points) {
        super.removeMoney(points);
        this.capitalGraphic.reduce(points);
    }
    

    @override
    int getTotalMoney() {
        return this.capitalGraphic.get();
    }
    

    @override
    void addMoney(int points) {
        super.addMoney(points);
        this.capitalGraphic.add(points);
    }
}

