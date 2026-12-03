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
// package org.allbinary.graphics.opengles

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL11.dart';
import 'package:allbinary/org/allbinary/AndroidUtil.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESGL10ImageFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESGL11VBOImageFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLImageSpecificFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/tokens/Tokenizer.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeature.dart';

class OpenGLCapabilities {
    static final OpenGLCapabilities instance = OpenGLCapabilities();
    late LogUtil logUtil;
    bool CUSTOM_GL_SURFACE_VIEW = false;
    late StringUtil stringUtil;
    bool initialized = false;
    dynamic glVersionString;
    dynamic glShaderVersionString;
    int shaderVersion = 0;
    dynamic glRenderer;
    dynamic glVendor;
    dynamic glExtensions;
    bool possiblyAccelerated = false;
    late String acceleratedString;
    int maxTextureSize = 0;
    late String VERSION_1_0;
    dynamic VERSION_1_1;
    late String VERSION_2_0;
    late String VERSION_3_0;
    late String VERSION_3_1;
    late String VERSION_3_2;
    late String VERSION_HIGHER_THAN_EXISTS;
    late String VERSION_UNK;
    late String GL_EXT_GPU_SHADER_100;
    late String GL_EXT_GPU_SHADER4;
    late String glVersion;
    dynamic glInstanceVersion;
    bool glExtensionDrawTexture = false;
    bool glThreedDrawTexture = false;
    bool glExtensionGPUShader4 = false;
    bool glExtensionGPUShader100 = false;
    bool vertexBufferObjectSupport = false;

    // Java field initializers run after the base constructor
    void initFieldsOpenGLCapabilities() {
    this.logUtil = LogUtil.getInstance();
    this.CUSTOM_GL_SURFACE_VIEW = true;
    this.stringUtil = StringUtil.getInstance();
    this.initialized = false;
    this.glVersionString = this.stringUtil.EMPTY_STRING;
    this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
    this.shaderVersion = 0;
    this.glRenderer = this.stringUtil.EMPTY_STRING;
    this.glVendor = this.stringUtil.EMPTY_STRING;
    this.glExtensions = this.stringUtil.EMPTY_STRING;
    this.possiblyAccelerated = false;
    this.acceleratedString = this.stringUtil.EMPTY_STRING;
    this.maxTextureSize = 64;
    this.VERSION_1_0 = "1.0";
    this.VERSION_1_1 = "1.1";
    this.VERSION_2_0 = "2.0";
    this.VERSION_3_0 = "3.0";
    this.VERSION_3_1 = "3.1";
    this.VERSION_3_2 = "3.2";
    this.VERSION_HIGHER_THAN_EXISTS = "999.999";
    this.VERSION_UNK = "Unk";
    this.GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100";
    this.GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4";
    this.glVersion = this.glVersionString;
    this.glInstanceVersion = this.VERSION_UNK;
    this.glExtensionDrawTexture = false;
    this.glThreedDrawTexture = false;
    this.glExtensionGPUShader4 = false;
    this.glExtensionGPUShader100 = false;
    this.vertexBufferObjectSupport = false;
    }
    

    static OpenGLCapabilities getInstance() {
        return OpenGLCapabilities.instance;
    }
    

    OpenGLCapabilities() {
        this.initFieldsOpenGLCapabilities();
    }
    

    bool isInitialized() {
        return this.initialized;
    }
    

    void requireInitialization() {
    }
    

