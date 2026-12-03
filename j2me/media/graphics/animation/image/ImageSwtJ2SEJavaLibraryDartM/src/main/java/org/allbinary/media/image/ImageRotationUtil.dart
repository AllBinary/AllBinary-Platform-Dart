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
// package org.allbinary.media.image

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/eclipse/swt/graphics/GC.dart';
import 'package:allbinary/org/microemu/device/swt/SwtMutableImage.dart';
import 'package:allbinary/org/allbinary/media/image/ImageSwtRotationUtil.dart';
import 'package:allbinary/org/allbinary/media/image/SwtOpenGLESImageBridge.dart';

class ImageRotationUtil {
    static final ImageRotationUtil instance = ImageRotationUtil();
    late ImageSwtRotationUtil imageSwtRotationUtil;
    late Features features;

    // Java field initializers run after the base constructor
    void initFieldsImageRotationUtil() {
    this.imageSwtRotationUtil = ImageSwtRotationUtil.getInstance();
    this.features = Features.getInstance();
    }
    

    static ImageRotationUtil getInstance() {
        return ImageRotationUtil.instance;
    }
    

    ImageRotationUtil() {
        this.initFieldsImageRotationUtil();
    }
    

    void rotateImage(Image originalImage, Image image, int totalAngle) {
        Image originalImage2 = originalImage;
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage.TYPE) {
                final OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.openGLESImageProperties.angle = totalAngle;
                return;
            } else {
                PreLogUtil.put("OpenGL but image is: " + jstr(image) + " type: " + jstr(image.getType()), this, "rotateImage");
            }
        }
        final Image originalSwtImage = ((originalImage2.getImage() as Image));
        late GC gc;
        late Image copySwtImage;
        if (image.isMutable()) {
            final SwtMutableImage swtImage = ((image as dynamic) as SwtMutableImage);
            copySwtImage = (swtImage.getImage() as Image);
            gc = swtImage.getGc();
            this.imageSwtRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc, totalAngle);
        } else {
            PreLogUtil.put("No rotation for: " + image.toString(), this, "rotateImage");
        }
    }
    

    Image createRotatedImage(Image originalImage, int rotationInDegrees) {
        return originalImage;
    }
}

