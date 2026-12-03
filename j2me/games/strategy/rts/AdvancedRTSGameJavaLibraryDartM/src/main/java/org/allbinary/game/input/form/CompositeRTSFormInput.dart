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
// package org.allbinary.game.input.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollSelectionForm.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/input/form/WaypointRTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/input/form/UnitRTSFormInput.dart';

class CompositeRTSFormInput extends RTSFormInput {
    late List<RTSFormInput?> rtsFormInputArray;
    late List<int> itemIndex;
    bool isPrimaryWaypointCreator = false;

    // Java field initializers run after the base constructor
    void initFieldsCompositeRTSFormInput() {
    
    
    
    }
    

    CompositeRTSFormInput(List<Group?> groupInterface, bool isPrimaryWaypointCreator, List<int> itemIndex) : super(groupInterface) {
        this.initFieldsCompositeRTSFormInput();
        
        this.itemIndex = itemIndex;
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        this.rtsFormInputArray = List<RTSFormInput?>.filled(2, null);
        this.rtsFormInputArray[0] = WaypointRTSFormInput(this.groupInterfaceArray, isPrimaryWaypointCreator);
        this.rtsFormInputArray[1] = UnitRTSFormInput(this.groupInterfaceArray);
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        final GeographicMapCompositeInterface geographicMapCompositeInterface = ((allBinaryGameLayerManager as dynamic) as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        final int size = this.rtsFormInputArray.length;
        for (int index = 0; index < size; index++) {
            this.rtsFormInputArray[index]!.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
    }
    

    @override
    void processAtPoint(covariant CollidableDestroyableDamageableLayer associatedRtsLayer, covariant RTSPlayerLayerInterface rtsPlayerLayerInterface, covariant AllBinaryLayerManager layerManager, covariant GPoint point) {
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        int index = scrollSelectionForm.getSelectedIndexForPoint(point);
        if (this.isStickyItemSelected() && associatedRtsLayer == CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[0]) {
                this.rtsFormInputArray[0]!.processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
            }
        } else if (index > this.itemIndex[0]) {
            this.rtsFormInputArray[1]!.processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
        }
    }
    

    @override
    void processGameSpecific(covariant CollidableDestroyableDamageableLayer associatedRtsLayer, covariant RTSPlayerLayerInterface rtsPlayerLayerInterface, covariant AllBinaryLayerManager layerManager, covariant ABCustomItem item, int index) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(CommonLabels.getInstance().INDEX_LABEL + jstr(index) + " > " + jstr(this.itemIndex[0]), this, commonStrings.PROCESS);
        if (this.isStickyItemSelected() && associatedRtsLayer == CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[0]) {
                this.rtsFormInputArray[0]!.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
            }
        } else if (index > this.itemIndex[0]) {
            this.rtsFormInputArray[1]!.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        }
    }
    

    @override
    bool processSticky(covariant CollidableDestroyableDamageableLayer associatedRtsLayer, covariant RTSPlayerLayerInterface rtsPlayerLayerInterface, covariant AllBinaryLayerManager layerManager, covariant GPoint point) {
        return this.rtsFormInputArray[0]!.processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
    }
    

    @override
    void processStickyGameSpecific(covariant CollidableDestroyableDamageableLayer associatedRtsLayer, covariant RTSPlayerLayerInterface rtsPlayerLayerInterface, covariant AllBinaryLayerManager layerManager, covariant ABCustomItem item, int index) {
        this.rtsFormInputArray[0]!.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
    }
    

    @override
    int getSelectedStickyItemIndex() {
        return this.rtsFormInputArray[0]!.getSelectedStickyItemIndex();
    }
    

    @override
    bool isStickyItemSelected() {
        return this.rtsFormInputArray[0]!.isStickyItemSelected();
    }
    

    @override
    void setStickyItemSelected(bool stickyItemSelected) {
        this.rtsFormInputArray[0]!.setStickyItemSelected(stickyItemSelected);
    }
    

    @override
    ABCustomItem getSelectedStickyItem() {
        return this.rtsFormInputArray[0]!.getSelectedStickyItem();
    }
    

    @override
    void setSelectedStickyItem(covariant ABCustomItem selectedStickyItem) {
        this.rtsFormInputArray[0]!.setSelectedStickyItem(selectedStickyItem);
    }
}

