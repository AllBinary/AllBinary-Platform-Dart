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
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeatureFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLUtil.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESDeviceImageTranslate.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImageExclusionUtil.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImageProperties.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageData.dart';
import 'package:allbinary/org/microemu/app/ui/swt/SwtDeviceComponent.dart';
import 'package:allbinary/org/microemu/device/swt/PostLoadSwtImmutableImageProcessor.dart';
import 'package:allbinary/org/microemu/device/swt/PostLoadSwtMutableImageProcessor.dart';
import 'package:allbinary/org/microemu/device/swt/SwtImmutableImage.dart';
import 'package:allbinary/org/microemu/device/swt/SwtMutableImage.dart';
import 'package:allbinary/org/allbinary/media/image/SwtOpenGLESImageBridge.dart';

class ImageCopyUtil {
    static final ImageCopyUtil instance = ImageCopyUtil();
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late GameFeatureFactory gameFeatureFactory;
    late Features features;
    late OpenGLFeatureFactory openGLFeatureFactory;
    late OpenGLUtil openGLUtil;
    late OpenGLESImageExclusionUtil openGLESImageExclusionUtil;
    late String NO_COPY;
    late String UNABLE;
    late String INFORMATION;
    late String LEADERBOARD;

    // Java field initializers run after the base constructor
    void initFieldsImageCopyUtil() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.gameFeatureFactory = GameFeatureFactory.getInstance();
    this.features = Features.getInstance();
    this.openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
    this.openGLUtil = OpenGLUtil.getInstance();
    this.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
    this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
    this.UNABLE = "Unable to scale image without dimensions";
    this.INFORMATION = "about_";
    this.LEADERBOARD = "leaderboard";
    }
    

    static ImageCopyUtil getInstance() {
        return ImageCopyUtil.instance;
    }
    

    ImageCopyUtil() {
        this.initFieldsImageCopyUtil();
    }
    

    Image createImageForRotation(Image originalImage) {
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            Image image = originalImage;
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
            return image;
        } else {
            return this.createImage(originalImage);
        }
    }
    

    Image createImage(Image originalImage) {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        Image originalImage2 = originalImage;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            if (originalImage.getType() >= OpenGLESImage.TYPE) {
                final OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage);
            }
        }
        late Image image;
        if (originalImage2.isMutable()) {
            final SwtMutableImage originalMutableImage = (originalImage2 as SwtMutableImage);
            image = SwtMutableImage(SwtDeviceComponent.createImage(originalMutableImage.image.getImageData()));
        } else {
            final SwtImmutableImage originalImmutableImage = (originalImage2 as SwtImmutableImage);
            image = SwtMutableImage(SwtDeviceComponent.createImage(originalImmutableImage.image.getImageData()));
        }
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        return (image) as dynamic;
    }
    

    Image createImageWH(Image originalImage, int width, int height, bool mutable) {
        Image originalImage2 = originalImage;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            if (SwtOpenGLESImageBridge.isCustomScaling(this.openGLESImageExclusionUtil, originalImage)) {
                return this.createImage2(originalImage, width, height, mutable);
            }
            if (originalImage.getType() >= OpenGLESImage.TYPE) {
                final OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage);
            }
        }
        late Image image;
        if (originalImage2.isMutable() && mutable) {
            final SwtMutableImage originalMutableImage = (originalImage2 as SwtMutableImage);
            if (originalMutableImage.getImage() != null) {
                final ImageData imageData2 = originalMutableImage.image.getImageData();
                final ImageData imageData = imageData2.scaledTo(width, height);
                image = SwtMutableImage(SwtDeviceComponent.createImage(imageData));
            } else {
                image = SwtMutableImage.with2(originalMutableImage.getName(), PostLoadSwtMutableImageProcessor(originalMutableImage));
            }
        } else {
            final SwtImmutableImage originalImmutableImage = (originalImage2 as SwtImmutableImage);
            if (originalImmutableImage.getImage() != null) {
                final ImageData imageData2 = originalImmutableImage.image.getImageData();
                if (width > 0 && height > 0) {
                    final ImageData imageData = imageData2.scaledTo(width, height);
                    image = SwtImmutableImage.with2(originalImage.getName(), SwtDeviceComponent.createImage(imageData));
                } else {
                    this.logUtil.putF(this.UNABLE, this, this.commonStrings.CONSTRUCTOR);
                    image = SwtImmutableImage.with2(originalImmutableImage.getName(), PostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            } else {
                image = SwtImmutableImage.with2(originalImmutableImage.getName(), PostLoadSwtImmutableImageProcessor(originalImmutableImage));
            }
        }
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        return (image) as dynamic;
    }
    

    Image createImage2(Image originalImage, int width, int height, bool mutable) {
        Image originalImage2 = originalImage;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        late Image image;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            final DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
            if (originalImage.getType() >= OpenGLESImage.TYPE) {
                final OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                final OpenGLESImageProperties openGLESImageProperties = openGLESImage.openGLESImageProperties;
                final int openGLWidth = openGLESImage.openGLBitmap.getWidth();
                final int openGLHeight = openGLESImage.openGLBitmap.getHeight();
                openGLESImageProperties.scaleX2 = (((width).toDouble()) / (openGLWidth).toDouble());
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = (((height).toDouble()) / (openGLHeight).toDouble());
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75;
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75;
                if ((originalImage.getHeight()).remainder(2) != 0) {
                    openGLESImageProperties.scaleX2 += 1.0 / (openGLWidth).toDouble();
                    openGLESImageProperties.scaleY2 += 1.0 / (openGLHeight).toDouble();
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage);
            } else {
                image = originalImage;
                final OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(SwtOpenGLESImageBridge.addImage(this.openGLUtil, image));
                final OpenGLESImageProperties openGLESImageProperties = openGLESImage.openGLESImageProperties;
                openGLESImageProperties.scaleX2 = (((width).toDouble()) / (openGLESImage.getWidth()).toDouble());
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = (((height).toDouble()) / (openGLESImage.getHeight()).toDouble());
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                if (image.getName().startsWith(this.INFORMATION)) {
                    openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate();
                    final OpenGLESDeviceImageTranslate openGLESDeviceImageTranslate = (openGLESImage.openGLESImageTranslate as OpenGLESDeviceImageTranslate);
                    openGLESDeviceImageTranslate.translateX = (displayInfoSingleton.getLastWidth()).toDouble() / 1.4 / openGLESImageProperties.scaleX;
                    openGLESDeviceImageTranslate.translateY = (displayInfoSingleton.getLastHeight() ~/ 4).toDouble() / openGLESImageProperties.scaleY;
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.25;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.25;
                } else {
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75;
                    if (image.getName().startsWith(this.LEADERBOARD)) {
                        openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate();
                        final OpenGLESDeviceImageTranslate openGLESDeviceImageTranslate = (openGLESImage.openGLESImageTranslate as OpenGLESDeviceImageTranslate);
                        openGLESDeviceImageTranslate.translateX = (-displayInfoSingleton.getLastWidth() ~/ 40).toDouble() / openGLESImageProperties.scaleX;
                    }
                    if (image.getName().startsWith(this.LEADERBOARD)) {
                    } else {
                        openGLESImageProperties.scaleX = 1.0;
                        openGLESImageProperties.scaleY = 1.0;
                    }
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage);
            }
        } else {
            if (originalImage2.isMutable() && mutable) {
                final SwtMutableImage originalMutableImage = (originalImage2 as SwtMutableImage);
                if (originalMutableImage.getImage() != null) {
                    final ImageData imageData2 = originalMutableImage.image.getImageData();
                    final ImageData imageData = imageData2.scaledTo(width, height);
                    image = SwtMutableImage(SwtDeviceComponent.createImage(imageData));
                } else {
                    image = SwtMutableImage.with2(originalMutableImage.getName(), PostLoadSwtMutableImageProcessor(originalMutableImage));
                }
            } else {
                final SwtImmutableImage originalImmutableImage = (originalImage2 as SwtImmutableImage);
                if (originalImmutableImage.getImage() != null) {
                    final ImageData imageData2 = originalImmutableImage.image.getImageData();
                    final ImageData imageData = imageData2.scaledTo(width, height);
                    image = SwtImmutableImage.with2(originalImage.getName(), SwtDeviceComponent.createImage(imageData));
                } else {
                    image = SwtImmutableImage.with2(originalImmutableImage.getName(), PostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            }
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        }
        return (image) as dynamic;
    }
    

    Image createImageScale(Image originalImage, double canvasScale, bool resize) {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        int newWidth = JMath.toInt32(((originalImage.getWidth()).toDouble() * canvasScale));
        int newHeight = JMath.toInt32(((originalImage.getHeight()).toDouble() * canvasScale));
        if (resize) {
            if (newWidth < newHeight) {
                newWidth = newHeight;
            }
            if (newHeight < newWidth) {
                newHeight = newWidth;
            }
        }
        final Image image = this.createImageWH(originalImage, newWidth, newHeight, true);
        if (image.isMutable()) {
            ImageData originalImageData = ((originalImage.getImage() as Image)).getImageData();
            final SwtMutableImage mutableImage2 = (image as SwtMutableImage);
            final int halfWidthDelta = (newWidth - originalImage.getWidth()) ~/ 2;
            final int halfHeightDelta = (newHeight - originalImage.getHeight()) ~/ 2;
            final List<int> originalPixelArray = List<int>.filled((originalImage.getWidth() * originalImage.getHeight()).toInt(), 0);
            final List<int> newPixelArray = List<int>.filled((image.getWidth() * image.getHeight()).toInt(), 0);
            final int width = originalImage.getWidth();
            final int height = originalImage.getHeight();
            for (int i = 0; i < height; i++) {
                originalImageData.getPixels(0, i, width, originalPixelArray, (i * width));
            }
            for (int index = halfWidthDelta; index < width; index++) {
                for (int index2 = halfHeightDelta; index2 < height; index2++) {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            ((mutableImage2.getImage() as Image)).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        } else {
            final SwtImmutableImage originalImmutableImage = (image as SwtImmutableImage);
            ImageData originalImageData = ((originalImage.getImage() as Image)).getImageData();
            final int halfWidthDelta = (newWidth - originalImage.getWidth()) ~/ 2;
            final int halfHeightDelta = (newHeight - originalImage.getHeight()) ~/ 2;
            final List<int> originalPixelArray = List<int>.filled((originalImage.getWidth() * originalImage.getHeight()).toInt(), 0);
            final List<int> newPixelArray = List<int>.filled((image.getWidth() * image.getHeight()).toInt(), 0);
            final int width = originalImage.getWidth();
            final int height = originalImage.getHeight();
            for (int i = 0; i < height; i++) {
                originalImageData.getPixels(0, i, width, originalPixelArray, (i * width));
            }
            for (int index = halfWidthDelta; index < width; index++) {
                for (int index2 = halfHeightDelta; index2 < height; index2++) {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            ((originalImmutableImage.getImage() as Image)).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        }
    }
}