    void initCapabilities(GL10 gl) {
        final String METHOD_NAME = "initGLCapabilities";
        try {
            final Features features = Features.getInstance();
            final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            final OpenGLImageSpecificFactory openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance();
            final StringMaker stringBuffer = StringMaker();
            this.glVersionString = gl.glGetString(GL10.GL_VERSION);
            final int GL_SHADING_LANGUAGE_VERSION = 0x8b8c;
            this.glShaderVersionString = gl.glGetString(GL_SHADING_LANGUAGE_VERSION);
            if (this.glShaderVersionString == null) {
                this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
            }
            try {
                if (this.glShaderVersionString != null && JString.indexOf(this.glShaderVersionString, 46) >= 0) {
                    final int startIndex = JString.lastIndexOf(this.glShaderVersionString, 32);
                    if (startIndex >= 0) {
                        this.glShaderVersionString = this.glShaderVersionString.substring(startIndex + 1);
                    }
                    this.shaderVersion = int.parse(JString.replace(this.glShaderVersionString, CommonSeps.getInstance().PERIOD, StringUtil.getInstance().EMPTY_STRING));
                }
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                final CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
                }
            }
            this.glRenderer = gl.glGetString(GL10.GL_RENDERER);
            this.glVendor = gl.glGetString(GL10.GL_VENDOR);
            this.glExtensions = gl.glGetString(GL10.GL_EXTENSIONS);
            if (JString.indexOf(this.glExtensions, this.GL_EXT_GPU_SHADER_100) >= 0) {
                this.glExtensionGPUShader100 = true;
            } else {
                this.glExtensionGPUShader100 = false;
            }
            if (JString.indexOf(this.glExtensions, this.GL_EXT_GPU_SHADER4) >= 0) {
                this.glExtensionGPUShader4 = true;
            } else {
                this.glExtensionGPUShader4 = false;
            }
            if (this.glRenderer == null) {
                this.glRenderer = this.stringUtil.EMPTY_STRING;
            }
            if (JString.indexOf(this.glRenderer.toLowerCase(), "pixelflinger") >= 0) {
                this.acceleratedString = "Probably Not for " + this.glRenderer;
                this.possiblyAccelerated = false;
            } else {
                this.acceleratedString = "Probably for " + this.glRenderer;
                this.possiblyAccelerated = true;
            }
            this.glExtensionDrawTexture = false;
            if (this.glVersionString == null) {
                this.glVersionString = this.stringUtil.EMPTY_STRING;
                this.glVersion = this.VERSION_UNK;
            } else if (JString.indexOf(this.glVersionString, " 1.0") >= 0) {
                this.glVersion = this.VERSION_1_0;
            } else if (JString.indexOf(this.glVersionString, " 1.1") >= 0) {
                this.glVersion = this.VERSION_1_1;
            } else {
                this.glVersion = this.VERSION_UNK;
            }
            if ((gl is GL11)) {
                this.glInstanceVersion = this.VERSION_1_1;
            } else if ((gl is GL10)) {
                this.glInstanceVersion = this.VERSION_1_0;
            }
            if (this.glVendor == null) {
                this.glVendor = this.stringUtil.EMPTY_STRING;
            }
            if (this.glExtensions == null) {
                this.glExtensions = this.stringUtil.EMPTY_STRING;
            }
            if (this.possiblyAccelerated) {
                PreLogUtil.put(StringMaker().append("VBO:?").appendboolean((this.glInstanceVersion == this.VERSION_1_1)).append("||").appendboolean(this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)).toString(), this, METHOD_NAME);
                if ((this.glInstanceVersion == this.VERSION_1_1 || this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))) {
                    if (AndroidUtil.isAndroid()) {
                        PreLogUtil.put("VBO implementation was detected, but disabled by default for Android", this, METHOD_NAME);
                    } else {
                        PreLogUtil.put("VBO implementation was detected, but disabled for now", this, METHOD_NAME);
                    }
                }
            }
            final StringUtil stringUtil = StringUtil.getInstance();
            if (features.isDefault(openGLFeatureFactory.OPENGL_AUTO_SELECT)) {
                if (this.vertexBufferObjectSupport) {
                    openGLImageSpecificFactory.setImageFactory(OpenGLESGL11VBOImageFactory());
                } else {
                    stringBuffer.append("OpenGL is on but ");
                    stringBuffer.append(stringUtil.toString1(openGLFeatureFactory.OPENGL_DRAW_TEXTURE));
                    stringBuffer.append(" was not available");
                    PreLogUtil.put(stringBuffer.toString(), this, METHOD_NAME);
                    openGLImageSpecificFactory.setImageFactory(OpenGLESGL10ImageFactory());
                }
            } else {
                stringBuffer.append(stringUtil.toString1(openGLFeatureFactory.OPENGL_AUTO_SELECT));
                stringBuffer.append(" is not on");
                PreLogUtil.put(stringBuffer.toString(), this, METHOD_NAME);
                openGLImageSpecificFactory.setImageFactory(OpenGLESGL10ImageFactory());
            }
            final List<int> maxTextureSizeArray = List<int>.filled(1, 0);
            gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSizeArray, 0);
            this.maxTextureSize = maxTextureSizeArray[0];
            this.initialized = true;
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
            }
        }
    }
    

    bool isExtension(OpenGLFeature gameFeature) {
        int index = JString.indexOf(this.glExtensions, gameFeature.getName());
        if (index >= 0) {
            return true;
        } else {
            return false;
        }
    }
    

    bool isGlExtensionDrawTexture() {
        this.requireInitialization();
        return this.glExtensionDrawTexture;
    }
    

    bool isGlExtensionGPUShader100() {
        return this.glExtensionGPUShader100;
    }
    

    bool isGlExtensionGPUShader4() {
        this.requireInitialization();
        return this.glExtensionGPUShader4;
    }
    

    String getGlVersion() {
        this.requireInitialization();
        return this.glVersion;
    }
    

    String getGlVersionString() {
        this.requireInitialization();
        return this.glVersionString;
    }
    

    String getGlShaderVersion() {
        this.requireInitialization();
        return this.glShaderVersionString;
    }
    

    bool isGlThreedDrawTexture() {
        this.requireInitialization();
        return this.glThreedDrawTexture;
    }
    

    String getGlRenderer() {
        this.requireInitialization();
        return this.glRenderer;
    }
    

    bool isVertexBufferObjectSupport() {
        this.requireInitialization();
        return this.vertexBufferObjectSupport;
    }
    

    bool isTextureSizeValid(int widthAndHeight) {
        this.requireInitialization();
        if (this.maxTextureSize >= widthAndHeight) {
            return true;
        }
        return false;
    }
    

    @override
    String toString() {
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("GL_VERSION: ");
        stringBuffer.append(this.glVersionString);
        stringBuffer.append(" GL_SHADING_LANGUAGE_VERSION: ");
        stringBuffer.append(this.glShaderVersionString);
        stringBuffer.append(" GL_RENDERER: ");
        stringBuffer.append(this.glRenderer);
        stringBuffer.append(" GL_VENDOR: ");
        stringBuffer.append(this.glVendor);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" Is Accelerated: ");
        stringBuffer.append(this.acceleratedString);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" VBO Support: ");
        stringBuffer.appendboolean(this.isVertexBufferObjectSupport());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" Max Texture Size: ");
        stringBuffer.appendint(this.maxTextureSize);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" GL_EXTENSIONS: ");
        try {
            Tokenizer tokenizer = Tokenizer(commonSeps.SPACE);
            BasicArrayList list = tokenizer.getTokensFromString(this.glExtensions, BasicArrayListD());
            final int size = list.size();
            for (int index = 0; index < size; index++) {
                stringBuffer.append(commonSeps.NEW_LINE);
                stringBuffer.append(this.stringUtil.toString1(list.objectArray[index]!));
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
            }
        }
        return stringBuffer.toString();
    }
}

