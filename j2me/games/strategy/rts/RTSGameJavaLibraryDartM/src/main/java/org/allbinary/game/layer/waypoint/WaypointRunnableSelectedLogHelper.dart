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
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper.dart';

class WaypointRunnableSelectedLogHelper extends WaypointRunnableLogHelper {
    static final WaypointRunnableSelectedLogHelper instanceC = WaypointRunnableSelectedLogHelper();
    late LogUtil logUtil;
    late CommonStrings commonStrings;

    // Java field initializers run after the base constructor
    void initFieldsWaypointRunnableSelectedLogHelper() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    }

    WaypointRunnableSelectedLogHelper() {
        this.initFieldsWaypointRunnableSelectedLogHelper();
    }
    

    static WaypointRunnableSelectedLogHelper getInstance() {
        return WaypointRunnableSelectedLogHelper.instanceC;
    }
    

    @override
    void start(covariant PathFindingLayerInterface pathFindingLayerInterface) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings.START_RUNNABLE).toString(), this, this.commonStrings.RUN);
    }
    

    @override
    void end(covariant PathFindingLayerInterface pathFindingLayerInterface) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings.END_RUNNABLE).toString(), this, this.commonStrings.RUN);
    }
}

