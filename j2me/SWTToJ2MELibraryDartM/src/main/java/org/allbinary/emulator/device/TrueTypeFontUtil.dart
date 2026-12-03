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
// package org.allbinary.emulator.device

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/eclipse/swt/SWT.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageData.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageLoader.dart';
import 'package:allbinary/org/eclipse/swt/graphics/PaletteData.dart';
import 'package:allbinary/org/allbinary/AvianUtil.dart';
import 'package:allbinary/org/allbinary/data/resource/ResourceUtil.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/CanvasStrings.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLCapabilities.dart';
import 'package:allbinary/org/allbinary/image/PreResourceImageUtil.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/emulator/device/TrueTypeFontUtilBase.dart';

//TTF
class TrueTypeFontUtil extends TrueTypeFontUtilBase {
    static final TrueTypeFontUtil instance = TrueTypeFontUtil();
    late PreResourceImageUtil preResourceImageUtil;
    late List<double> widthFloatArray;
    dynamic fontImage;
    double widthScale = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsTrueTypeFontUtil() {
    this.preResourceImageUtil = PreResourceImageUtil.getInstance();
    
    this.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE;
    
    }
    

    static TrueTypeFontUtil getInstance() {
        return TrueTypeFontUtil.instance;
    }
    

    TrueTypeFontUtil() : super(2) {
        this.initFieldsTrueTypeFontUtil();
        
        if (AvianUtil.isAvian()) {
            this.widthFloatArray = <double>[1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0];
        } else {
            this.widthFloatArray = <double>[1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0];
        }
        this.widthScale = ((this.scale == 2) ? 1.2 : 1.0);
    }
    

