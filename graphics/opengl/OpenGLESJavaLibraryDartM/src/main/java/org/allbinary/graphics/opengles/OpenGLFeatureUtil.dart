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
// package org.allbinary.graphics.opengles

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLConfiguration.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';

class OpenGLFeatureUtil {
    static final OpenGLFeatureUtil instance = OpenGLFeatureUtil();
    bool anyThreed = false;

    // Java field initializers run after the base constructor
    void initFieldsOpenGLFeatureUtil() {
    
    }
    

    static OpenGLFeatureUtil getInstance() {
        return OpenGLFeatureUtil.instance;
    }
    

    OpenGLFeatureUtil() {
        this.initFieldsOpenGLFeatureUtil();
        final OpenGLConfiguration openGLConfiguration = OpenGLConfiguration.getInstance();
        final Features features = Features.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        this.anyThreed = openGLConfiguration.isOpenGL() && (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D));
    }
    

    bool isAnyThreed() {
        return this.anyThreed;
    }
}

