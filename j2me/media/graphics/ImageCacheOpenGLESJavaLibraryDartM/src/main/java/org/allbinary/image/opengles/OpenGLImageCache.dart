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
import 'package:allbinary/java/io/InputStream.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/javax/microedition/lcdui/NullImage.dart';
import 'package:allbinary/org/allbinary/device/NullGL10.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/renderer/AllBinaryRendererBase3.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/image/ImageCache.dart';
import 'package:allbinary/org/allbinary/image/ImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/image/PreResourceImageUtil.dart';
import 'package:allbinary/org/allbinary/thread/SynchObject.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';

//ImageCacheOpenGLESJavaLibrary
class OpenGLImageCache extends ImageCache {
    late ImageCache imageCache;
    late PreResourceImageUtil preResourceImageUtil;
    late GL10 gl;
    late SynchObject lock;
    late BasicArrayList list;
    late AllBinaryRendererBase3 renderer;

    // Java field initializers run after the base constructor
    void initFieldsOpenGLImageCache() {
    this.imageCache = ImageCacheFactory.getInstance();
    this.preResourceImageUtil = PreResourceImageUtil.getInstance();
    this.gl = NullGL10.NULL_GL10;
    this.lock = SynchObject();
    this.list = BasicArrayListD();
    this.renderer = AllBinaryRendererBase3();
    }
    

    OpenGLImageCache() {
        this.initFieldsOpenGLImageCache();
    }
    

    @override
    void addListener(dynamic renderer) {
        this.renderer = ((renderer as dynamic) as AllBinaryRendererBase3);
    }
    

    void update(GL10 gl) {
        this.gl = gl;
        {
            for (int index = this.list.size() - 1; index >= 0; index--) {
                OpenGLESImage openGLESImage = ((this.list.objectArray[index]! as OpenGLESImage));
                if (openGLESImage != OpenGLESImage.NULL_OPENGL_IMAGE) {
                    openGLESImage.set(gl);
                }
            }
        }
    }
    

    @override
    Image createImage(covariant String caller, int width, int height) {
        int textureSize = width;
        if (height > width) {
            textureSize = height;
        }
        while (((textureSize).remainder(4)) != 0) {
            textureSize++;
        }
        width = textureSize;
        height = textureSize;
        final Image image2 = this.imageCache.get(caller, width, height);
        final Image image = this.preResourceImageUtil.encapsulate(image2);
        {
            if (image != NullImage.NULL_IMAGE) {
                this.list.add(image);
            }
        }
        return image;
    }
    

    @override
    Image createImageFromInputStream(dynamic key, covariant InputStream inputStream) {
        final Image cachedImage = this.imageCache.getWithKey(key);
        final Image image = this.preResourceImageUtil.encapsulate(cachedImage);
        {
            if (image != NullImage.NULL_IMAGE) {
                this.list.add(image);
            }
        }
        return image;
    }
    

    GL10 getGlP() {
        return this.gl;
    }
    

    @override
    void init(covariant Image image) {
        try {
            {
                if (this.list.contains(image)) {
                    throw JException('RuntimeException', '');
                }
                this.list.add(image);
            }
            this.renderer.add(image);
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            }
        }
    }
}

