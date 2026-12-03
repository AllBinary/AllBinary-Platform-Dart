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
// package org.allbinary.game.displayable.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/DisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/draw/CanvasDrawLineString.dart';
import 'package:allbinary/org/allbinary/graphics/paint/InitUpdatePaintable.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/PreGameScrollSelectionForm.dart';

class PreGameSelectorPaintable extends InitUpdatePaintable {
    late String title;
    late CanvasDrawLineString canvasDrawLineString;
    late PreGameScrollSelectionForm preGameScrollSelectionForm;

    // Java field initializers run after the base constructor
    void initFieldsPreGameSelectorPaintable() {
    
    
    
    }
    

    PreGameSelectorPaintable(String title, PreGameScrollSelectionForm preGameScrollSelectionForm) {
        this.initFieldsPreGameSelectorPaintable();
        this.title = title;
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.canvasDrawLineString = CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0);
        this.preGameScrollSelectionForm = preGameScrollSelectionForm;
    }
    

    @override
    void update() {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.canvasDrawLineString = CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0);
    }
    

    @override
    void paint(covariant Graphics graphics) {
        graphics.setColor(BasicColorFactory.getInstance().WHITE.intValue());
        this.canvasDrawLineString.paint(graphics, this.title, 0);
        this.getPreGameSelectionForm().paint(graphics);
    }
    

    PreGameScrollSelectionForm getPreGameSelectionForm() {
        return this.preGameScrollSelectionForm;
    }
}

