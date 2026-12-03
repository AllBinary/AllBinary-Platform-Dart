/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.animation

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/ShapeType.dart';

class ShapeTypeFactory {
    static final ShapeTypeFactory instance = ShapeTypeFactory();
    late String KEY_LINE;
    late String KEY_CIRCLE;
    late String KEY_RECTANGLE;
    late String KEY_RECT;
    late ShapeType LINE;
    late ShapeType CIRCLE;
    late ShapeType RECTANGLE;

    // Java field initializers run after the base constructor
    void initFieldsShapeTypeFactory() {
    this.KEY_LINE = "line";
    this.KEY_CIRCLE = "circle";
    this.KEY_RECTANGLE = "rectangle";
    this.KEY_RECT = "rect";
    
    
    
    }
    

    static ShapeTypeFactory getInstance() {
        return ShapeTypeFactory.instance;
    }
    

    ShapeTypeFactory() {
        this.initFieldsShapeTypeFactory();
        this.LINE = ShapeType(this.KEY_LINE);
        this.CIRCLE = ShapeType(this.KEY_CIRCLE);
        this.RECTANGLE = ShapeType(this.KEY_RECTANGLE);
    }
}

