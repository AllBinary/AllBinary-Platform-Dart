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
import 'package:allbinary/org/eclipse/swt/SWT.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Canvas.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Composite.dart';
import 'package:allbinary/org/eclipse/swt/graphics/GC.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageData.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/eclipse/swt/events/PaintEvent.dart';
import 'package:allbinary/org/eclipse/swt/events/PaintListener.dart';
import 'package:allbinary/org/eclipse/swt/graphics/Transform.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Display.dart';
import 'package:allbinary/org/microemu/app/BareMain.dart';
import 'package:allbinary/org/eclipse/swt/graphics/Image.dart';

class ImageUtil {
    static final ImageUtil instance = ImageUtil();
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late CommonSeps commonSeps;
    late String IIOIMAGE_POOL_NAME;
    late String CREATE_BUFFERED_IMAGE;

    // Java field initializers run after the base constructor
    void initFieldsImageUtil() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME";
    this.CREATE_BUFFERED_IMAGE = "createBufferedImage";
    }
    

    static ImageUtil getInstance() {
        return ImageUtil.instance;
    }
    

    ImageUtil() {
        this.initFieldsImageUtil();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
        }
    }
    

    Image create(int width, int height) {
        final Display display = BareMain.shell.getDisplay();
        return Image(display, width, height);
    }
    

    List<Image?> createBufferedImage(List<Image?> bufferedImageArray, int percent, bool scale) {
        final int size = bufferedImageArray.length;
        final List<Image?> scaledBufferedImageArray = List<Image?>.filled(size, null);
        late Image bufferedImage;
        late ImageData imageData;
        for (int index = 0; index < size; index++) {
            bufferedImage = bufferedImageArray[index]!;
            imageData = bufferedImage.getImageData();
            final int newWidth = (imageData.width * percent ~/ 100);
            final int newHeight = (imageData.height * percent ~/ 100);
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    List<Image?> createBufferedImage2(List<Image?> bufferedImageArray, double percent, bool scale) {
        final int size = bufferedImageArray.length;
        final List<Image?> scaledBufferedImageArray = List<Image?>.filled(size, null);
        late Image bufferedImage;
        late ImageData imageData;
        for (int index = 0; index < size; index++) {
            bufferedImage = bufferedImageArray[index]!;
            imageData = bufferedImage.getImageData();
            final int newWidth = JMath.toInt32(((imageData.width).toDouble() * percent));
            final int newHeight = JMath.toInt32(((imageData.height).toDouble() * percent));
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    List<Image?> createBufferedImage3(List<Image?> bufferedImageArray, int width, int height, bool scale) {
        final int size = bufferedImageArray.length;
        final List<Image?> scaledBufferedImageArray = List<Image?>.filled(size, null);
        for (int index = 0; index < size; index++) {
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImageArray[index]!, width, height, scale);
        }
        return scaledBufferedImageArray;
    }
    

    Image createBufferedImage4(Image bufferedImage, int newWidth, int newHeight) {
        return this.createBufferedImage5(bufferedImage, newWidth, newHeight, true);
    }
    

    Image createBufferedImage5(Image bufferedImage, int newWidth, int newHeight, bool scale) {
        return this.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, false);
    }
    

    Image createBufferedImage6(Image bufferedImage, int newWidth, int newHeight, bool scale, bool allowTranslate) {
        final ImageData imageData = bufferedImage.getImageData();
        final double width = (imageData.width).toDouble();
        final double height = (imageData.height).toDouble();
        final double d_newWidth = (newWidth).toDouble();
        final double d_newHeight = (newHeight).toDouble();
        final double widthRatio = d_newWidth / width;
        final double heightRatio = d_newHeight / height;
        double ratioX = 1.0;
        double ratioY = 1.0;
        if (scale) {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        this.logUtil.putF(StringMaker().appendfloat(width).append(this.commonSeps.FORWARD_SLASH).appendfloat(height).append(this.commonSeps.COLON).appendint(newWidth).append(this.commonSeps.FORWARD_SLASH).appendint(newHeight).append(this.commonSeps.COLON).appendfloat(widthRatio).append(this.commonSeps.FORWARD_SLASH).appendfloat(heightRatio).toString(), this, this.CREATE_BUFFERED_IMAGE);
        double dx = 0.0;
        double dy = 0.0;
        if (!scale && allowTranslate) {
            dx = ((newWidth).toDouble() - width) / 2.0;
            dy = ((newHeight).toDouble() - height) / 2.0;
            this.logUtil.putF(StringMaker().append("Translate dx: ").appendfloat(dx).append(" dy: ").appendfloat(dy).toString(), this, this.CREATE_BUFFERED_IMAGE);
        }
        final Image newBufferedImage = Image(BareMain.shell.getDisplay(), newWidth, newHeight);
        final GC gc = GC.with1(newBufferedImage);
        final Transform affineTransform = Transform(gc.getDevice());
        affineTransform.scale(ratioX, ratioY);
        affineTransform.translate(dx, dy);
        gc.setTransform(affineTransform);
        gc.setAntialias(SWT.ON);
        gc.setInterpolation(SWT.HIGH);
        gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, 0, 0, newWidth, newHeight);
        gc.dispose();
        return newBufferedImage;
    }
    

    Canvas drawTransformedImage(Image image, Composite parent, int dx, int dy, int width, int height) {
        final Canvas imageCanvas = Canvas(parent, SWT.NONE);
        imageCanvas.addPaintListener(JImageUtilAnon1((JImageUtilAnon1 jthis, dynamic event) {
                final GC gc = event.gc;
                final Transform affineTransform = Transform(gc.getDevice());
                affineTransform.translate(dx, dy);
                gc.setAntialias(SWT.ON);
                gc.setInterpolation(SWT.HIGH);
                gc.drawImage(image, 0, 0, image.getBounds().width, image.getBounds().height, 0, 0, width, height);
            }));
        return imageCanvas;
    }
    

    String toString1(Image bufferedImage) {
        final CommonLabels commonLabels = CommonLabels.getInstance();
        final StringMaker stringBuffer = StringMaker();
        final ImageData imageData = bufferedImage.getImageData();
        stringBuffer.append(" org.eclipse.swt.graphics.Image: ");
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(imageData.width);
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(imageData.height);
        stringBuffer.append(" Type: ");
        stringBuffer.appendint(imageData.type);
        return stringBuffer.toString();
    }
}

// The Java anonymous class of PaintListener: its methods call the closures of the creation site
class JImageUtilAnon1 implements PaintListener {
    final Function jf_paintControl_1;

    JImageUtilAnon1(this.jf_paintControl_1);

    void paintControl(dynamic event) {
        this.jf_paintControl_1(this, event);
    }
}

