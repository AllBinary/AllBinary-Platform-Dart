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
// package org.allbinary.game.layer.geological.resources

import 'package:allbinary/allbinary_java.dart';

class GeologicalResource {
    int total = 0;
    int initTotal = 0;

    // Java field initializers run after the base constructor
    void initFieldsGeologicalResource() {
    this.total = 0;
    
    }
    

    GeologicalResource(int initTotal) {
        this.initFieldsGeologicalResource();
        this.initTotal = initTotal;
        this.init();
    }
    

    void init() {
        this.setTotal(this.initTotal);
    }
    

    void add(int value) {
        final int max = Integer.MAX_VALUE;
        if (this.getTotal() + value > max) {
            this.setTotal(max);
        } else {
            this.setTotal((this.getTotal() + value).toInt());
        }
    }
    

    void remove(int value) {
        if (this.getTotal() - value < 0) {
            this.setTotal(0);
        } else {
            this.setTotal((this.getTotal() - value).toInt());
        }
    }
    

    int getTotal() {
        return this.total;
    }
    

    void setTotal(int total) {
        this.total = total;
    }
}

