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
// package org.allbinary.opengles

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/nio/Buffer.dart';
import 'package:allbinary/java/nio/ByteBuffer.dart';
import 'package:allbinary/java/nio/ByteOrder.dart';
import 'package:allbinary/java/nio/FloatBuffer.dart';

class GLUtil {
    static final GLUtil instance = GLUtil();
    int BYTES_PER_FLOAT = 0;
    late FloatBuffer NULL_FLOAT_BUFFER;

    // Java field initializers run after the base constructor
    void initFieldsGLUtil() {
    this.BYTES_PER_FLOAT = 4;
    this.NULL_FLOAT_BUFFER = ByteBuffer.allocateDirect(0).asFloatBuffer();
    }

    GLUtil() {
        this.initFieldsGLUtil();
    }
    

    static GLUtil getInstance() {
        return GLUtil.instance;
    }
    

    FloatBuffer makeFloatBuffer3(double p_a, double p_b, double p_c) {
        final ByteBuffer b = ByteBuffer.allocateDirect(3 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        final FloatBuffer buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        this.position(buffer, 0);
        return buffer;
    }
    

    FloatBuffer makeFloatBuffer4(double p_a, double p_b, double p_c, double p_d) {
        final ByteBuffer b = ByteBuffer.allocateDirect(4 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        final FloatBuffer buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        buffer.put(p_d);
        this.position(buffer, 0);
        return buffer;
    }
    

    FloatBuffer makeFloatBuffer(ByteBuffer byteBuffer) {
        final ByteBuffer b = ByteBuffer.allocateDirect(byteBuffer.limit() * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        final FloatBuffer buffer = b.asFloatBuffer();
        int unsigned = 0;
        double v = 0.0;
        while (byteBuffer.hasRemaining()) {
            unsigned = (byteBuffer.get()) & 0xFF;
            v = ((unsigned).toDouble()) / 255.0;
            buffer.put(v);
        }
        this.position(buffer, 0);
        return buffer;
    }
    

    Buffer position(Buffer buffer, int newPosition) {
        return buffer.position(newPosition);
    }
    

    void rotateUVs(List<double> uvs, double angleDegrees, double pivotU, double pivotV) {
        final double angleRad = JMath.toRadians(angleDegrees);
        final double cosA = JMath.cos(angleRad);
        final double sinA = JMath.sin(angleRad);
        for (int i = 0; i < uvs.length; i += (2) as int) {
            double u = uvs[i];
            double v = uvs[i + 1];
            double du = u - pivotU;
            double dv = v - pivotV;
            double ru = (du * cosA - dv * sinA) + pivotU;
            double rv = (du * sinA + dv * cosA) + pivotV;
            uvs[i] = ru;
            uvs[i + 1] = rv;
        }
    }
}

