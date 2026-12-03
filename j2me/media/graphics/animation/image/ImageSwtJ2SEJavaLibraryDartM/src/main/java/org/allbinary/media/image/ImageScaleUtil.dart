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
import 'package:allbinary/org/allbinary/image/ImageCache.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/media/image/ImageCopyUtil.dart';

class ImageScaleUtil {
    static final ImageScaleUtil instance = ImageScaleUtil();
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late ImageCopyUtil imageCopyUtil;
    late GameFeatureFactory gameFeatureFactory;
    late Features features;
    late String NO_COPY;

    // Java field initializers run after the base constructor
    void initFieldsImageScaleUtil() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.imageCopyUtil = ImageCopyUtil.getInstance();
    this.gameFeatureFactory = GameFeatureFactory.getInstance();
    this.features = Features.getInstance();
    this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
    }
    

    static ImageScaleUtil getInstance() {
        return ImageScaleUtil.instance;
    }
    

    ImageScaleUtil() {
        this.initFieldsImageScaleUtil();
    }
    

    Image createImage2(ImageCache imageCache, Image originalImage, double scaleNominatorX, double scaleDenominatorX, double scaleNominatorY, double scaleDenominatorY, bool cached) {
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true);
    }
    

    Image createImage3(ImageCache imageCache, Image originalImage, double scaleNominatorX, double scaleDenominatorX, double scaleNominatorY, double scaleDenominatorY, bool cached, bool mutable) {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        final int width = originalImage.getWidth();
        final int height = originalImage.getHeight();
        final double scaleX = scaleNominatorX / scaleDenominatorX;
        final double scaleY = scaleNominatorY / scaleDenominatorY;
        final Image scaledImage = this.imageCopyUtil.createImageWH(originalImage, JMath.toInt32((scaleX * (width).toDouble())), JMath.toInt32((scaleY * (height).toDouble())), mutable);
        return scaledImage;
    }
    

    void scale2(Image originalImage, List<Image?> originalImageArray, List<Image?> ximageToShowArray, int unused, double scaleX, double scaleY, double maxScaleX, double maxScaleY) {
        this.scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true);
    }
    

    void scale(Image originalImage, List<Image?> originalImageArray, List<Image?> ximageToShowArray, int unused, double scaleX, double scaleY, double maxScaleX, double maxScaleY, bool mutable) {
        final int width = originalImage.getWidth();
        final int height = originalImage.getHeight();
        final Image scaledImage = this.imageCopyUtil.createImageWH(originalImage, JMath.toInt32((scaleX * (width).toDouble())), JMath.toInt32((scaleY * (height).toDouble())), mutable);
        originalImageArray[0] = scaledImage;
    }
}

