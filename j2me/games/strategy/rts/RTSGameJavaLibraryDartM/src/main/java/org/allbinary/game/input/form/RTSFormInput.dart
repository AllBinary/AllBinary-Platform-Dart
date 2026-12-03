/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import 'package:allbinary/org/allbinary/game/identification/GroupCommonFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/direction/DirectionFactory.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollSelectionForm.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';

class RTSFormInput {
    late LogUtil logUtil;
    late GroupCommonFactory groupCommonFactory;
    late ABHashtable hashtable;
    late List<CollidableDestroyableDamageableLayer?> newUnconstructedRTSLayerInterfaceArray;
    late List<Group?> groupInterfaceArray;
    late GeographicMapCellPosition selectedGeographicCellPosition;
    bool stickyItemSelected = false;
    int selectedStickyItemIndex = 0;
    late ABCustomItem selectedStickyItem;

    // Java field initializers run after the base constructor
    void initFieldsRTSFormInput() {
    this.logUtil = LogUtil.getInstance();
    this.groupCommonFactory = GroupCommonFactory.getInstance();
    this.hashtable = StdUtil.getInstance().createHashtable();
    this.newUnconstructedRTSLayerInterfaceArray = List<CollidableDestroyableDamageableLayer?>.filled(7, null);
    
    this.selectedGeographicCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.stickyItemSelected = false;
    this.selectedStickyItemIndex = 0;
    this.selectedStickyItem = ABCustomItem.getNullInstance();
    }
    

    RTSFormInput(dynamic groupInterfaceArray) {
        this.initFieldsRTSFormInput();
        final int size = this.newUnconstructedRTSLayerInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            this.newUnconstructedRTSLayerInterfaceArray[index] = CollidableDestroyableDamageableLayer.getNullInstance();
        }
        this.groupInterfaceArray = groupInterfaceArray;
        this.hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().DOWN);
        if (groupInterfaceArray != null) {
            this.hashtable.put(this.groupCommonFactory.ID, groupInterfaceArray);
        }
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager) {
    }
    

    void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point) {
        final int index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0) {
            return;
        }
        final ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        final ABCustomItem item = scrollSelectionForm.get(index);
        if (item == null) {
            return;
        }
        this.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
    }
    

    void process(AllBinaryLayerManager layerManager) {
        this.setAllBinaryGameLayerManager(((layerManager as dynamic) as AllBinaryGameLayerManager));
    }
    

    void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index) {
    }
    

    bool processSticky(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point) {
        int index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0) {
            return false;
        }
        final ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        final ABCustomItem item = scrollSelectionForm.get(index);
        if (item == null) {
            return false;
        }
        this.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        return true;
    }
    

    void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index) {
    }
    

    ABCustomItem getItemAt(RTSPlayerLayerInterface rtsPlayerLayerInterface, GPoint point) {
        this.logUtil.putF(StringMaker().append("Point: ").append(StringUtil.getInstance().toString1(point)).toString(), this, "getItemAt");
        final ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        return scrollSelectionForm.getSelectedItem(point);
    }
    

    int getIndexAt(RTSPlayerLayerInterface rtsPlayerLayerInterface, GPoint point) {
        this.logUtil.putF(StringMaker().append("Point: ").append(StringUtil.getInstance().toString1(point)).toString(), this, "getItemAt");
        final ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        return scrollSelectionForm.getSelectedIndexForPoint(point);
    }
    

    CollidableDestroyableDamageableLayer getInstance3(AllBinaryLayerManager layerManager, ABCustomItem aItem, GeographicMapCellPosition geographicMapCellPosition) {
        final LayerInterfaceFactoryImageItem item = ((aItem as dynamic) as LayerInterfaceFactoryImageItem);
        final LayerInterfaceFactoryInterface layerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface();
        final GPoint cellPoint = geographicMapCellPosition.getPoint();
        if (layerInterfaceFactoryInterface != null) {
            this.hashtable.put(AllBinaryGameLayerManager.ID, layerManager);
            return (layerInterfaceFactoryInterface.getNextInstance(this.getHashtable(), cellPoint.getX(), cellPoint.getY(), cellPoint.getZ()) as RTSLayer);
        }
        return CollidableDestroyableDamageableLayer.getNullInstance();
    }
    

    GeographicMapCellPosition getSelectedGeographicCellPosition() {
        return this.selectedGeographicCellPosition;
    }
    

    void setSelectedGeographicCellPosition(GeographicMapCellPosition selectedGeographicCellPosition) {
        this.logUtil.putF(StringMaker().append("Selected GeographicMapCellPosition: ").append(selectedGeographicCellPosition.toString()).toString(), this, "setSelectedGeographicCellPosition");
        this.selectedGeographicCellPosition = selectedGeographicCellPosition;
    }
    

    bool isStickyItemSelected() {
        return this.stickyItemSelected;
    }
    

    void setStickyItemSelected(bool stickyItemSelected) {
        this.stickyItemSelected = stickyItemSelected;
    }
    

    ABCustomItem getSelectedStickyItem() {
        return this.selectedStickyItem;
    }
    

    void setSelectedStickyItem(ABCustomItem selectedStickyItem) {
        this.selectedStickyItem = selectedStickyItem;
    }
    

    int getSelectedStickyItemIndex() {
        return this.selectedStickyItemIndex;
    }
    

    void setSelectedStickyItemIndex(int selectedStickyItemIndex) {
        this.selectedStickyItemIndex = selectedStickyItemIndex;
    }
    

    ABHashtable getHashtable() {
        return this.hashtable;
    }
}

