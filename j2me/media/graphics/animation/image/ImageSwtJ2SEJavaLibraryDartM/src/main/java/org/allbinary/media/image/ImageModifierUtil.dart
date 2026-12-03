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
// package org.allbinary.media.image

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/ModifierOpenGLESImageProcessor.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageData.dart';
import 'package:allbinary/org/microemu/device/swt/SwtImmutableImage.dart';
import 'package:allbinary/org/microemu/device/swt/SwtMutableImage.dart';
import 'package:allbinary/org/allbinary/media/image/ImageCopyUtil.dart';
import 'package:allbinary/org/allbinary/media/image/SwtOpenGLESImageBridge.dart';

class ImageModifierUtil {
    static final ImageModifierUtil instance = ImageModifierUtil();
    late LogUtil logUtil;
    late ImageCopyUtil imageCopyUtil;
    late Features features;

    // Java field initializers run after the base constructor
    void initFieldsImageModifierUtil() {
    this.logUtil = LogUtil.getInstance();
    this.imageCopyUtil = ImageCopyUtil.getInstance();
    this.features = Features.getInstance();
    }

    ImageModifierUtil() {
        this.initFieldsImageModifierUtil();
    }
    

    static ImageModifierUtil getInstanceOrCreate() {
        return ImageModifierUtil.instance;
    }
    

    void setBasicColorP(BasicColor basicColor) {
    }
    

    void setColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor) {
        late Image newBufferedImage;
        if (image.isMutable()) {
            final SwtMutableImage swtImage = ((image as dynamic) as SwtMutableImage);
            newBufferedImage = (swtImage.getImage() as Image);
        } else {
            final SwtImmutableImage swtImage = ((image as dynamic) as SwtImmutableImage);
            newBufferedImage = (swtImage.getImage() as Image);
        }
        final int r = basicColor.red;
        final int g = basicColor.green;
        final int b = basicColor.blue;
        final int width = image.getWidth();
        final int height = image.getHeight();
        final ImageData imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24) {
            int rx = 0;
            int gx = 0;
            int bx = 0;
            int index3 = 0;
            for (int index = 0; index < width; index++) {
                for (int index2 = 0; index2 < height; index2++) {
                    index3 = (((index2 * imageData.bytesPerLine) + (index * 4)).toInt()) as int;
                    rx = (imageData.data[index3] & 0xFF) << 16;
                    gx = (imageData.data[index3 + 1] & 0xFF) << 8;
                    bx = (imageData.data[index3 + 2] & 0xFF);
                    if (rx != 0 || gx != 0 || bx != 0) {
                        imageData.data[index3] = (r).toSigned(8);
                        imageData.data[index3 + 1] = (g).toSigned(8);
                        imageData.data[index3 + 2] = (b).toSigned(8);
                    }
                }
            }
        }
    }
    

    void changeColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor) {
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage.TYPE) {
                final OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance();
                openGLESImage.openGLESImageProperties.redf = basicColor.getRedComponent();
                openGLESImage.openGLESImageProperties.greenf = basicColor.getGreenComponent();
                openGLESImage.openGLESImageProperties.bluef = basicColor.getBlueComponent();
                return;
            }
        }
        late Image newBufferedImage;
        if (image.isMutable()) {
            final SwtMutableImage swtImage = ((image as dynamic) as SwtMutableImage);
            newBufferedImage = (swtImage.getImage() as Image);
        } else {
            final SwtImmutableImage swtImage = ((image as dynamic) as SwtImmutableImage);
            newBufferedImage = (swtImage.getImage() as Image);
        }
        final double MAX = 255.0;
        final double r = ((basicColor.red).toDouble()) / MAX;
        final double g = ((basicColor.green).toDouble()) / MAX;
        final double b = ((basicColor.blue).toDouble()) / MAX;
        int rx = 0;
        int gx = 0;
        int bx = 0;
        final ImageData imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24) {
            final int size = imageData.data.length;
            for (int index = 0; index < size; index += (4) as int) {
                rx = (imageData.data[index] & 0xFF) << 16;
                gx = (imageData.data[index + 1] & 0xFF) << 8;
                bx = (imageData.data[index + 2] & 0xFF);
                rx = JMath.toInt32(rx * r);
                gx = JMath.toInt32(gx * g);
                bx = JMath.toInt32(bx * b);
                imageData.data[index] = (rx).toSigned(8);
                imageData.data[index + 1] = (gx).toSigned(8);
                imageData.data[index + 2] = (bx).toSigned(8);
            }
        }
    }
    

    void setAlpha(Image unusedOriginalImage, Image image, int imageIndex, int alphaInt) {
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage.TYPE) {
                final OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance();
                openGLESImage.openGLESImageProperties.alphaf = ((alphaInt).toDouble()) / 255.0;
                return;
            }
        }
        this.setAlphaSWT(image, alphaInt);
    }
    

    void setAlphaSWT(Image image, int alphaInt) {
        int alpha = (alphaInt).toSigned(8);
        late Image newBufferedImage;
        if (image.isMutable()) {
            final SwtMutableImage swtImage = ((image as dynamic) as SwtMutableImage);
            newBufferedImage = (swtImage.getImage() as Image);
        } else {
            final SwtImmutableImage swtImage = ((image as dynamic) as SwtImmutableImage);
            newBufferedImage = (swtImage.getImage() as Image);
        }
        newBufferedImage.getImageData().alpha = alpha;
    }
    

    List<Image?> getImageArray(List<Image?> originalImageArray) {
        try {
            final List<Image?> newImageArray = List<Image?>.filled(originalImageArray.length, null);
            final int size = newImageArray.length;
            late Image originalImage;
            for (int index = 0; index < size; index++) {
                originalImage = originalImageArray[index]!;
                final Image image = this.imageCopyUtil.createImage(originalImage);
                newImageArray[index] = image;
            }
            return newImageArray;
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "getImageArray", e);
            return originalImageArray;
            }
        }
    }
    

    void handleImage(List<Image?> imageArray, int index, Image image) {
    }
    

    void reset() {
    }
}

