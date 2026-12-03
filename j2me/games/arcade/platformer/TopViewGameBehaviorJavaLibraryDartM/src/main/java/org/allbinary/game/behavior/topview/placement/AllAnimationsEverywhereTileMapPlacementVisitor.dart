/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview.placement

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/mapeditor/core/TiledMap.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/placement/TileMapPlacementVisitor.dart';

class AllAnimationsEverywhereTileMapPlacementVisitor extends TileMapPlacementVisitor {
    

    @override
    void visit(covariant TiledMap lastMap, covariant List<List<int>?> mapData) {
        final int size = mapData.length;
        final int size2 = (mapData[0]!.length - 7).toInt();
        for (int index = 0; index < size; index++) {
            for (int index2 = 0; index2 < size2; index2 += (7) as int) {
                mapData[index]![index2] = 1;
                mapData[index]![index2 + 1] = 17;
                mapData[index]![index2 + 2] = 33;
                mapData[index]![index2 + 3] = 49;
                mapData[index]![index2 + 4] = 65;
                mapData[index]![index2 + 5] = 81;
                mapData[index]![index2 + 6] = 97;
            }
        }
    }
}

