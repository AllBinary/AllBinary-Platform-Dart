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
import 'package:allbinary/java/nio/ByteBuffer.dart';
import 'package:allbinary/java/nio/ByteOrder.dart';
import 'package:allbinary/java/nio/FloatBuffer.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLLogUtil.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/opengles/GLUtil.dart';
import 'package:allbinary/org/allbinary/platform/graphics/PlatformBitmapBaseFactory.dart';
import 'package:allbinary/org/allbinary/platform/opengles/PlatformTextureBaseFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';

//This is not actually VBO impl
class OpenGLESGL11VBOImage extends OpenGLESImage {
    late GLUtil glUtil;
    late FloatBuffer textureVertexFloatBuffer;
    late List<double> regionRectangleFloatArray;
    late FloatBuffer regionRectangleVertexFloatBuffer;
    late List<double> regionTextureRectangleFloatArray;
    late FloatBuffer regionTextureVertexFloatBuffer;

    // Java field initializers run after the base constructor
    void initFieldsOpenGLESGL11VBOImage() {
    this.glUtil = GLUtil.getInstance();
    this.textureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
    this.regionRectangleFloatArray = <double>[0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0];
    this.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 3).order(ByteOrder.nativeOrder()).asFloatBuffer();
    this.regionTextureRectangleFloatArray = List<double>.filled(8, 0.0);
    this.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
    }
    

    OpenGLESGL11VBOImage(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory) : super(image, bitmapFactory, textureFactory) {
        this.initFieldsOpenGLESGL11VBOImage();
        
        this.initVertices();
        this.regionRectangleVertexFloatBuffer.put(FloatBuffer.wrap(this.regionRectangleFloatArray));
        this.regionTextureVertexFloatBuffer.put(FloatBuffer.wrap(this.regionTextureRectangleFloatArray));
    }
    

    void initVertices() {
        this.textureVertexFloatBuffer.put(0.0);
        this.textureVertexFloatBuffer.put(1.0);
        this.textureVertexFloatBuffer.put(1.0);
        this.textureVertexFloatBuffer.put(1.0);
        this.textureVertexFloatBuffer.put(0.0);
        this.textureVertexFloatBuffer.put(0.0);
        this.textureVertexFloatBuffer.put(1.0);
        this.textureVertexFloatBuffer.put(0.0);
        this.textureVertexFloatBuffer.rewind();
    }
    

    @override
    void set(covariant GL gl) {
        final GL10 gl10 = ((gl as dynamic) as GL10);
        if (super.initTexture(gl10)) {
            this.textureFactory.load(gl10, GL10.GL_TEXTURE_2D, 0, this, 0, true);
            gl10.glDisable(GL10.GL_TEXTURE_2D);
            OpenGLLogUtil.getInstance().logError(gl10, this);
        }
    }
    

    @override
    void drawRegion(covariant GL10 gl, int viewHeight, double x_src, double y_src, double width, double height, int x, int y, int z) {
        this.regionRectangleFloatArray[0] = (x).toDouble();
        this.regionRectangleFloatArray[7] = (viewHeight - y).toDouble();
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
        this.regionRectangleFloatArray[3] = (x).toDouble() + width;
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = (x).toDouble();
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.regionTextureRectangleFloatArray[0] = x_src / (this.getWidth()).toDouble();
        this.regionTextureRectangleFloatArray[1] = (y_src + height) / (this.getHeight()).toDouble();
        this.regionTextureRectangleFloatArray[2] = (x_src + width) / (this.getWidth()).toDouble();
        this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1];
        this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0];
        this.regionTextureRectangleFloatArray[5] = y_src / (this.getHeight()).toDouble();
        this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2];
        this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5];
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glEnable(GL10.GL_TEXTURE_2D);
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        this.glUtil.position(this.regionTextureVertexFloatBuffer, 0);
        gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.regionTextureVertexFloatBuffer);
        gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(GL10.GL_TEXTURE_2D);
    }
    

    @override
    void draw(covariant GL10 gl, int x, int y, int z) {
        this.regionRectangleFloatArray[0] = (x).toDouble();
        this.regionRectangleFloatArray[7] = ((DisplayInfoSingleton.getInstance().getLastHeight() - y)).toDouble();
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - (this.getHeight()).toDouble();
        this.regionRectangleFloatArray[3] = ((x + this.getWidth())).toDouble();
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = (x).toDouble();
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glEnable(GL10.GL_TEXTURE_2D);
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        this.glUtil.position(this.textureVertexFloatBuffer, 0);
        gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.textureVertexFloatBuffer);
        gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(GL10.GL_TEXTURE_2D);
    }
}

