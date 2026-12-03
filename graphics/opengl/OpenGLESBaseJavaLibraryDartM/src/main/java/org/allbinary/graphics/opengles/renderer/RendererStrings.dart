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
// package org.allbinary.graphics.opengles.renderer

import 'package:allbinary/allbinary_java.dart';

class RendererStrings {
    static final RendererStrings instance = RendererStrings();
    late String ON_SURFACE_CREATED;
    late String ON_SURFACE_CHANGED;
    late String ON_DRAW_FRAME;
    late String ON_DRAW_FRAME_THREED;
    late String ON_DRAW_FRAME_2D;

    // Java field initializers run after the base constructor
    void initFieldsRendererStrings() {
    this.ON_SURFACE_CREATED = "onSurfaceCreated";
    this.ON_SURFACE_CHANGED = "onSurfaceChanged";
    this.ON_DRAW_FRAME = "onDrawFrame";
    this.ON_DRAW_FRAME_THREED = "onDrawFrameThreed";
    this.ON_DRAW_FRAME_2D = "onDrawFrame2d";
    }

    RendererStrings() {
        this.initFieldsRendererStrings();
    }
    

    static RendererStrings getInstance() {
        return RendererStrings.instance;
    }
}

