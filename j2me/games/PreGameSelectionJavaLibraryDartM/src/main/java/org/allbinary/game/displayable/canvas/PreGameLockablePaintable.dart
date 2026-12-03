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
import 'package:allbinary/org/allbinary/image/GameFeatureImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/LockedResources.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/LockedUtil.dart';
import 'package:allbinary/org/allbinary/graphics/form/LockablePaintable.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollCurrentSelectionForm.dart';

class PreGameLockablePaintable extends LockablePaintable {
    int halfWidth = 0;
    late ScrollCurrentSelectionForm paintableForm;

    // Java field initializers run after the base constructor
    void initFieldsPreGameLockablePaintable() {
    
    
    }
    

    PreGameLockablePaintable(ScrollCurrentSelectionForm paintableForm, int lockedIndex) : super(lockedIndex) {
        this.initFieldsPreGameLockablePaintable();
        
        this.paintableForm = paintableForm;
        this.halfWidth = GameFeatureImageCacheFactory.getInstance().getWithKey(LockedResources.getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth() ~/ 2;
    }
    

    @override
    void paint(covariant Graphics graphics, int currentIndex, int x, int y) {
        if (LockedUtil.getInstance().isLocked() && this.getPaintableForm().getSelectedIndex() >= this.getLockedIndex()) {
            this.getAnimation().paintXY(graphics, (this.getPaintableForm().getDx() - this.halfWidth).toInt(), (this.getPaintableForm().getDy() + 34).toInt());
        }
    }
    

    ScrollCurrentSelectionForm getPaintableForm() {
        return this.paintableForm;
    }
}

