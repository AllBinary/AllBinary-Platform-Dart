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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/math/AngleInfo.dart';
import 'package:allbinary/org/allbinary/math/NamedAngle.dart';
import 'package:allbinary/org/allbinary/math/PositionStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';

class RTSLayerSelectedLogHelper extends RTSLayerLogHelper {
    static final RTSLayerSelectedLogHelper instanceC = RTSLayerSelectedLogHelper();
    late LogUtil logUtil;
    late CommonSeps commonSeps;
    late PositionStrings positionStrings;
    late String TRACKTO_TURNTO;

    // Java field initializers run after the base constructor
    void initFieldsRTSLayerSelectedLogHelper() {
    this.logUtil = LogUtil.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.positionStrings = PositionStrings.getInstance();
    this.TRACKTO_TURNTO = "trackTo:turnTo";
    }

    RTSLayerSelectedLogHelper() {
        this.initFieldsRTSLayerSelectedLogHelper();
    }
    

    static RTSLayerSelectedLogHelper getInstance() {
        return RTSLayerSelectedLogHelper.instanceC;
    }
    

    @override
    void setClosestGeographicMapCellHistory(PathFindingLayerInterface associatedAdvancedRTSGameLayer, BasicArrayList pathsList) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(CommonLabels.getInstance().START);
        stringBuffer.appendint(pathsList.size());
        stringBuffer.append(" -> ");
        stringBuffer.append(StringUtil.getInstance().toString1(pathsList));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setClosestGeographicMapCellHistory");
    }
    

    @override
    void trackTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition, int dx, int dy, String reason) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(StringUtil.getInstance().toString1(nextUnvisitedPathGeographicMapCellPosition));
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(reason);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: trackTo");
    }
    

    @override
    void turnTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy, AngleInfo angleInfo, int angle, NamedAngle movementAngle, bool evading, int targetAngle) {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" steering - ");
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(" angle: ");
        stringBuffer.appendint(angle);
        stringBuffer.append(" movementAngle: ");
        stringBuffer.append(movementAngle.name);
        stringBuffer.append(this.commonSeps.FORWARD_SLASH);
        stringBuffer.appendshort((movementAngle.getValue()).toSigned(16));
        if (angleInfo != null) {
            final int angleIncrement = angleInfo.getAngleIncrementInfo().getAngleIncrement();
            stringBuffer.append(" angleIncrement: ");
            stringBuffer.appendshort(angleIncrement);
        }
        stringBuffer.append(" Evading: ");
        stringBuffer.appendboolean(evading);
        this.logUtil.putF(stringBuffer.toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void doneMoving(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - done moving 0,0").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void closeEnough(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - close enough").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void movingLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingLeft").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void movingRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingRight").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void movingUp(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingUp").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void movingDown(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingDown").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void currentMoveEnded(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - correct angle, but movement not needed for current deltas so reseting movement angle").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void evade(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - evade").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void rotateLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating left").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void rotateRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating right").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void handle(PathFindingLayerInterface associatedAdvancedRTSGameLayer, NamedAngle movementAngle) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - movementAngle: ").append(movementAngle.name).append(this.commonSeps.FORWARD_SLASH).appendshort((movementAngle.getValue()).toSigned(16)).toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void noRotation(PathFindingLayerInterface associatedAdvancedRTSGameLayer) {
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - Do not rotate").toString(), this, this.TRACKTO_TURNTO);
    }
    

    @override
    void notOnPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPosition currentGeographicMapCellPosition, BasicArrayList pathList) {
        final StringUtil stringUtil = StringUtil.getInstance();
        this.logUtil.putF(StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(CommonSeps.getInstance().SPACE).appendint(geographicMapCellHistory.getTotalVisited()).append(CommonSeps.getInstance().SPACE).append(stringUtil.toString1(currentGeographicMapCellPosition)).append(" - trying to move but not on path: ").append(stringUtil.toString1(pathList)).toString(), this, "turnTo");
    }
}

