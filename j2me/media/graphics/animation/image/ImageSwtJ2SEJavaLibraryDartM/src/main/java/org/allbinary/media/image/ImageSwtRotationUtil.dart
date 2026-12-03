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
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeatureFactory.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/eclipse/swt/SWT.dart';
import 'package:allbinary/org/eclipse/swt/graphics/GC.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageData.dart';
import 'package:allbinary/org/eclipse/swt/graphics/Image.dart';
import 'package:allbinary/org/allbinary/media/image/ImageUtil.dart';

class ImageSwtRotationUtil {
    static final ImageSwtRotationUtil instance = ImageSwtRotationUtil();
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late ImageUtil imageUtil;
    late GameFeatureFactory gameFeatureFactory;
    late Features features;
    late String NO_COPY;

    // Java field initializers run after the base constructor
    void initFieldsImageSwtRotationUtil() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.imageUtil = ImageUtil.getInstance();
    this.gameFeatureFactory = GameFeatureFactory.getInstance();
    this.features = Features.getInstance();
    this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
    }
    

    static ImageSwtRotationUtil getInstance() {
        return ImageSwtRotationUtil.instance;
    }
    

    ImageSwtRotationUtil() {
        this.initFieldsImageSwtRotationUtil();
    }
    

    Image getRotatedImage(Image bufferedImage, int totalAngle) {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
    }
    

    Image getRotatedImage2(Image bufferedImage, Image newBufferedImage, GC gc, double angle) {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
    }
    

    Image rotateImage(Image originalSwtImage, Image newSwtImage, GC gc, int totalAngle) {
        return this.getRotatedImage2(originalSwtImage, newSwtImage, gc, (totalAngle).toDouble());
    }
    

    Image getRotatedImageSWT(Image bufferedImage, Image newSwtImage, GC gc, int totalAngle) {
        return this.getRotatedImage2(bufferedImage, newSwtImage, gc, (totalAngle).toDouble());
    }
    

    List<Image?> getRotatedImages(Image bufferedImage, int numberOfFrames, int totalAngle) {
        final List<Image?> bufferedImageArray = List<Image?>.filled(numberOfFrames, null);
        int angle = 0;
        final int size = bufferedImageArray.length;
        for (int index = 0; index < size; index++) {
            angle = ((totalAngle ~/ size) * index) as int;
            bufferedImageArray[index] = this.getRotatedImage(bufferedImage, angle);
        }
        return bufferedImageArray;
    }
    

    Image createSpriteImage(List<Image?> bufferedImageArray) {
        int columns = 9;
        int rows = 0;
        final int size = bufferedImageArray.length;
        if (size < columns) {
            columns = size;
        }
        rows = (size ~/ columns);
        if ((size).remainder(columns) != 0) {
            rows++;
        }
        final Image firstBufferedImage = bufferedImageArray[0]!;
        ImageData imageData = firstBufferedImage.getImageData();
        final Image bufferedImage = this.imageUtil.create((imageData.width * columns).toInt(), (imageData.height * rows).toInt());
        final GC gc = GC.with1(bufferedImage);
        gc.setAntialias(SWT.ON);
        gc.setInterpolation(SWT.HIGH);
        int columnIndex = 0;
        int rowIndex = 0;
        late Image nextBufferedImage;
        for (int index = 0; index < size; index++) {
            if (index ~/ 9 != 0 && (index).remainder(9) == 0) {
                rowIndex++;
                columnIndex = 0;
            }
            nextBufferedImage = bufferedImageArray[index]!;
            imageData = nextBufferedImage.getImageData();
            gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, (imageData.width * columnIndex).toInt(), (imageData.height * rowIndex).toInt(), imageData.width, imageData.height);
            columnIndex++;
        }
        gc.dispose();
        return bufferedImage;
    }
}

