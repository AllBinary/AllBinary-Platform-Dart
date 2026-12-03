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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';

class Aggression {
    late int ram;
    late int projectile;
    late int drops;

    // Java field initializers run after the base constructor
    void initFieldsAggression() {
    this.ram = SmallIntegerSingletonFactory.getInstance().getAt(0);
    this.projectile = SmallIntegerSingletonFactory.getInstance().getAt(0);
    this.drops = SmallIntegerSingletonFactory.getInstance().getAt(0);
    }
    

    Aggression(int ram, int projectile, int drops) {
        this.initFieldsAggression();
        this.setRam(ram);
        this.setProjectile(projectile);
        this.setDrops(drops);
    }
    

    int getRam() {
        return this.ram;
    }
    

    void setRam(int ram) {
        this.ram = ram;
    }
    

    int getProjectile() {
        return this.projectile;
    }
    

    void setProjectile(int projectile) {
        this.projectile = projectile;
    }
    

    int getDrops() {
        return this.drops;
    }
    

    void setDrops(int drops) {
        this.drops = drops;
    }
}

