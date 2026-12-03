/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import 'package:allbinary/javax/microedition/lcdui/Command.dart';
import 'package:allbinary/javax/microedition/lcdui/CommandListener.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/AllBinaryGameCanvasInterface.dart';

class NullAllBinaryGameCanvas implements AllBinaryGameCanvasInterface {
    static final NullAllBinaryGameCanvas NULL_ALLBINARY_GAME_CANVAS = NullAllBinaryGameCanvas();
    

    @override
    AllBinaryGameLayerManager getLayerManager() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void addCommand(covariant Command cmd) {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getHeight() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getWidth() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void removeCommand(covariant Command cmd) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setCommandListener(covariant CommandListener l) {
        throw JException('RuntimeException', '');
    }
}

