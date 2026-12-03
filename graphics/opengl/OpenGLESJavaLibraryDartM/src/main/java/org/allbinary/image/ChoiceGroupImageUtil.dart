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
// package org.allbinary.image

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL.dart';
import 'package:allbinary/javax/microedition/lcdui/ChoiceGroupImageFactory.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/image/PreResourceImageUtil.dart';

class ChoiceGroupImageUtil {
    static final ChoiceGroupImageUtil instance = ChoiceGroupImageUtil();
    

    static ChoiceGroupImageUtil getInstance() {
        return ChoiceGroupImageUtil.instance;
    }
    

    void init() {
        final Features features = Features.getInstance();
        final ChoiceGroupImageFactory choiceGroupFactory = ChoiceGroupImageFactory.getInstance();
        final List<Image?> imageArray = choiceGroupFactory.getImageArray();
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            final PreResourceImageUtil preResourceImageUtil = PreResourceImageUtil.getInstance();
            final int size = imageArray.length;
            for (int index = 0; index < size; index++) {
                imageArray[index] = preResourceImageUtil.encapsulate(imageArray[index]!);
            }
            choiceGroupFactory.init(imageArray);
        }
    }
    

    void update([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is GL) {
            this.update$1$GL(p0);
            return;
        }
        if (!identical(p0, jnone) && p0 is Graphics) {
            this.update$1$Graphics(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'update');
    }

    void update$1$GL(GL gl) {
        final Features features = Features.getInstance();
        final ChoiceGroupImageFactory choiceGroupFactory = ChoiceGroupImageFactory.getInstance();
        final List<Image?> imageArray = choiceGroupFactory.getImageArray();
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            final PreResourceImageUtil preResourceImageUtil = PreResourceImageUtil.getInstance();
            final int size = imageArray.length;
            for (int index = 0; index < size; index++) {
                preResourceImageUtil.updateGL(gl, imageArray[index]!);
            }
        }
        choiceGroupFactory.init(imageArray);
    }
    

    void update$1$Graphics(Graphics graphics) {
        final Features features = Features.getInstance();
        final ChoiceGroupImageFactory choiceGroupFactory = ChoiceGroupImageFactory.getInstance();
        final List<Image?> imageArray = choiceGroupFactory.getImageArray();
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            final PreResourceImageUtil preResourceImageUtil = PreResourceImageUtil.getInstance();
            final int size = imageArray.length;
            for (int index = 0; index < size; index++) {
                preResourceImageUtil.update(graphics, imageArray[index]!);
            }
        }
        choiceGroupFactory.init(imageArray);
    }
}

