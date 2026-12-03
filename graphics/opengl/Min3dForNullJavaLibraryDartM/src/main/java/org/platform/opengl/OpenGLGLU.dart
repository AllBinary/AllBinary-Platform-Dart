// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.platform.opengl

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';

class OpenGLGLU {
    static final OpenGLGLU instance = OpenGLGLU();
    

    static OpenGLGLU getInstance() {
        return OpenGLGLU.instance;
    }
    

    void gluLookAt(GL10 gl, double eyeX, double eyeY, double eyeZ, double centerX, double centerY, double centerZ, double upX, double upY, double upZ) {
        throw JException('RuntimeException', '');
    }
    

    int gluProject(GL10 gl, double objX, double objY, double objZ, List<double> model, int modelOffset, List<double> project, int projectOffset, List<int> view, int viewOffset, List<double> win, int winOffset) {
        throw JException('RuntimeException', '');
    }
    

    int gluUnProject(GL10 gl, double winX, double winY, double winZ, List<double> model, int modelOffset, List<double> project, int projectOffset, List<int> view, int viewOffset, List<double> obj, int objOffset) {
        throw JException('RuntimeException', '');
    }
    

    void glFrustumf(GL10 gl, double lt, double rt, double btm, double top, double zNear, double zFar) {
        throw JException('RuntimeException', '');
    }
}

