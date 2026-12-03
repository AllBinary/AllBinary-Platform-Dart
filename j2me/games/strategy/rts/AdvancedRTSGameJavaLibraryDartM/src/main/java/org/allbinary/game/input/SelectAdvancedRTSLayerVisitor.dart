/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.input

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/form/AssignWaypointsUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/building/BuildingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitLayer.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/logic/util/visitor/Visitor.dart';
import 'package:allbinary/org/allbinary/game/input/SelectedRTSLayersPlayerGameInput.dart';

class SelectAdvancedRTSLayerVisitor extends Visitor {
    late SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput;

    // Java field initializers run after the base constructor
    void initFieldsSelectAdvancedRTSLayerVisitor() {
    
    }
    

    SelectAdvancedRTSLayerVisitor(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput) {
        this.initFieldsSelectAdvancedRTSLayerVisitor();
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput;
    }
    

    @override
    Object visit(dynamic anyType) {
        final CollidableDestroyableDamageableLayer selectedLayer = ((anyType as dynamic) as CollidableDestroyableDamageableLayer);
        if (selectedLayer != CollidableDestroyableDamageableLayer.getNullInstance() && selectedLayer.getType() == BuildingLayer.getStaticType()) {
            final AdvancedRTSGameLayer rtsGameLayer = (selectedLayer as AdvancedRTSGameLayer);
            final AssignWaypointsUtil assignWaypointsUtil = AssignWaypointsUtil.getInstance();
            final BasicArrayList list = this.selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList();
            late RTSLayer currentRTSLayer;
            late UnitLayer unitLayer;
            for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
                currentRTSLayer = (list.get(index) as RTSLayer);
                if (currentRTSLayer.getType() == UnitLayer.getStaticType()) {
                    unitLayer = (currentRTSLayer as UnitLayer);
                    unitLayer.setParentLayer(rtsGameLayer);
                    assignWaypointsUtil.set(unitLayer, rtsGameLayer);
                }
            }
        }
        return NullUtil.getInstance().NULL_OBJECT;
    }
}

