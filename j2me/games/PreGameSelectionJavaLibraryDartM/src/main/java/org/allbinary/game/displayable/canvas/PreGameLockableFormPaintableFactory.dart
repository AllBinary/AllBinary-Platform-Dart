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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast
// package org.allbinary.game.displayable.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/graphics/form/ItemPaintable.dart';
import 'package:allbinary/org/allbinary/graphics/form/ItemPaintableFactory.dart';
import 'package:allbinary/org/allbinary/graphics/form/PaintableForm.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollCurrentSelectionForm.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/PreGameLockablePaintable.dart';

class PreGameLockableFormPaintableFactory extends ItemPaintableFactory {
    int lockedIndex = 0;

    // Java field initializers run after the base constructor
    void initFieldsPreGameLockableFormPaintableFactory() {
    
    }
    

    PreGameLockableFormPaintableFactory(int lockedIndex) {
        this.initFieldsPreGameLockableFormPaintableFactory();
        this.lockedIndex = lockedIndex;
    }
    

    @override
    ItemPaintable getInstanceItemPaintable(PaintableForm paintableForm) {
        return PreGameLockablePaintable((paintableForm as ScrollCurrentSelectionForm), this.lockedIndex);
    }
}

