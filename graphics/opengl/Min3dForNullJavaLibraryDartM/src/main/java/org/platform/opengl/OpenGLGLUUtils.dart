// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.platform.opengl

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/nio/ByteBuffer.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/org/allbinary/graphics/OpenGLBitmap.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';

class OpenGLGLUUtils {
    static final OpenGLGLUUtils instance = OpenGLGLUUtils();
    

    static OpenGLGLUUtils getInstance() {
        return OpenGLGLUUtils.instance;
    }
    

    ByteBuffer makeByteBuffer(OpenGLBitmap bmp, bool flip) {
        throw JException('RuntimeException', '');
    }
    

    void texImage2D([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone, dynamic p5 = jnone, dynamic p6 = jnone, dynamic p7 = jnone]) {
        if (!identical(p7, jnone) && p0 is GL10 && p1 is String && p2 is int && p3 is int && p4 is bool && p5 is OpenGLESImage && p6 is int && p7 is bool) {
            this.texImage2D$8$GL10_S_I_I_B_OpenGLESImage_I_B(p0, p1, p2, p3, p4, p5, p6, p7);
            return;
        }
        if (!identical(p7, jnone) && p0 is GL10 && p1 is String && p2 is int && p3 is int && p4 is bool && p5 is OpenGLBitmap && p6 is int && p7 is bool) {
            this.texImage2D$8$GL10_S_I_I_B_OpenGLBitmap_I_B(p0, p1, p2, p3, p4, p5, p6, p7);
            return;
        }
        throw JException('NoSuchMethodError', 'texImage2D');
    }

    void texImage2D$8$GL10_S_I_I_B_OpenGLESImage_I_B(GL10 gl, String glVersion, int target, int level, bool generateMipMap, OpenGLESImage openGLESImage, int border, bool flip) {
        throw JException('RuntimeException', '');
    }
    

    void texImage2D$8$GL10_S_I_I_B_OpenGLBitmap_I_B(GL10 gl, String glVersion, int target, int level, bool generateMipMap, OpenGLBitmap bitmap, int border, bool flip) {
        throw JException('RuntimeException', '');
    }
}

