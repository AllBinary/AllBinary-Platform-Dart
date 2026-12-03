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
import 'package:allbinary/org/allbinary/media/image/ImageCopyUtil.dart';

class ImageJ2MEScaleUtil {
    static final ImageJ2MEScaleUtil instance = ImageJ2MEScaleUtil();
    

    static ImageJ2MEScaleUtil getInstance() {
        return ImageJ2MEScaleUtil.instance;
    }
    

    ImageJ2MEScaleUtil() {
    }
    

    List<Image?> scaleArray(List<Image?> images, int width, int height) {
        final List<Image?> scaledImages = List<Image?>.filled(images.length, null);
        for (int index = images.length; --index >= 0; ) {
            scaledImages[index] = this.scale(images[index]!, width, height);
        }
        return scaledImages;
    }
    

    Image scale(Image image, int width, int height) {
        final Image scaledImage = ImageCopyUtil.getInstance().createImageWH(image, width, height, true);
        return scaledImage;
    }
}

