/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.rts.technology

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSInterface.dart';
import 'package:allbinary/org/allbinary/game/rts/technology/UnitTechnologySingletonFactory.dart';

class DamageTechnology implements RTSInterface {
    int level = 0;
    int maxLevel = 0;

    // Java field initializers run after the base constructor
    void initFieldsDamageTechnology() {
    this.level = 0;
    
    }
    

    DamageTechnology(int maxLevel) {
        this.initFieldsDamageTechnology();
        this.maxLevel = maxLevel;
    }
    

    @override
    bool isCompleted() {
        return false;
    }
    

    @override
    int getPercentComplete() {
        return 0;
    }
    

    @override
    int getLevel() {
        return this.level;
    }
    

    @override
    int getMaxLevel() {
        return this.maxLevel;
    }
    

    @override
    int getCost() {
        return 0;
    }
    

    @override
    void downgrade() {
    }
    

    @override
    int getDowngradeCost() {
        return 0;
    }
    

    @override
    bool isDowngradeable() {
        return false;
    }
    

    @override
    int getUpgradeCost() {
        return ((this.getLevel() * this.getLevel()) * 1000) as int;
    }
    

    @override
    bool isUpgradeable() {
        if (this.getLevel() < this.getMaxLevel()) {
            return true;
        } else {
            return false;
        }
    }
    

    @override
    void upgrade() {
        this.level++;
        UnitTechnologySingletonFactory unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance();
        unitTechnologySingletonFactory.setDamage((unitTechnologySingletonFactory.getDamage() + (this.getLevel() * 100)).toInt());
    }
    

    @override
    bool isSelfUpgradeable() {
        return false;
    }
}

