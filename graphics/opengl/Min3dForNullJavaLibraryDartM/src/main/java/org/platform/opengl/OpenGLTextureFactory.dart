// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.platform.opengl

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/platform/opengles/PlatformTextureBaseFactory.dart';
import 'package:allbinary/org/platform/opengl/OpenGLGLUUtils.dart';

class OpenGLTextureFactory extends PlatformTextureBaseFactory {
    static final OpenGLTextureFactory instance = OpenGLTextureFactory();
    late OpenGLGLUUtils gluUtils;

    // Java field initializers run after the base constructor
    void initFieldsOpenGLTextureFactory() {
    this.gluUtils = OpenGLGLUUtils.getInstance();
    }
    

    static OpenGLTextureFactory getInstance() {
        return OpenGLTextureFactory.instance;
    }
    

    OpenGLTextureFactory() {
        this.initFieldsOpenGLTextureFactory();
    }
    

    @override
    void load(covariant GL10 gl, int target, int level, covariant Image image, int border, bool flip) {
        throw JException('RuntimeException', '');
    }
}

