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
 *   
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer.geological.resources

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/resources/BasicGameResources.dart';
import 'package:allbinary/org/allbinary/game/layer/resources/GameGraphicsResourceUtil.dart';
import 'package:allbinary/org/allbinary/AndroidUtil.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GraphicsFeatureFactory.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';

class GeologicalGameResources extends BasicGameResources {
    static Object instance = NullUtil.getInstance().NULL_OBJECT;
    

    static BasicGameResources getInstance() {
        if (GeologicalGameResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            GeologicalGameResources.instance = GeologicalGameResources();
        }
        return (GeologicalGameResources.instance as GeologicalGameResources);
    }
    

    GeologicalGameResources() {
        final String ROOT = "/resource";
        final String SMALL = "_20_by_20.png";
        final String MEDIUM = SMALL;
        final String SIZE_FOUR = SMALL;
        final String SIZE_FIVE = SMALL;
        final String SIZE_SIX = SMALL;
        final List<String?> SIZE = <String?>[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX];
        super.init(ROOT, SIZE);
    }
    

    @override
    void append(covariant String ROOT, dynamic sizeString) {
        super.append(ROOT, sizeString);
    }
    

    @override
    String getString() {
        if (AndroidUtil.isAndroid()) {
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return super.getString();
        }
    }
}

