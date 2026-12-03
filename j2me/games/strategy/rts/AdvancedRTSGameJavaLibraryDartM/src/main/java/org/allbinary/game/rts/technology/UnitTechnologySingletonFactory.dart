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

class UnitTechnologySingletonFactory {
    static final UnitTechnologySingletonFactory instance = UnitTechnologySingletonFactory();
    int damage = 0;
    int health = 0;
    int reload = 0;
    int repair = 0;
    int speed = 0;

    // Java field initializers run after the base constructor
    void initFieldsUnitTechnologySingletonFactory() {
    this.damage = 0;
    this.health = 0;
    this.reload = 0;
    this.repair = 0;
    this.speed = 0;
    }
    

    static UnitTechnologySingletonFactory getInstance() {
        return UnitTechnologySingletonFactory.instance;
    }
    

    UnitTechnologySingletonFactory() {
        this.initFieldsUnitTechnologySingletonFactory();
    }
    

    void init() {
        this.setDamage(0);
        this.setHealth(0);
        this.setReload(0);
        this.setRepair(0);
        this.setSpeed(0);
    }
    

    int getDamage() {
        return this.damage;
    }
    

    void setDamage(int damage) {
        this.damage = damage;
    }
    

    int getHealth() {
        return this.health;
    }
    

    void setHealth(int health) {
        this.health = health;
    }
    

    int getReload() {
        return this.reload;
    }
    

    void setReload(int reload) {
        this.reload = reload;
    }
    

    int getRepair() {
        return this.repair;
    }
    

    void setRepair(int repair) {
        this.repair = repair;
    }
    

    int getSpeed() {
        return this.speed;
    }
    

    void setSpeed(int speed) {
        this.speed = speed;
    }
}

