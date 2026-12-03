// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.media.image

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLUtil.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImageExclusionUtil.dart';

// Shares image operations between the SWT and OpenGL implementations. 
class SwtOpenGLESImageBridge {
    

    SwtOpenGLESImageBridge() {
    }
    

    static Image addImage(OpenGLUtil util, Image image) {
        return util.addImage(image);
    }
    

    static bool isCustomScaling(OpenGLESImageExclusionUtil util, Image image) {
        return util.isCustomScaling(image);
    }
    

    static OpenGLESImage getOpenGLESImage(Image image) {
        return ((image as dynamic) as OpenGLESImage);
    }
    

    static Image getBitmapImage(OpenGLESImage image) {
        return image.openGLBitmap.getImage();
    }
    

    static Image asImage(OpenGLESImage image) {
        return image;
    }
}

