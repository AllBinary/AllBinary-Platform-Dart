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
import 'package:allbinary/org/allbinary/game/rand/MyRandomFactory.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/mapeditor/core/TileLayer.dart';
import 'package:allbinary/org/mapeditor/core/TiledMap.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/placement/TileMapPlacementVisitor.dart';

class PropsTileMapPlacementVisitor extends TileMapPlacementVisitor {
    late LogUtil logUtil;
    late MyRandomFactory randomFactory;

    // Java field initializers run after the base constructor
    void initFieldsPropsTileMapPlacementVisitor() {
    this.logUtil = LogUtil.getInstance();
    this.randomFactory = MyRandomFactory.getInstance();
    }

    PropsTileMapPlacementVisitor() {
        this.initFieldsPropsTileMapPlacementVisitor();
    }
    

    @override
    void visit(covariant TiledMap lastMap, covariant List<List<int>?> mapData) {
        final int layerIndex = 0;
        final TileLayer tileLayer = ((lastMap.getLayer(layerIndex) as TileLayer));
        final List<List<int>?> mapArray = tileLayer.getMapArray();
        final int size = mapData.length;
        final int size2 = mapData[0]!.length;
        for (int index = 0; index < size; index++) {
            for (int index2 = 0; index2 < size2; index2++) {
                if (mapArray[index]![index2] == 14) {
                } else {
                    this.visit2(mapArray, mapData, index, index2);
                }
                if ((index).remainder(7) == 0) {
                    if (mapArray[index]![index2] == 19) {
                        final int randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(3);
                        if (randomInt == 0) {
                            mapData[index]![index2] = 1;
                        } else if (randomInt == 1) {
                            mapData[index]![index2] = 81;
                        } else if (randomInt == 2) {
                            mapData[index]![index2] = 97;
                        }
                    } else if (mapArray[index]![index2] == 17) {
                        final int randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(3);
                        if (randomInt == 0) {
                            mapData[index]![index2] = 17;
                        } else if (randomInt == 1) {
                            mapData[index]![index2] = 81;
                        } else if (randomInt == 2) {
                            mapData[index]![index2] = 97;
                        }
                    }
                }
                if ((index2).remainder(7) == 0) {
                    if (mapArray[index]![index2] == 34) {
                        final int randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(4);
                        if (randomInt == 0) {
                            mapData[index]![index2] = 33;
                        } else if (randomInt == 1) {
                            mapData[index]![index2] = 65;
                        } else if (randomInt == 2) {
                            mapData[index]![index2] = 81;
                        } else if (randomInt == 3) {
                            mapData[index]![index2] = 97;
                        }
                    }
                }
            }
        }
    }
    

    void visit2(List<List<int>?> mapArray, List<List<int>?> mapData, int index, int index2) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        int countX = 0;
        int countY = 0;
        int index3 = index - 1;
        for (int index4 = index2 - 1; index4 > 0; index4--) {
            index3--;
            if (index3 < 0 || index4 < 0) {
                return;
            }
            if (mapArray[index3]![index4] != 14 || mapData[index3]![index4] != 0) {
                if (countX > 10 && countY > 10) {
                    for (int index5 = index3 + 1; index5 < index - 1; index5++) {
                        for (int index6 = index4 + 1; index6 < index2 - 1; index6++) {
                            if (mapArray[index5]![index6] != 14 || mapData[index5]![index6] != 0) {
                                return;
                            }
                        }
                    }
                    final int x = index - (countX ~/ 2);
                    final int y = index2 - (countY ~/ 2);
                    if (x >= 0 && y >= 0 && x < mapData.length && y < mapData[0]!.length) {
                    }
                }
                return;
            }
            countY++;
            countX++;
        }
    }
}

