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
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLLogUtil.dart';
import 'package:allbinary/org/allbinary/opengles/GLUtil.dart';
import 'package:allbinary/org/allbinary/platform/graphics/PlatformBitmapBaseFactory.dart';
import 'package:allbinary/org/allbinary/platform/opengles/PlatformTextureBaseFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImageDraw.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImageProperties.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImageProcessor.dart';

class OpenGLESGL10Image extends OpenGLESImage {
    late FloatBuffer textureVertexFloatBuffer;
    late OpenGLESImageDraw realOpenGLESImageDraw;
    late OpenGLESImageDraw openGLESImageDraw;

    // Java field initializers run after the base constructor
    void initFieldsOpenGLESGL10Image() {
    this.textureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
    this.realOpenGLESImageDraw = (() {
            final GLUtil glUtil = GLUtil.getInstance();
            final DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
            final FloatBuffer textureVertexFloatBuffer = this.textureVertexFloatBuffer;
            final List<double> regionTextureRectangleFloatArray = List<double>.filled(8, 0.0);
            final FloatBuffer regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
            final List<double> regionRectangleFloatArray = <double>[0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0];
            final FloatBuffer regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 3).order(ByteOrder.nativeOrder()).asFloatBuffer();
            final OpenGLESImageProperties openGLESImageProperties = this.openGLESImageProperties;
        return JOpenGLESGL10ImageAnon1((JOpenGLESGL10ImageAnon1 jthis, dynamic gl, dynamic viewHeight, dynamic x_src, dynamic y_src, dynamic width, dynamic height, dynamic x, dynamic y, dynamic z) {
            final int imageWidth = this.getWidth();
            final int imageHeight = this.getHeight();
            regionRectangleFloatArray[7] = (viewHeight).toDouble();
            regionRectangleFloatArray[1] = regionRectangleFloatArray[7] - height;
            regionRectangleFloatArray[3] = width;
            regionRectangleFloatArray[4] = regionRectangleFloatArray[1];
            regionRectangleFloatArray[9] = regionRectangleFloatArray[3];
            regionRectangleFloatArray[10] = regionRectangleFloatArray[7];
            regionTextureRectangleFloatArray[0] = x_src / imageWidth;
            regionTextureRectangleFloatArray[1] = (y_src + height) / imageHeight;
            regionTextureRectangleFloatArray[2] = (x_src + width) / imageWidth;
            regionTextureRectangleFloatArray[3] = regionTextureRectangleFloatArray[1];
            regionTextureRectangleFloatArray[4] = regionTextureRectangleFloatArray[0];
            regionTextureRectangleFloatArray[5] = y_src / imageHeight;
            regionTextureRectangleFloatArray[6] = regionTextureRectangleFloatArray[2];
            regionTextureRectangleFloatArray[7] = regionTextureRectangleFloatArray[5];
            final double u_center = (regionTextureRectangleFloatArray[0] + regionTextureRectangleFloatArray[2]) / 2.0;
            final double v_center = (regionTextureRectangleFloatArray[5] + regionTextureRectangleFloatArray[1]) / 2.0;
            glUtil.rotateUVs(regionTextureRectangleFloatArray, (-openGLESImageProperties.angle).toDouble(), u_center, v_center);
            gl.glPushMatrix();
            final OpenGLESImageProcessor imageProcessor = this.imageProcessor;
            this.openGLESImageTranslate.translate(gl, this, (x).toDouble(), (-y).toDouble());
            imageProcessor.scale(gl, openGLESImageProperties.scaleX, openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl, openGLESImageProperties.redf, openGLESImageProperties.greenf, openGLESImageProperties.bluef, openGLESImageProperties.alphaf);
            this.openGLESImageTranslate.translate2(gl, this);
            regionRectangleVertexFloatBuffer.put(regionRectangleFloatArray);
            glUtil.position(regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer(3, GL10.GL_FLOAT, 0, regionRectangleVertexFloatBuffer);
            gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
            gl.glEnable(GL10.GL_TEXTURE_2D);
            gl.glBindTexture(GL10.GL_TEXTURE_2D, openGLESImageProperties.textureID);
            gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            regionTextureVertexFloatBuffer.put(regionTextureRectangleFloatArray);
            glUtil.position(regionTextureVertexFloatBuffer, 0);
            gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, regionTextureVertexFloatBuffer);
            gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4);
            gl.glDisableClientState(GL10.GL_VERTEX_ARRAY);
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            gl.glDisable(GL10.GL_TEXTURE_2D);
            gl.glPopMatrix();
        }, (JOpenGLESGL10ImageAnon1 jthis, dynamic gl, dynamic x, dynamic y, dynamic z) {
            final int width = this.getWidth();
            final int height = this.getHeight();
            regionRectangleFloatArray[7] = (displayInfoSingleton.getLastHeight()).toDouble();
            regionRectangleFloatArray[1] = regionRectangleFloatArray[7] - height;
            regionRectangleFloatArray[3] = (width).toDouble();
            regionRectangleFloatArray[4] = regionRectangleFloatArray[1];
            regionRectangleFloatArray[9] = regionRectangleFloatArray[3];
            regionRectangleFloatArray[10] = regionRectangleFloatArray[7];
            regionTextureRectangleFloatArray[0] = 0.0;
            regionTextureRectangleFloatArray[1] = 1.0;
            regionTextureRectangleFloatArray[2] = 1.0;
            regionTextureRectangleFloatArray[3] = 1.0;
            regionTextureRectangleFloatArray[4] = 0.0;
            regionTextureRectangleFloatArray[5] = 0.0;
            regionTextureRectangleFloatArray[6] = 1.0;
            regionTextureRectangleFloatArray[7] = 0.0;
            gl.glPushMatrix();
            this.openGLESImageTranslate.translate(gl, this, (x).toDouble(), (-y).toDouble());
            final OpenGLESImageProcessor imageProcessor = this.imageProcessor;
            imageProcessor.scale(gl, openGLESImageProperties.scaleX, openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl, openGLESImageProperties.redf, openGLESImageProperties.greenf, openGLESImageProperties.bluef, openGLESImageProperties.alphaf);
            this.openGLESImageTranslate.translate2(gl, this);
            regionRectangleVertexFloatBuffer.put(regionRectangleFloatArray);
            glUtil.position(regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer(3, GL10.GL_FLOAT, 0, regionRectangleVertexFloatBuffer);
            gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
            gl.glEnable(GL10.GL_TEXTURE_2D);
            gl.glBindTexture(GL10.GL_TEXTURE_2D, openGLESImageProperties.textureID);
            gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            glUtil.rotateUVs(regionTextureRectangleFloatArray, (-openGLESImageProperties.angle).toDouble(), 0.5, 0.5);
            glUtil.position(textureVertexFloatBuffer, 0);
            textureVertexFloatBuffer.put(regionTextureRectangleFloatArray);
            glUtil.position(textureVertexFloatBuffer, 0);
            gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, textureVertexFloatBuffer);
            gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4);
            gl.glDisableClientState(GL10.GL_VERTEX_ARRAY);
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            gl.glDisable(GL10.GL_TEXTURE_2D);
            gl.glPopMatrix();
        });
    })();
    this.openGLESImageDraw = OpenGLESImageDraw.getInstance();
    }
    

    OpenGLESGL10Image(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory) : super(image, bitmapFactory, textureFactory) {
        this.initFieldsOpenGLESGL10Image();
        
        this.initVertices();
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
            this.openGLESImageDraw = this.realOpenGLESImageDraw;
            OpenGLLogUtil.getInstance().logError(gl10, this);
        }
    }
    

    @override
    void drawRegion(covariant GL10 gl, int viewHeight, double x_src, double y_src, double width, double height, int x, int y, int z) {
        this.openGLESImageDraw.drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z);
    }
    

    @override
    void draw(covariant GL10 gl, int x, int y, int z) {
        this.openGLESImageDraw.draw(gl, x, y, z);
    }
}

// The Java anonymous class of OpenGLESImageDraw: its methods call the closures of the creation site
class JOpenGLESGL10ImageAnon1 extends OpenGLESImageDraw {
    final Function jf_drawRegion_1;
    final Function jf_draw_2;

    JOpenGLESGL10ImageAnon1(this.jf_drawRegion_1, this.jf_draw_2) : super();

    @override
    void drawRegion(dynamic gl, dynamic viewHeight, dynamic x_src, dynamic y_src, dynamic width, dynamic height, dynamic x, dynamic y, dynamic z) {
        this.jf_drawRegion_1(this, gl, viewHeight, x_src, y_src, width, height, x, y, z);
    }

    @override
    void draw(dynamic gl, dynamic x, dynamic y, dynamic z) {
        this.jf_draw_2(this, gl, x, y, z);
    }
}

