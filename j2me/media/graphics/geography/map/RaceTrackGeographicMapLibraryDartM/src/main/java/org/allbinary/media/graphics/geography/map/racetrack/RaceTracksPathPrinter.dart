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
// package org.allbinary.media.graphics.geography.map.racetrack

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';

class RaceTracksPathPrinter {
    

    void printPath(BasicArrayList list) {
        final int size = list.size();
        for (int index = 0; index < size; index++) {
            dynamic anyType = list.get(index);
            PreLogUtil.put(StringMaker().append("pathList.add(cellPositionFactory.getInstance").append(anyType.toString()).append(");").toString(), this, "printPath");
        }
    }
    

    void printPaths(BasicArrayList list) {
        final int size = list.size();
        for (int index = 0; index < size; index++) {
            JSystem.println(jstr(StringMaker().append(" Path ").appendint(index).append(CommonLabels.getInstance().COLON_SEP).toString()));
            this.printPath((list.get(index) as BasicArrayList));
        }
    }
}

