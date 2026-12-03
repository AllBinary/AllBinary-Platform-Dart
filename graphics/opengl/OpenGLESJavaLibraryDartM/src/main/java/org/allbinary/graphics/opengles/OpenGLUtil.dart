// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.graphics.opengles

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL10.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/device/LoadTextures.dart';
import 'package:allbinary/org/allbinary/device/OpenGLESGraphics.dart';
import 'package:allbinary/org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.dart';
import 'package:allbinary/org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/CanvasStrings.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/renderer/RendererStrings.dart';
import 'package:allbinary/org/allbinary/image/PreResourceImageUtil.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImage.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLImageCache.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/thread/SynchObject.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLCapabilities.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLLogUtil.dart';

class OpenGLUtil {
    static final OpenGLUtil instance = OpenGLUtil();
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late RendererStrings renderStrings;
    late CanvasStrings canvasStrings;
    late DisplayInfoSingleton displayInfoSingleton;
    late PreResourceImageUtil preResourceImageUtil;
    late SynchObject lockObject;
    late SynchObject anyType;
    late BasicArrayList list;
    late BasicArrayList runnableList;
    bool created = false;
    bool surfaceCreatedAndInitialized = false;

    // Java field initializers run after the base constructor
    void initFieldsOpenGLUtil() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.renderStrings = RendererStrings.getInstance();
    this.canvasStrings = CanvasStrings.getInstance();
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.preResourceImageUtil = PreResourceImageUtil.getInstance();
    this.lockObject = SynchObject();
    this.anyType = SynchObject();
    this.list = BasicArrayListD();
    this.runnableList = BasicArrayListD();
    this.created = false;
    this.surfaceCreatedAndInitialized = false;
    }

    OpenGLUtil() {
        this.initFieldsOpenGLUtil();
    }
    

    static OpenGLUtil getInstance() {
        return OpenGLUtil.instance;
    }
    

    void onSurfaceCreated([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is GL10) {
            this.onSurfaceCreated$1(p0);
            return;
        }
        if (!identical(p1, jnone) && p0 is GL10 && p1 is LoadTextures) {
            this.onSurfaceCreated$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'onSurfaceCreated');
    }

    void onSurfaceCreated$1(GL10 gl) {
        try {
            if (!this.created) {
                this.created = true;
                PreLogUtil.put(CommonLabels.getInstance().START_LABEL + OpenGLCapabilities.getInstance().toString(), this, this.renderStrings.ON_SURFACE_CREATED);
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
            }
        }
    }
    

    void onSurfaceCreated$2(GL10 gl, LoadTextures loadTextures) {
        try {
            loadTextures.load(gl);
            OpenGLLogUtil.getInstance().logError(gl);
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
            }
        }
    }
    

    void onSurfaceChanged(GL10 gl, OpenGLESGraphics graphics) {
        if (!this.surfaceCreatedAndInitialized) {
            graphics.init();
            this.surfaceCreatedAndInitialized = true;
        }
        graphics.update();
        final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.update(graphics);
        ((OpenGLImageCacheFactory.getInstance() as OpenGLImageCache)).update(gl);
        this.processRunnables();
        this.set(gl);
    }
    

    Image addImage(Image image) {
        final Image encapsulateImage = this.preResourceImageUtil.encapsulate(image);
        if (!identical(encapsulateImage, image)) {
            {
                this.list.add(encapsulateImage);
            }
            return encapsulateImage;
        }
        return image;
    }
    

    void clear() {
        {
            this.list.clear();
        }
    }
    

    void addRunnable(Runnable runnable) {
        {
            if (!this.runnableList.contains(runnable)) {
                this.runnableList.add(runnable);
                this.displayInfoSingleton.add(this.canvasStrings.SCALED_IMAGES);
            }
        }
    }
    

    void processRunnables() {
        {
            late Runnable runnable;
            final int size = this.runnableList.size();
            for (int index = 0; index < size; index++) {
                runnable = (this.runnableList.get(index) as Runnable);
                runnable.run();
            }
            this.runnableList.clear();
        }
    }
    

    void set(GL10 gl) {
        final int size = this.list.size();
        late OpenGLESImage image;
        for (int index2 = 0; index2 < size; index2++) {
            image = (this.list.get(index2) as OpenGLESImage);
            image.set(gl);
        }
    }
}

