// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.graphics.opengles

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';

class OpenGLLogUtil {
    static final OpenGLLogUtil instance = OpenGLLogUtil();
    late String MAX_TEXTURE;
    late String LOG_ERROR;
    late String IMAGE;

    // Java field initializers run after the base constructor
    void initFieldsOpenGLLogUtil() {
    this.MAX_TEXTURE = " Max Texture Size: ";
    this.LOG_ERROR = "logError";
    this.IMAGE = " Image: ";
    }

    OpenGLLogUtil() {
        this.initFieldsOpenGLLogUtil();
    }
    

    static OpenGLLogUtil getInstance() {
        return OpenGLLogUtil.instance;
    }
    

    void logError([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is GL10) {
            this.logError$1(p0);
            return;
        }
        if (!identical(p1, jnone) && p0 is GL10 && p1 is Image) {
            this.logError$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'logError');
    }

    void logError$1(GL10 gl) {
        final int error = gl.glGetError();
        if (error != GL10.GL_NO_ERROR) {
            final StringMaker stringBuffer = StringMaker();
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                stringBuffer.append(this.MAX_TEXTURE);
                final List<int> maxTextureSize = List<int>.filled(1, 0);
                gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            if (error == 1280) {
                PreLogUtil.put(stringBuffer.toString(), this, OpenGLStrings.getInstance().SET);
            } else {
                ForcedLogUtil.log(stringBuffer.toString(), this);
            }
        }
    }
    

    void logError$2(GL10 gl, Image image) {
        final int error = gl.glGetError();
        if (error != GL10.GL_NO_ERROR) {
            final StringMaker stringBuffer = StringMaker();
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                stringBuffer.append(this.MAX_TEXTURE);
                final List<int> maxTextureSize = List<int>.filled(1, 0);
                gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            stringBuffer.append(this.IMAGE);
            stringBuffer.append(image.toString());
            PreLogUtil.put(stringBuffer.toString(), this, this.LOG_ERROR);
        }
    }
}

