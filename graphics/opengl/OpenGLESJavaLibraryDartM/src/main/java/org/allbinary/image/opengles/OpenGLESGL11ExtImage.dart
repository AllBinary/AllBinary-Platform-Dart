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
import 'package:allbinary/javax/microedition/khronos/opengles/GL.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL11.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL11Ext.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/event/DisplayChangeEvent.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/platform/graphics/PlatformBitmapBaseFactory.dart';
import 'package:allbinary/org/allbinary/platform/opengles/PlatformTextureBaseFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';

//Many devices don't support this even though it is supposed to
class OpenGLESGL11ExtImage extends OpenGLESImage {
    late LogUtil logUtil;
    int a = 0;
    late List<int> rectangle;

    // Java field initializers run after the base constructor
    void initFieldsOpenGLESGL11ExtImage() {
    this.logUtil = LogUtil.getInstance();
    this.a = 0;
    
    }
    

    OpenGLESGL11ExtImage(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory) : super(image, bitmapFactory, textureFactory) {
        this.initFieldsOpenGLESGL11ExtImage();
        
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        this.rectangle = <int>[0, this.getHeight(), this.getWidth(), -this.getHeight()];
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent) {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onResize");
            this.a = ((DisplayInfoSingleton.getInstance().getLastHeight() - this.getHeight()).toInt()) as int;
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onResize", e);
            }
        }
    }
    

    @override
    void set(covariant GL gl) {
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        final GL11 gl11 = ((gl as dynamic) as GL11);
        if (super.initTexture(gl11)) {
            this.textureFactory.load(gl11, GL10.GL_TEXTURE_2D, 0, this, 0, true);
            gl11.glTexParameteriv(GL10.GL_TEXTURE_2D, GL11Ext.GL_TEXTURE_CROP_RECT_OES, this.rectangle, 0);
            gl11.glDisable(GL10.GL_TEXTURE_2D);
            OpenGLLogUtil.getInstance().logError(gl11, this);
        }
    }
    

    @override
    void draw(covariant GL10 gl, int x, int y, int z) {
        gl.glEnable(GL10.GL_TEXTURE_2D);
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        final GL11Ext gl11Ext = ((gl as dynamic) as GL11Ext);
        gl11Ext.glDrawTexfOES((x).toDouble(), ((this.a - y)).toDouble(), (z).toDouble(), (this.getWidth()).toDouble(), (this.getHeight()).toDouble());
        gl.glDisable(GL10.GL_TEXTURE_2D);
    }
}