    Image getFontBitmapGL(GL10 gl, String filename, int cellSize, BasicColor basicColor) {
        try {
            if (this.fontImage == OpenGLESImage.NULL_OPENGL_IMAGE) {
                final CanvasStrings canvasStrings = CanvasStrings.getInstance();
                final OpenGLCapabilities openGLCapabilities = OpenGLCapabilities.getInstance();
                if (openGLCapabilities.isTextureSizeValid(1024) && this.scale == 2) {
                    final String FONT_ATLAS_1024 = "/font_1024.png";
                    final Image image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_1024));
                    image.setName(canvasStrings.FONT_ATLAS);
                    this.fontImage = (this.preResourceImageUtil.encapsulate(image) as OpenGLESImage);
                } else if (openGLCapabilities.isTextureSizeValid(512)) {
                    final String FONT_ATLAS_512 = "/font_512.png";
                    final Image image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512));
                    image.setName(canvasStrings.FONT_ATLAS);
                    this.fontImage = (this.preResourceImageUtil.encapsulate(image) as OpenGLESImage);
                } else {
                    final String FONT_ATLAS_512 = "/font_512.png";
                    final Image image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512));
                    image.setName(canvasStrings.FONT_ATLAS);
                    this.fontImage = (this.preResourceImageUtil.encapsulate(image) as OpenGLESImage);
                }
                return this.fontImage;
            } else {
                return this.fontImage;
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e);
            throw JException('RuntimeException', '');
            }
        }
    }
    

    void saveFontAtlasAsFile() {
        final Image image = this.getFontBitmap(null, this.cellSize, BasicColorFactory.getInstance().WHITE);
        final ImageLoader imageLoader = ImageLoader();
        final int width = image.getWidth();
        final int height = image.getHeight();
        final List<int> pixels = List<int>.filled(width * height, 0);
        image.getRGB(pixels, 0, width, 0, 0, width, height);
        final ImageData imageData = ImageData(width, height, 32, PaletteData.with3(0xFF0000, 0xFF00, 0xFF));
        for (int index = 0; index < pixels.length; index++) {
            pixels[index] &= 0xFFFFFF;
        }
        for (int row = 0; row < height; row++) {
            imageData.setPixels(0, row, width, pixels, row * width);
        }
        imageData.transparentPixel = imageData.getPixel(0, 0);
        imageLoader.data = <ImageData?>[imageData];
        imageLoader.save(CommonSeps.getInstance().PERIOD + CanvasStrings.getInstance().FONT_ATLAS, SWT.IMAGE_PNG);
    }
    

    Image getFontBitmap(dynamic filename, int cellSize, BasicColor basicColor) {
        final int cellsPerRow2 = this.CELLS_PER_ROW * 2;
        final int cellsPerRow3 = this.CELLS_PER_ROW * 3;
        final int cellsPerRow4 = this.CELLS_PER_ROW * 4;
        final int cellsPerRow5 = this.CELLS_PER_ROW * 5;
        final int cellsPerRow6 = this.CELLS_PER_ROW * 6;
        final int cellsPerRow7 = this.CELLS_PER_ROW * 7;
        final Image image = Image.createImageWH(this.textureSize, this.textureSize);
        final Graphics graphics = image.getGraphics();
        graphics.setColor(basicColor.intValue());
        int biggestHeight = 0;
        final Rectangle bounds = Rectangle(PointFactory.getInstance().createXY(0, 0), cellSize, cellSize);
        int x = 0;
        int y = 0;
        for (int index = 0; index < this.size; index++) {
            this.characterArray[0] = this.pattern.charAt(index);
            this.u_characterWidth[index] = bounds.getMaxX();
            if (bounds.getMaxY() - bounds.getPoint().getX() > biggestHeight) {
                biggestHeight = ((bounds.getMaxY() - bounds.getPoint().getX()).toInt()) as int;
            }
            x = ((index % this.CELLS_PER_ROW) * cellSize) as int;
            x += ((cellSize >> 1)) as int;
            x -= ((this.u_characterWidth[index] >> 1)) as int;
            y = -(cellSize >> 1);
            if (index >= this.CELLS_PER_ROW) {
                y += (cellSize) as int;
            }
            if (index >= cellsPerRow2) {
                y += (cellSize) as int;
            }
            if (index >= cellsPerRow3) {
                y += (cellSize) as int;
            }
            if (index >= cellsPerRow4) {
                y += (cellSize) as int;
            }
            if (index >= cellsPerRow5) {
                y += (cellSize) as int;
            }
            if (index >= cellsPerRow6) {
                y += (cellSize) as int;
            }
            if (index >= cellsPerRow7) {
                y += (cellSize) as int;
            }
            y += (cellSize) as int;
            y -= ((cellSize >> 2)) as int;
            graphics.drawChar(this.characterArray[0], x, y, 0);
        }
        return image;
    }
    

    List<int> getFontWidths(String filename, int fontSize) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        for (int index = 0; index < this.size; index++) {
            this.characterArray[0] = this.pattern.charAt(index);
            if (this.characterArray[0] == 32) {
                this.u_characterWidth[index] = (fontSize ~/ 4);
            } else {
                final int shortPatternIndex = this.shortPattern.indexOf(this.characterArray[0]);
                final int w = JMath.toInt32((this.widthFloatArray[shortPatternIndex] / 75.0)) + 19;
                this.u_characterWidth[index] = w;
                if (this.characterArray[0] == 46 || this.characterArray[0] == 49) {
                    this.u_characterWidth[index] += 4;
                }
                if (this.characterArray[0] >= 97 && this.characterArray[0] < 107) {
                    this.u_characterWidth[index] -= 2;
                }
                if (this.characterArray[0] >= 107 && this.characterArray[0] < 118) {
                    this.u_characterWidth[index] -= 4;
                }
                if (this.characterArray[0] >= 118 && this.characterArray[0] < 122) {
                    this.u_characterWidth[index] -= 8;
                }
                if (this.characterArray[0] == 68) {
                    this.u_characterWidth[index] -= 4;
                }
                if (this.characterArray[0] >= 65 && this.characterArray[0] <= 90) {
                    this.u_characterWidth[index] -= 2;
                }
            }
            this.u_characterWidth[index] = JMath.toInt32((this.u_characterWidth[index] * this.widthScale));
        }
        return this.u_characterWidth;
    }
}

