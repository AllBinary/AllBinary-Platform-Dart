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
// package org.allbinary.graphics.opengles.renderer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/egl/EGLConfig.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/org/allbinary/emulator/InitEmulatorFactory.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/renderer/RendererStrings.dart';

class EmulatorCustomRenderer {
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late RendererStrings renderStrings;

    // Java field initializers run after the base constructor
    void initFieldsEmulatorCustomRenderer() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.renderStrings = RendererStrings.getInstance();
    }

    EmulatorCustomRenderer() {
        this.initFieldsEmulatorCustomRenderer();
    }
    

    void onSurfaceCreated(GL10 gl, EGLConfig eglConfig) {
        this.logUtil.putF(this.commonStrings.START, this, this.renderStrings.ON_SURFACE_CREATED);
        final InitEmulatorFactory initEmulatorFactory = InitEmulatorFactory.getInstance();
        if (!initEmulatorFactory.isInitEmulator()) {
            try {
                final String WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization";
                while (!initEmulatorFactory.isInitEmulator()) {
                    PreLogUtil.put(WAIT_FOR_EMULATOR, this, this.renderStrings.ON_SURFACE_CREATED);
                    Thread.sleep(180);
                }
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
                }
            }
        }
    }
}

