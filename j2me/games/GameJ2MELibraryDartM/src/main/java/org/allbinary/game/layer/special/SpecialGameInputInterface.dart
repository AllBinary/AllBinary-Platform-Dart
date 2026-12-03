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
// package org.allbinary.game.layer.special

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/graphics/paint/PaintableInterface.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';

abstract interface class SpecialGameInputInterface implements PaintableInterface {
    

    void up();
    

    void down();
    

    void right();
    

    void left();
    

    void strafeLeft();
    

    void strafeRight();
    

    void fire(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    

    void special1(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    

    void special2(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    

    void special3(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    

    void special4(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    

    void special5(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
}

