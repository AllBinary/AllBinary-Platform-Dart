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
// package org.allbinary.graphics.paint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/graphics/paint/InitUpdatePaintable.dart';

class AnimationCompositePaintable extends InitUpdatePaintable {
    late Animation animationInterface;

    // Java field initializers run after the base constructor
    void initFieldsAnimationCompositePaintable() {
    
    }
    

    AnimationCompositePaintable(Animation animationInterface) {
        this.initFieldsAnimationCompositePaintable();
        this.animationInterface = animationInterface;
    }
    

    @override
    void paint(covariant Graphics graphics) {
        this.animationInterface.paintXY(graphics, 0, 0);
    }
    

    @override
    void paintThreed(covariant Graphics graphics) {
        this.animationInterface.paintThreedXYZ(graphics, 0, 0, 0);
    }
}

