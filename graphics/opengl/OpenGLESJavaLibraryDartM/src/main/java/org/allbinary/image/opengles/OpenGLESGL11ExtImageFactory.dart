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
// package org.allbinary.image.opengles

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/platform/graphics/PlatformBitmapBaseFactory.dart';
import 'package:allbinary/org/allbinary/platform/opengles/PlatformTextureBaseFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLImageFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESGL11ExtImage.dart';

class OpenGLESGL11ExtImageFactory extends OpenGLImageFactory {
    

    @override
    Image getInstance3(covariant Image image, covariant PlatformBitmapBaseFactory bitmapFactory, covariant PlatformTextureBaseFactory textureFactory) {
        return OpenGLESGL11ExtImage(image, bitmapFactory, textureFactory);
    }
}

