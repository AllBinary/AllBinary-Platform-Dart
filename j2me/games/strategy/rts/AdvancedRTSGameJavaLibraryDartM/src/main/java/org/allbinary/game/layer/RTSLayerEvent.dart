/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';

class RTSLayerEvent extends AllBinaryEventObject {
    late PathFindingLayerInterface rtsLayer;

    // Java field initializers run after the base constructor
    void initFieldsRTSLayerEvent() {
    this.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    }
    

    RTSLayerEvent(PathFindingLayerInterface rtsLayer) : super(rtsLayer) {
        this.initFieldsRTSLayerEvent();
        
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("RTSLayerEvent: \n");
        stringBuffer.append("RTSLayer: ");
        stringBuffer.append(this.getRtsLayer().toString());
        return stringBuffer.toString();
    }
    

    PathFindingLayerInterface getRtsLayer() {
        return this.rtsLayer;
    }
    

    void setRtsLayer(PathFindingLayerInterface rtsLayer) {
        this.rtsLayer = rtsLayer;
    }
}

