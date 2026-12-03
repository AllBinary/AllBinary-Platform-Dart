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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer2LogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';

class RTSLayer2SelectedLogHelper extends RTSLayer2LogHelper {
    static final RTSLayer2SelectedLogHelper instanceC = RTSLayer2SelectedLogHelper();
    late LogUtil logUtil;
    late String TRACK_TO_FIRE_OR_MOVE;
    late String BUILDING_CHASE;

    // Java field initializers run after the base constructor
    void initFieldsRTSLayer2SelectedLogHelper() {
    this.logUtil = LogUtil.getInstance();
    this.TRACK_TO_FIRE_OR_MOVE = "trackTo:fireOrMove";
    this.BUILDING_CHASE = "buildingChase";
    }

    RTSLayer2SelectedLogHelper() {
        this.initFieldsRTSLayer2SelectedLogHelper();
    }
    

    static RTSLayer2SelectedLogHelper getInstance() {
        return RTSLayer2SelectedLogHelper.instanceC;
    }
    

    @override
    void steeringUp(covariant PathFindingLayerInterface pathFindingLayerInterface) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Up").toString(), this, this.TRACK_TO_FIRE_OR_MOVE);
    }
    

    @override
    void steeringFireOrStop(covariant PathFindingLayerInterface pathFindingLayerInterface) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Fire/All Stop").toString(), this, this.TRACK_TO_FIRE_OR_MOVE);
    }
    

    @override
    void buildingAbove(covariant PathFindingLayerInterface pathFindingLayerInterface) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Above").toString(), this, this.BUILDING_CHASE);
    }
    

    @override
    void buildingChaseLeft(covariant PathFindingLayerInterface pathFindingLayerInterface, int angle) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Left: ").appendint(angle).toString(), this, this.BUILDING_CHASE);
    }
    

    @override
    void buildingChaseRight(covariant PathFindingLayerInterface pathFindingLayerInterface, int angle) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Right: ").appendint(angle).toString(), this, this.BUILDING_CHASE);
    }
    

    @override
    void buildingDown(covariant PathFindingLayerInterface pathFindingLayerInterface) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Below").toString(), this, this.BUILDING_CHASE);
    }
    

    @override
    void buildingChaseDown(covariant PathFindingLayerInterface pathFindingLayerInterface, int angle) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Down: ").appendint(angle).toString(), this, this.BUILDING_CHASE);
    }
    

    @override
    void buildingChaseUp(covariant PathFindingLayerInterface pathFindingLayerInterface, int angle) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Up: ").appendint(angle).toString(), this, this.BUILDING_CHASE);
    }
    

    @override
    void buildingLeft([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is PathFindingLayerInterface) {
            this.buildingLeft$1(p0);
            return;
        }
        if (identical(p0, jnone)) {
            this.buildingLeft$0();
            return;
        }
        throw JException('NoSuchMethodError', 'buildingLeft');
    }

    dynamic buildingLeft$0() {
        return super.buildingLeft();
    }

    void buildingLeft$1(PathFindingLayerInterface pathFindingLayerInterface) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Left").toString(), this, this.BUILDING_CHASE);
    }
    

    @override
    void buildingRight([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is PathFindingLayerInterface) {
            this.buildingRight$1(p0);
            return;
        }
        if (identical(p0, jnone)) {
            this.buildingRight$0();
            return;
        }
        throw JException('NoSuchMethodError', 'buildingRight');
    }

    dynamic buildingRight$0() {
        return super.buildingRight();
    }

    void buildingRight$1(PathFindingLayerInterface pathFindingLayerInterface) {
        this.logUtil.putF(StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Right").toString(), this, this.BUILDING_CHASE);
    }
}

